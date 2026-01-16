import 'package:dartz/dartz.dart';
import '../../core/error/failure.dart';
import '../entities/character_entity.dart';
import '../repositories/character_repository.dart';

class GetFavoriteCharacters {
  final CharacterRepository repository;

  GetFavoriteCharacters(this.repository);

  Future<Either<Failure, List<CharacterEntity>>> call() async {
    return await repository.getFavoriteCharacters();
  }
}
