import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';

const String settingsBoxName = 'SETTINGS_BOX';
const String themeKey = 'is_dark_theme';

class ThemeCubit extends Cubit<bool> {
  ThemeCubit() : super(true) {
    _loadTheme();
  }

  void _loadTheme() {
    final box = Hive.box(settingsBoxName);
    final isDark = box.get(themeKey, defaultValue: true);
    emit(isDark);
  }

  void toggleTheme() {
    final box = Hive.box(settingsBoxName);
    final newMode = !state;
    box.put(themeKey, newMode);
    emit(newMode);
  }
}
