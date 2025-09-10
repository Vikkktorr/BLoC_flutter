import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../bloc/settings_event.dart';
import '../bloc/settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc() : super(SettingsState(isDarkTheme: false, name: '', isLoading: true)) {
    on<ChangeThemeEvent>(_onChangeTheme);
    on<ChangeNameEvent>(_onChangeName);
    on<LoadSettingsEvent>(_onLoadSettings);
  }

  Future<void> _onChangeTheme(ChangeThemeEvent event, Emitter<SettingsState> emit) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkTheme', event.isDarkTheme);
    
    emit(state.copyWith(isDarkTheme: event.isDarkTheme));
  }

  Future<void> _onChangeName(ChangeNameEvent event, Emitter<SettingsState> emit) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', event.name);
    
    emit(state.copyWith(name: event.name));
  }

  Future<void> _onLoadSettings(LoadSettingsEvent event, Emitter<SettingsState> emit) async {
    final prefs = await SharedPreferences.getInstance();
    final isDarkTheme = prefs.getBool('isDarkTheme') ?? false;
    final name = prefs.getString('name') ?? '';
    
    emit(SettingsState(isDarkTheme: isDarkTheme, name: name, isLoading: false));
  }
}