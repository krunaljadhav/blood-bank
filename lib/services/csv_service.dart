import 'package:flutter/services.dart';
import 'package:csv/csv.dart';
import '../../models/blood_bank_model.dart';

class CsvService {
  static List<BloodBank>? _cachedBanks;

  static Future<List<BloodBank>> loadBloodBanks() async {
    // 🔥 CACHE: load only once
    if (_cachedBanks != null) {
      return _cachedBanks!;
    }

    final rawData =
        await rootBundle.loadString('assets/data/blood_banks.csv');

    final List<List<dynamic>> rows =
        const CsvToListConverter().convert(rawData);

    // Skip header row
    _cachedBanks = rows
        .skip(1)
        .map((row) => BloodBank.fromCsv(row))
        .toList();

    return _cachedBanks!;
  }
}
