import 'dart:convert';
import 'package:http/http.dart' as http;

class CurrencyApi {
  final String apiKey = "cace3cdc1e23dddabb138968"; 


  Future<Map<String, String>> fetchCurrencies() async {
    final url = Uri.parse("https://v6.exchangerate-api.com/v6/$apiKey/codes");
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['result'] == 'success') {
        final List<List<dynamic>> allCodes = List<List<dynamic>>.from(data['supported_codes']);
        final Map<String, String> popularCurrencies = {
          "IDR": "Indonesian Rupiah",
          "USD": "US Dollar",
          "SGD": "Singapore Dollar",
          "JPY": "Japanese Yen",
          "EUR": "Euro",
          "MYR": "Malaysian Ringgit",
          "SAR": "Saudi Riyal",
          "AUD": "Australian Dollar",
          "KRW": "South Korean Won",
          "CNY": "Chinese Renminbi",
        };
        
        return popularCurrencies;
      } else {
        throw Exception('API Error: ${data['error-type']}');
      }
    } else {
      throw Exception('Gagal memuat mata uang (Status: ${response.statusCode})');
    }
  }
  Future<double> convertCurrency({
    required String from,
    required String to,
    required double amount,
  }) async {
    final url = Uri.parse("https://v6.exchangerate-api.com/v6/$apiKey/pair/$from/$to/$amount");
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['result'] == 'success') {
        return (data['conversion_result'] as num).toDouble();
      } else {
        throw Exception('API Error: ${data['error-type']}');
      }
    } else {
      throw Exception('Gagal konversi (Status: ${response.statusCode})');
    }
  }
}