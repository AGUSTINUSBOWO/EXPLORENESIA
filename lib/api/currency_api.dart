// lib/api/currency_api.dart

import 'dart:convert';
import 'package:http/http.dart' as http;

class CurrencyApi {
  final String apiUrl = "https://v6.exchangerate-api.com/v6/cace3cdc1e23dddabb138968/latest/USD";

  Future<Map<String, dynamic>> getRates() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        return json.decode(response.body)['conversion_rates'];
      } else {
        throw Exception('Gagal memuat kurs mata uang');
      }
    } catch (e) {
      throw Exception('Error koneksi: ${e.toString()}');
    }
  }
}