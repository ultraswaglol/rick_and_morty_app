import 'package:hive/hive.dart';
import '../models/character_model.dart';

abstract class CharacterLocalDataSource {
  Future<List<CharacterModel>> getLastCharacters();
  Future<void> cacheCharacters(List<CharacterModel> characters);
  Future<List<CharacterModel>> getFavoriteCharacters();
  Future<void> addToFavorites(CharacterModel character);
  Future<void> removeFromFavorites(int id);
}

const cachedCharactersBoxName = 'CACHED_CHARACTERS_BOX';
const favoriteCharactersBoxName = 'FAVORITE_CHARACTERS_BOX';

class CharacterLocalDataSourceImpl implements CharacterLocalDataSource {
  @override
  Future<List<CharacterModel>> getLastCharacters() async {
    final box = Hive.box<CharacterModel>(cachedCharactersBoxName);
    if (box.isNotEmpty) {
      return box.values.toList();
    } else {
      throw CacheException();
    }
  }

  @override
  Future<void> cacheCharacters(List<CharacterModel> characters) async {
    final box = Hive.box<CharacterModel>(cachedCharactersBoxName);
    await box.clear();
    for (var char in characters) {
      await box.add(char);
    }
  }

  @override
  Future<List<CharacterModel>> getFavoriteCharacters() async {
    final box = Hive.box<CharacterModel>(favoriteCharactersBoxName);
    return box.values.toList();
  }

  @override
  Future<void> addToFavorites(CharacterModel character) async {
    final box = Hive.box<CharacterModel>(favoriteCharactersBoxName);
    await box.put(
      character.id,
      character.copyWith(isFavorite: true),
    );
  }

  @override
  Future<void> removeFromFavorites(int id) async {
    final box = Hive.box<CharacterModel>(favoriteCharactersBoxName);
    await box.delete(id);
  }
}

class CacheException implements Exception {}
