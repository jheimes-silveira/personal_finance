enum ThemeMode {
  light,
  dark,
  system,
}

class SettingsModel {
  final String? id;
  final String userId;
  final ThemeMode theme;
  final String currency;
  final String language;
  final bool notificationsEnabled;
  final DateTime createdAt;
  final DateTime updatedAt;

  SettingsModel({
    this.id,
    required this.userId,
    required this.theme,
    required this.currency,
    required this.language,
    required this.notificationsEnabled,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': userId,
      'theme': theme.name,
      'currency': currency,
      'language': language,
      'notifications_enabled': notificationsEnabled ? 1 : 0,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory SettingsModel.fromMap(Map<String, dynamic> map) {
    return SettingsModel(
      id: map['id'] as String,
      userId: map['user_id'] as String,
      theme: ThemeMode.values.firstWhere(
        (e) => e.name == map['theme'] as String,
      ),
      currency: map['currency'] as String,
      language: map['language'] as String,
      notificationsEnabled: (map['notifications_enabled'] as int) == 1,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
    );
  }

  SettingsModel copyWith({
    String? id,
    String? userId,
    ThemeMode? theme,
    String? currency,
    String? language,
    bool? notificationsEnabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return SettingsModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      theme: theme ?? this.theme,
      currency: currency ?? this.currency,
      language: language ?? this.language,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
