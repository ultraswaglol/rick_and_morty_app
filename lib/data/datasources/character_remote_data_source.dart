import 'package:dio/dio.dart';
import '../models/character_model.dart';

abstract class CharacterRemoteDataSource {
  Future<List<CharacterModel>> getAllCharacters(int page);
}

class CharacterRemoteDataSourceImpl implements CharacterRemoteDataSource {
  final Dio dio;

  CharacterRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<CharacterModel>> getAllCharacters(int page) async {
    final response = await dio.get(
      'https://rickandmortyapi.com/api/character',
      queryParameters: {'page': page},
    );

    if (response.statusCode == 200) {
      final List<dynamic> results = response.data['results'];
      return results.map((json) => CharacterModel.fromJson(json)).toList();
    } else {
      throw ServerException();
    }
  }
}

class ServerException implements Exception {}
