import 'package:personal_finance/core/models/state_model.dart';
import 'package:uuid/uuid.dart';


class CategoryModel {
  final String? id;
  final String userId;
  final String name;
  final String color;
  final String icon;
  final StateModel state;
  final DateTime createdAt;
  final DateTime updatedAt;

  CategoryModel({
    this.id,
    required this.userId,
    required this.name,
    required this.color,
    required this.icon,
    this.state = StateModel.active,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id ?? const Uuid().v4(),
      'user_id': userId,
      'name': name,
      'color': color,
      'icon': icon,
      'state': state.name,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory CategoryModel.fromMap(Map<String, dynamic> map) {
    return CategoryModel(
      id: map['id'] as String,
      userId: map['user_id'] as String,
      name: map['name'] as String,
      color: map['color'] as String,
      icon: map['icon'] as String,
      state: StateModel.fromString(map['state'] as String),
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
    );
  }

  CategoryModel copyWith({
    String? id,
    String? userId,
    String? name,
    String? color,
    String? icon,
    StateModel? state,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CategoryModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      color: color ?? this.color,
      icon: icon ?? this.icon,
      state: state ?? this.state,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
