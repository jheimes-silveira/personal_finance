import 'package:personal_finance/core/models/state_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:shared/shared.dart';
import 'package:shared/shared.dart';

class CreateCategoriesMigration {
  static const String tableName = 'categories';

  static Future<void> up(Database db) async {
    final now = UtilDate.now().toIso8601String();
    final defaultCategories = [
      {
        'id': '1',
        'user_id': '0',
        'name': 'Benefícios',
        'color': '#4CAF50',
        'icon': 'card_giftcard',
        'state': StateModel.active.name,
        'created_at': now,
        'updated_at': now,
      },
      {
        'id': '2',
        'user_id': '0',
        'name': 'Comissão',
        'color': '#2196F3',
        'icon': 'payments',
        'state': StateModel.active.name,
        'created_at': now,
        'updated_at': now,
      },
      {
        'id': '3',
        'user_id': '0',
        'name': 'Rendimento',
        'color': '#FFC107',
        'icon': 'trending_up',
        'state': StateModel.active.name,
        'created_at': now,
        'updated_at': now,
      },
      {
        'id': '4',
        'user_id': '0',
        'name': 'Serviço',
        'color': '#9C27B0',
        'icon': 'handyman',
        'state': StateModel.active.name,
        'created_at': now,
        'updated_at': now,
      },
      {
        'id': '5',
        'user_id': '0',
        'name': 'Alimentação',
        'color': '#FF5722',
        'icon': 'restaurant',
        'state': StateModel.active.name,
        'created_at': now,
        'updated_at': now,
      },
      {
        'id': '6',
        'user_id': '0',
        'name': 'Outros',
        'color': '#607D8B',
        'icon': 'more_horiz',
        'state': StateModel.active.name,
        'created_at': now,
        'updated_at': now,
      },
      {
        'id': '7',
        'user_id': '0',
        'name': 'Pagamentos',
        'color': '#F44336',
        'icon': 'payments',
        'state': StateModel.active.name,
        'created_at': now,
        'updated_at': now,
      },
    ];

    for (final category in defaultCategories) {
      await db.insert(tableName, category);
    }
  }
}
