import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/messages.dart';
import '../../../core/error/failure.dart';
import '../../../domain/entities/character_entity.dart';
import '../../../domain/usecases/get_all_characters.dart';
import 'character_list_state.dart';

class CharacterListCubit extends Cubit<CharacterListState> {
  final GetAllCharacters getAllCharacters;

  CharacterListCubit({required this.getAllCharacters})
      : super(CharacterListEmpty());

  int page = 1;

  void loadCharacters() async {
    if (state is CharacterListLoading) return;

    final currentState = state;

    var oldCharacters = <CharacterEntity>[];
    if (currentState is CharacterListLoaded) {
      oldCharacters = currentState.charactersList;
    }

    emit(CharacterListLoading(oldCharacters, isFirstFetch: page == 1));

    final failureOrCharacters = await getAllCharacters(page);

    failureOrCharacters.fold(
      (error) => emit(CharacterListError(message: _mapFailureToMessage(error))),
      (character) {
        page++;
        final characters = (state as CharacterListLoading).oldCharactersList;
        characters.addAll(character);
        emit(CharacterListLoaded(characters));
      },
    );
  }

  void updateFavorites(List<CharacterEntity> favorites) {
    if (state is CharacterListLoaded) {
      final currentList = (state as CharacterListLoaded).charactersList;

      final favoriteIds = favorites.map((e) => e.id).toSet();

      final updatedList = currentList.map((character) {
        return character.copyWith(
          isFavorite: favoriteIds.contains(character.id),
        );
      }).toList();

      emit(CharacterListLoaded(updatedList));
    }
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) {
      return serverFailureMessage;
    } else if (failure is CacheFailure) {
      return cacheFailureMessage;
    } else {
      return 'Unexpected Error';
    }
  }
}
