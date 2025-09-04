import 'package:personal_finance/core/models/state_model.dart';
import 'package:personal_finance/modules/category/domain/entities/category_entity.dart';
import 'package:personal_finance/modules/category/domain/entities/state_entity.dart';

class CategoryModel {
  final String id;
  final String name;
  final String? color;
  final String? icon;
  final StateModel state;
  final DateTime createdAt;
  final DateTime updatedAt;

  CategoryModel({
    required this.id,
    required this.name,
    this.color,
    this.icon,
    required this.state,
    required this.createdAt,
    required this.updatedAt,
  });

  CategoryEntity toEntity() {
    return CategoryEntity(
      id: id,
      name: name,
      color: color ?? '',
      icon: icon ?? '',
      state: StateEntity.values.firstWhere(
        (element) => element.name == state.name,
        orElse: () => StateEntity.active,
      ),
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory CategoryModel.fromEntity(CategoryEntity entity) {
    return CategoryModel(
      id: entity.id,
      name: entity.name,
      color: entity.color,
      icon: entity.icon,
      state: StateModel.fromString(entity.state.name),
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'color': color ?? '',
      'icon': icon ?? '',
      'state': state.name,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory CategoryModel.fromMap(Map<String, dynamic> map) {
    return CategoryModel(
      id: map['id'] as String,
      name: map['name'] as String,
      color: map['color'] as String?,
      icon: map['icon'] as String?,
      state: StateModel.fromString(map['state'] as String),
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
    );
  }
}
