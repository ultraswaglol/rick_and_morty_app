import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/localization/app_strings.dart';
import '../../domain/entities/character_entity.dart';
import '../bloc/character_list/character_list_cubit.dart';
import '../bloc/character_list/character_list_state.dart';
import '../bloc/theme/theme_cubit.dart';
import '../widgets/character_card.dart';

class CharacterListPage extends StatefulWidget {
  const CharacterListPage({super.key});

  @override
  State<CharacterListPage> createState() => _CharacterListPageState();
}

class _CharacterListPageState extends State<CharacterListPage> {
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    scrollController.addListener(() {
      if (scrollController.position.atEdge) {
        if (scrollController.position.pixels != 0) {
          context.read<CharacterListCubit>().loadCharacters();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.charactersTitle),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              context.read<ThemeCubit>().toggleTheme();
            },
            icon: const Icon(Icons.brightness_6),
            tooltip: 'Переключить тему',
          ),
        ],
      ),
      body: BlocBuilder<CharacterListCubit, CharacterListState>(
        builder: (context, state) {
          if (state is CharacterListLoading && state.isFirstFetch) {
            return const Center(child: CircularProgressIndicator());
          }

          List<CharacterEntity> characters = [];
          bool isLoading = false;

          if (state is CharacterListLoading) {
            characters = state.oldCharactersList;
            isLoading = true;
          } else if (state is CharacterListLoaded) {
            characters = state.charactersList;
          } else if (state is CharacterListError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
            );
          }

          if (characters.isEmpty && state is! CharacterListLoading) {
            return const Center(child: Text(AppStrings.listEmpty));
          }

          return ListView.separated(
            controller: scrollController,
            itemBuilder: (context, index) {
              if (index < characters.length) {
                return CharacterCard(character: characters[index]);
              } else {
                return const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
            },
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemCount: characters.length + (isLoading ? 1 : 0),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }
}
