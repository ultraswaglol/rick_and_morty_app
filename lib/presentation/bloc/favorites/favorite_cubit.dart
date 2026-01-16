import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:rick_and_morty_app/domain/entities/character_entity.dart';
import 'package:rick_and_morty_app/domain/usecases/get_favorite_characters.dart';
import 'package:rick_and_morty_app/domain/usecases/manage_favorites.dart';

enum SortOption { byName, byStatus }

abstract class FavoriteState extends Equatable {
  const FavoriteState();
  @override
  List<Object> get props => [];
}

class FavoriteLoading extends FavoriteState {}

class FavoriteLoaded extends FavoriteState {
  final List<CharacterEntity> favorites;
  final SortOption currentSort;

  const FavoriteLoaded(this.favorites, {this.currentSort = SortOption.byName});

  @override
  List<Object> get props => [favorites, currentSort];
}

class FavoriteError extends FavoriteState {
  final String message;
  const FavoriteError(this.message);
  @override
  List<Object> get props => [message];
}

class FavoriteCubit extends Cubit<FavoriteState> {
  final GetFavoriteCharacters getFavoriteCharacters;
  final AddCharacterToFavorites addCharacterToFavorites;
  final RemoveCharacterFromFavorites removeCharacterFromFavorites;

  List<CharacterEntity> _cachedList = [];
  SortOption _currentSort = SortOption.byName;

  FavoriteCubit({
    required this.getFavoriteCharacters,
    required this.addCharacterToFavorites,
    required this.removeCharacterFromFavorites,
  }) : super(FavoriteLoading());

  void loadFavorites() async {
    emit(FavoriteLoading());
    final failureOrData = await getFavoriteCharacters();
    failureOrData.fold(
      (failure) => emit(const FavoriteError('Ошибка загрузки избранного')),
      (favorites) {
        _cachedList = favorites;
        _applySort();
      },
    );
  }

  void addFavorite(CharacterEntity character) async {
    await addCharacterToFavorites(character);
    loadFavorites();
  }

  void removeFavorite(int id) async {
    await removeCharacterFromFavorites(id);
    loadFavorites();
  }

  void sortFavorites(SortOption option) {
    _currentSort = option;
    _applySort();
  }

  void _applySort() {
    final sortedList = List<CharacterEntity>.from(_cachedList);

    if (_currentSort == SortOption.byName) {
      sortedList.sort((a, b) => a.name.compareTo(b.name));
    } else if (_currentSort == SortOption.byStatus) {
      sortedList.sort((a, b) => a.status.compareTo(b.status));
    }

    emit(FavoriteLoaded(sortedList, currentSort: _currentSort));
  }
}
