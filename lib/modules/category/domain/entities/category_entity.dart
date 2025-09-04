import 'package:equatable/equatable.dart';
import 'package:personal_finance/core/models/category_model.dart';
import 'package:personal_finance/core/models/state_model.dart';
import 'package:uuid/uuid.dart';
import 'state_entity.dart';

class CategoryEntity extends Equatable {
  final String id;
  final String name;
  final String? description;
  final String color;
  final String icon;
  final StateEntity state;
  final DateTime createdAt;
  final DateTime updatedAt;

  const CategoryEntity({
    required this.id,
    required this.name,
    this.description,
    this.color = '',
    this.icon = '',
    this.state = StateEntity.active,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        color,
        icon,
        state,
        createdAt,
        updatedAt,
      ];

  CategoryModel toModel({required String userId, String? id}) {
    final now = DateTime.now();
    return CategoryModel(
      id: id ?? const Uuid().v4(),
      userId: userId,
      name: name,
      color: color,
      icon: icon,
      state: StateModel.fromString(state.name),
      createdAt: now,
      updatedAt: now,
    );
  }
}
