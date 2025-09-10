class SettingsState {
  final bool isDarkTheme;
  final String name;
  final bool isLoading;

  SettingsState({
    required this.isDarkTheme,
    required this.name,
    this.isLoading = false,
  });

  SettingsState copyWith({
    bool? isDarkTheme,
    String? name,
    bool? isLoading,
  }) {
    return SettingsState(
      isDarkTheme: isDarkTheme ?? this.isDarkTheme,
      name: name ?? this.name,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}