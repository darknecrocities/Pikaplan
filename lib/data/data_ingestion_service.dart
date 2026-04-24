import 'dart:convert';
import 'package:csv/csv.dart';
import 'package:flutter/services.dart';
import 'package:sqflite/sqflite.dart';
import 'database_service.dart';

class DataIngestionService {
  static Future<void> ingestDatasets() async {
    final db = await DatabaseService.instance.database;
    if (db == null) return; // Skip on web

    // Check if already ingested
    final count = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM city_costs')
    );
    if (count != null && count > 0) return;

    await _ingestCityCosts(db);
    await _ingestMacroIndices(db);
  }

  static Future<void> _ingestCityCosts(Database db) async {
    final rawData = await rootBundle.loadString('assets/datasets/cost-of-living_v2.csv');
    List<List<dynamic>> rows = const CsvToListConverter().convert(rawData);

    // Skip header
    for (int i = 1; i < rows.length; i++) {
      final row = rows[i];
      if (row.isEmpty) continue;

      final Map<String, dynamic> data = {
        'city': row[0].toString(),
        'country': row[1].toString(),
      };

      for (int j = 1; j <= 55; j++) {
        var val = row[j + 1];
        data['x$j'] = (val is num) ? val.toDouble() : null;
      }
      
      data['data_quality'] = (row.last is num) ? row.last.toDouble() : 0.0;

      await db.insert('city_costs', data);
    }
  }

  static Future<void> _ingestMacroIndices(Database db) async {
    final rawData = await rootBundle.loadString('assets/datasets/cost_of_living_2026.csv');
    List<List<dynamic>> rows = const CsvToListConverter().convert(rawData);

    // Header: country,cost_of_living_index,rent_index,cost_of_living_plus_rent_index,groceries_index,restaurant_price_index,local_purchasing_power_index,year,period,continent
    for (int i = 1; i < rows.length; i++) {
      final row = rows[i];
      if (row.isEmpty) continue;

      final Map<String, dynamic> data = {
        'country': row[0].toString(),
        'cost_of_living_index': (row[1] is num) ? row[1].toDouble() : 0.0,
        'rent_index': (row[2] is num) ? row[2].toDouble() : 0.0,
        'groceries_index': (row[4] is num) ? row[4].toDouble() : 0.0,
        'local_purchasing_power_index': (row[6] is num) ? row[6].toDouble() : 0.0,
        'year': (row[7] is num) ? row[7].toInt() : 2026,
        'continent': row[9].toString(),
      };

      await db.insert('macro_indices', data);
    }
  }
}
