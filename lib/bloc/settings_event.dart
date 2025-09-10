abstract class SettingsEvent {}

class ChangeThemeEvent extends SettingsEvent {
  final bool isDarkTheme;
  ChangeThemeEvent(this.isDarkTheme);
}

class ChangeNameEvent extends SettingsEvent {
  final String name;
  ChangeNameEvent(this.name);
}

class LoadSettingsEvent extends SettingsEvent {}