import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'locator_service.dart' as di;
import 'data/models/character_model.dart';
import 'data/datasources/character_local_data_source.dart';
import 'presentation/pages/home_page.dart';

import 'core/theme/app_theme.dart';
import 'presentation/bloc/theme/theme_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  Hive.registerAdapter(CharacterModelAdapter());

  await Hive.openBox<CharacterModel>(cachedCharactersBoxName);
  await Hive.openBox<CharacterModel>(favoriteCharactersBoxName);

  await Hive.openBox(settingsBoxName);

  await di.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ThemeCubit>(
      create: (context) => di.sl<ThemeCubit>(),
      child: BlocBuilder<ThemeCubit, bool>(
        builder: (context, isDark) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Rick and Morty',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
            home: const HomePage(),
          );
        },
      ),
    );
  }
}
