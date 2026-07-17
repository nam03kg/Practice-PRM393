class Settings {
  final String theme;
  final bool notificationsEnabled;

  static Settings? _instance;

  Settings._internal({required this.theme, required this.notificationsEnabled});

  factory Settings({String theme = 'light', bool notificationsEnabled = true}) {
    _instance ??= Settings._internal(
      theme: theme,
      notificationsEnabled: notificationsEnabled,
    );
    return _instance!;
  }

  @override
  String toString() => 'Settings(theme: $theme, notifications: $notificationsEnabled)';
}

void main() {
  print('===================================================');
  print('🚀 LAB 3 - EXERCISE 5: FACTORY CONSTRUCTORS & CACHE');
  print('===================================================\n');

  Settings instanceA = Settings(theme: 'dark', notificationsEnabled: true);
  print('Instance A created: $instanceA');

  Settings instanceB = Settings(theme: 'light', notificationsEnabled: false);
  print('Instance B created: $instanceB');

  bool areIdentical = identical(instanceA, instanceB);
  print('\nAre both instances point to the exact same memory object? $areIdentical');

  print('\n===================================================');
}
