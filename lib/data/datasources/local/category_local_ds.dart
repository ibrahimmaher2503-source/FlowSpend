import 'package:hive_flutter/hive_flutter.dart';

import '../../../core/config/hive_config.dart';
import '../../hive/hive_category.dart';

class CategoryLocalDs {
  Future<Box<HiveCategory>> _openBox() async {
    if (Hive.isBoxOpen(HiveConfig.categoriesBox)) {
      return Hive.box<HiveCategory>(HiveConfig.categoriesBox);
    }
    return Hive.openBox<HiveCategory>(HiveConfig.categoriesBox);
  }

  Future<List<HiveCategory>> getAll() async {
    final box = await _openBox();
    return box.values.toList();
  }

  Future<HiveCategory?> getById(String id) async {
    final box = await _openBox();
    return box.get(id);
  }

  Future<void> insert(HiveCategory category) async {
    final box = await _openBox();
    await box.put(category.id, category);
  }

  Future<void> update(HiveCategory category) async {
    final box = await _openBox();
    await box.put(category.id, category);
  }

  Future<void> delete(String id) async {
    final box = await _openBox();
    await box.delete(id);
  }
}
