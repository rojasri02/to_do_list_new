
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_theme.dart';

class CategoryStorage {
  static const String _key = 'todo_custom_categories';

  static final List<Map<String, dynamic>> defaultCategories = [
    {
      'name': 'Study',
      'subtitle': 'Learning and education',
      'icon': Icons.menu_book_rounded.codePoint,
      'color': AppTheme.lime.toARGB32(),
    },
    {
      'name': 'Work',
      'subtitle': 'Work and projects',
      'icon': Icons.work_rounded.codePoint,
      'color': AppTheme.peach.toARGB32(),
    },
    {
      'name': 'Personal',
      'subtitle': 'Personal activities',
      'icon': Icons.favorite_rounded.codePoint,
      'color': AppTheme.yellow.toARGB32(),
    },
    {
      'name': 'Fitness',
      'subtitle': 'Health and fitness',
      'icon': Icons.fitness_center_rounded.codePoint,
      'color': const Color(0xFFAEDFD0).toARGB32(),
    },
    {
      'name': 'General',
      'subtitle': 'Other daily activities',
      'icon': Icons.lightbulb_rounded.codePoint,
      'color': const Color(0xFFC9C0F5).toARGB32(),
    },
  ];

  // LOAD CATEGORIES
  static Future<List<Map<String, dynamic>>> loadCategories() async {
    final prefs = await SharedPreferences.getInstance();
    final savedData = prefs.getStringList(_key);

    final Map<String, Map<String, dynamic>> result = {};

    for (final item in defaultCategories) {
      result[item['name']] = Map<String, dynamic>.from(item);
    }

    if (savedData != null) {
      for (final item in savedData) {
        try {
          final decoded = jsonDecode(item);

          if (decoded is Map) {
            final category = Map<String, dynamic>.from(decoded);
            final name = category['name']?.toString() ?? '';

            if (name.isNotEmpty) {
              result[name] = category;
            }
          } else if (decoded is String) {
            _addOldCategory(result, decoded);
          }
        } catch (_) {
          // Support old saved category names.
          _addOldCategory(result, item);
        }
      }
    }

    return result.values.toList();
  }

  // SUPPORT OLD STRING CATEGORIES
  static void _addOldCategory(
      Map<String, Map<String, dynamic>> result,
      String name,
      ) {
    final cleanedName = name.trim();

    if (cleanedName.isEmpty || result.containsKey(cleanedName)) {
      return;
    }

    result[cleanedName] = {
      'name': cleanedName,
      'subtitle': 'My custom category',
      'icon': Icons.category_rounded.codePoint,
      'color': const Color(0xFFE9C6F5).toARGB32(),
    };
  }

  // SAVE ALL CATEGORIES
  static Future<void> saveCategories(
      List<Map<String, dynamic>> categories,
      ) async {
    final prefs = await SharedPreferences.getInstance();

    final data = categories
        .map((category) => jsonEncode(category))
        .toList();

    await prefs.setStringList(_key, data);
  }

  // ADD CATEGORY
  static Future<void> addCategory(
      Map<String, dynamic> category,
      ) async {
    final categories = await loadCategories();

    final name = category['name']?.toString().trim() ?? '';

    if (name.isEmpty) return;

    final exists = categories.any(
          (item) =>
      item['name'].toString().toLowerCase() ==
          name.toLowerCase(),
    );

    if (exists) return;

    categories.add(category);
    await saveCategories(categories);
  }

  // REMOVE CATEGORY
  static Future<void> removeCategory(String name) async {
    if (defaultCategories.any(
          (item) => item['name'] == name,
    )) {
      return;
    }

    final categories = await loadCategories();

    categories.removeWhere(
          (item) => item['name'] == name,
    );

    await saveCategories(categories);
  }
}
