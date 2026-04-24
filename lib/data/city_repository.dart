import 'database_service.dart';
import '../models/data_models.dart';

class CityRepository {
  final _dbService = DatabaseService.instance;

  Future<List<CityCost>> searchCities(String query) async {
    try {
      final db = await _dbService.database;
      if (db == null) return [];

      final List<Map<String, dynamic>> maps = await db.query(
        'city_costs',
        where: 'city LIKE ? OR country LIKE ?',
        whereArgs: ['%$query%', '%$query%'],
        limit: 5,
      );

      return List.generate(maps.length, (i) {
        return CityCost.fromMap(maps[i]);
      });
    } catch (e) {
      return [];
    }
  }

  Future<List<MacroIndex>> getTopEconomicIndices() async {
    final db = await _dbService.database;
    if (db == null) return [];

    final List<Map<String, dynamic>> maps = await db.query(
      'macro_indices',
      orderBy: 'purchasing_power_index DESC',
      limit: 10,
    );

    return List.generate(maps.length, (i) {
      return MacroIndex.fromMap(maps[i]);
    });
  }
}
