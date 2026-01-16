import 'package:dartz/dartz.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../../core/error/failure.dart';
import '../../domain/entities/character_entity.dart';
import '../../domain/repositories/character_repository.dart';
import '../datasources/character_local_data_source.dart';
import '../datasources/character_remote_data_source.dart';
import '../models/character_model.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  final CharacterRemoteDataSource remoteDataSource;
  final CharacterLocalDataSource localDataSource;
  final InternetConnectionChecker connectionChecker;

  CharacterRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.connectionChecker,
  });

  @override
  Future<Either<Failure, List<CharacterEntity>>> getAllCharacters(
      int page) async {
    if (await connectionChecker.hasConnection) {
      try {
        final remoteModels = await remoteDataSource.getAllCharacters(page);

        final favorites = await localDataSource.getFavoriteCharacters();
        final favoriteIds = favorites.map((e) => e.id).toSet();

        final List<CharacterModel> mergedModels = remoteModels.map((model) {
          if (favoriteIds.contains(model.id)) {
            return CharacterModel(
              id: model.id,
              name: model.name,
              status: model.status,
              species: model.species,
              gender: model.gender,
              originName: model.originName,
              locationName: model.locationName,
              imageUrl: model.imageUrl,
              isFavorite: true,
            );
          }
          return model;
        }).toList();

        if (page == 1) {
          await localDataSource.cacheCharacters(mergedModels);
        }

        return Right(mergedModels.map((m) => m.toEntity()).toList());
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      try {
        final localModels = await localDataSource.getLastCharacters();
        return Right(localModels.map((m) => m.toEntity()).toList());
      } on CacheException {
        return Left(CacheFailure());
      }
    }
  }

  @override
  Future<Either<Failure, List<CharacterEntity>>> getFavoriteCharacters() async {
    try {
      final localModels = await localDataSource.getFavoriteCharacters();
      return Right(localModels.map((m) => m.toEntity()).toList());
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> addCharacterToFavorites(
      CharacterEntity character) async {
    try {
      final model = CharacterModel.fromEntity(character);

      final modelToSave = CharacterModel(
        id: model.id,
        name: model.name,
        status: model.status,
        species: model.species,
        gender: model.gender,
        originName: model.originName,
        locationName: model.locationName,
        imageUrl: model.imageUrl,
        isFavorite: true,
      );

      await localDataSource.addToFavorites(modelToSave);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> removeCharacterFromFavorites(int id) async {
    try {
      await localDataSource.removeFromFavorites(id);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure());
    }
  }
}
