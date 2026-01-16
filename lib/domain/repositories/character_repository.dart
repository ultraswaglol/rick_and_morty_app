import 'package:dartz/dartz.dart';
import '../../core/error/failure.dart';
import '../entities/character_entity.dart';

abstract class CharacterRepository {
  Future<Either<Failure, List<CharacterEntity>>> getAllCharacters(int page);

  Future<Either<Failure, List<CharacterEntity>>> getFavoriteCharacters();

  Future<Either<Failure, void>> addCharacterToFavorites(
      CharacterEntity character);

  Future<Either<Failure, void>> removeCharacterFromFavorites(int id);
}
