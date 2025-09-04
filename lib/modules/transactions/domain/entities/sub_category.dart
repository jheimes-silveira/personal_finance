import 'package:equatable/equatable.dart';

class SubCategory extends Equatable {
  final int id;
  final int categoryId;
  final String name;
  final String? cor;
  final DateTime createdAt;
  final DateTime updatedAt;

  const SubCategory({
    required this.id,
    required this.categoryId,
    required this.name,
    this.cor,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [id, categoryId, name, cor, createdAt, updatedAt];
}
