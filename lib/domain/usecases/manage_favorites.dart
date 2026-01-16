import 'package:dartz/dartz.dart';
import '../../core/error/failure.dart';
import '../entities/character_entity.dart';
import '../repositories/character_repository.dart';

class AddCharacterToFavorites {
  final CharacterRepository repository;
  AddCharacterToFavorites(this.repository);

  Future<Either<Failure, void>> call(CharacterEntity character) async {
    return await repository.addCharacterToFavorites(character);
  }
}

class RemoveCharacterFromFavorites {
  final CharacterRepository repository;
  RemoveCharacterFromFavorites(this.repository);

  Future<Either<Failure, void>> call(int id) async {
    return await repository.removeCharacterFromFavorites(id);
  }
}
