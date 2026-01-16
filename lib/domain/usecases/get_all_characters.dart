import 'package:dartz/dartz.dart';
import '../../core/error/failure.dart';
import '../entities/character_entity.dart';
import '../repositories/character_repository.dart';

class GetAllCharacters {
  final CharacterRepository repository;

  GetAllCharacters(this.repository);

  Future<Either<Failure, List<CharacterEntity>>> call(int page) async {
    return await repository.getAllCharacters(page);
  }
}
