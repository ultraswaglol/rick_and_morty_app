import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/localization/app_strings.dart';
import '../../locator_service.dart';
import '../bloc/character_list/character_list_cubit.dart';
import '../bloc/favorites/favorite_cubit.dart';
import 'character_list_page.dart';
import 'favorites_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const CharacterListPage(),
    const FavoritesPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CharacterListCubit>(
          create: (context) => sl<CharacterListCubit>()..loadCharacters(),
        ),
        BlocProvider<FavoriteCubit>(
          create: (context) => sl<FavoriteCubit>()..loadFavorites(),
        ),
      ],
      child: BlocListener<FavoriteCubit, FavoriteState>(
        listener: (context, state) {
          if (state is FavoriteLoaded) {
            context.read<CharacterListCubit>().updateFavorites(state.favorites);
          }
        },
        child: Scaffold(
          body: IndexedStack(
            index: _currentIndex,
            children: _pages,
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            selectedItemColor: Theme.of(context).colorScheme.secondary,
            unselectedItemColor: Colors.grey,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            type: BottomNavigationBarType.fixed,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.list),
                label: AppStrings.charactersTitle,
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.star),
                label: AppStrings.favoritesTitle,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
