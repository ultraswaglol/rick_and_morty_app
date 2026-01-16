import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import 'data/datasources/character_local_data_source.dart';
import 'data/datasources/character_remote_data_source.dart';
import 'data/repositories/character_repository_impl.dart';
import 'domain/repositories/character_repository.dart';
import 'domain/usecases/get_all_characters.dart';
import 'domain/usecases/get_favorite_characters.dart';
import 'domain/usecases/manage_favorites.dart';

import 'presentation/bloc/character_list/character_list_cubit.dart';
import 'presentation/bloc/favorites/favorite_cubit.dart';
import 'presentation/bloc/theme/theme_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerFactory(
    () => CharacterListCubit(getAllCharacters: sl()),
  );

  sl.registerFactory(
    () => FavoriteCubit(
      getFavoriteCharacters: sl(),
      addCharacterToFavorites: sl(),
      removeCharacterFromFavorites: sl(),
    ),
  );

  sl.registerFactory(() => ThemeCubit());

  sl.registerLazySingleton(() => GetAllCharacters(sl()));
  sl.registerLazySingleton(() => GetFavoriteCharacters(sl()));
  sl.registerLazySingleton(() => AddCharacterToFavorites(sl()));
  sl.registerLazySingleton(() => RemoveCharacterFromFavorites(sl()));

  sl.registerLazySingleton<CharacterRepository>(
    () => CharacterRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      connectionChecker: sl(),
    ),
  );

  sl.registerLazySingleton<CharacterRemoteDataSource>(
    () => CharacterRemoteDataSourceImpl(dio: sl()),
  );

  sl.registerLazySingleton<CharacterLocalDataSource>(
    () => CharacterLocalDataSourceImpl(),
  );

  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => InternetConnectionChecker());
}
