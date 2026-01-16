import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/localization/app_strings.dart';
import '../bloc/favorites/favorite_cubit.dart';
import '../widgets/character_card.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  @override
  void initState() {
    super.initState();
    context.read<FavoriteCubit>().loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.favoritesTitle),
        centerTitle: true,
        actions: [
          BlocBuilder<FavoriteCubit, FavoriteState>(
            builder: (context, state) {
              if (state is! FavoriteLoaded || state.favorites.isEmpty) {
                return const SizedBox.shrink();
              }

              return PopupMenuButton<SortOption>(
                icon: const Icon(Icons.sort),
                tooltip: 'Сортировка',
                onSelected: (SortOption value) {
                  context.read<FavoriteCubit>().sortFavorites(value);
                },
                itemBuilder: (BuildContext context) =>
                    <PopupMenuEntry<SortOption>>[
                  const PopupMenuItem<SortOption>(
                    value: SortOption.byName,
                    child: Text(AppStrings.sortByName),
                  ),
                  const PopupMenuItem<SortOption>(
                    value: SortOption.byStatus,
                    child: Text(AppStrings.sortByStatus),
                  ),
                ],
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<FavoriteCubit, FavoriteState>(
        builder: (context, state) {
          if (state is FavoriteLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is FavoriteLoaded) {
            if (state.favorites.isEmpty) {
              return const Center(child: Text(AppStrings.listEmpty));
            }
            return ListView.separated(
              itemCount: state.favorites.length,
              itemBuilder: (context, index) {
                return CharacterCard(
                  key: ValueKey(state.favorites[index].id),
                  character: state.favorites[index],
                );
              },
              separatorBuilder: (context, index) => const SizedBox(height: 8),
            );
          } else if (state is FavoriteError) {
            return Center(child: Text(state.message));
          }
          return const Center(child: Text('Unexpected State'));
        },
      ),
    );
  }
}
