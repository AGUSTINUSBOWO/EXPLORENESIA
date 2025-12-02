import 'dart:convert';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../models/ai_suggestion_model.dart'; 

class MyExploreAIService {

  //
  static const String _apiKey = "AIzaSyBL0jYp0DEL54Be8vkNhSDkmuAEn--qj8o";

  final GenerativeModel _model;

  MyExploreAIService()
      : _model = GenerativeModel(
          model: 'gemini-1.5-flash',
          apiKey: _apiKey,
          generationConfig: GenerationConfig(
            responseMimeType: "application/json",
            temperature: 0.7, 
          ),
        );


  Future<List<AiDailyPlan>> getItinerary(String userInput) async {
    
    final prompt = """
    Anda adalah asisten perjalanan 'myExploreAI' untuk aplikasi 'Explorenesia'.
    Permintaan pengguna: "$userInput"

    Tugas Anda adalah membuatkan draf rencana perjalanan (itinerary) berdasarkan permintaan itu.
    
    WAJIB kembalikan jawaban HANYA dalam format JSON yang valid.
    Struktur JSON harus berupa array dari objek 'AiDailyPlan', seperti ini:
    [
      {
        "day": 1,
        "activities": [
          {
            "time": "09:00",
            "description": "Nama Aktivitas/Tempat Utama",
            "details": "Deskripsi singkat 1-2 kalimat (misal: lokasi, harga tiket, atau tips)."
          },
          {
            "time": "12:00",
            "description": "Makan Siang: Nama Restoran",
            "details": "Deskripsi singkat tentang makanan atau tempatnya."
          },
          {
            "time": "14:00",
            "description": "Aktivitas kedua",
            "details": "Deskripsi singkat aktivitas kedua."
          }
        ]
      },
      {
        "day": 2,
        "activities": [
          {
            "time": "10:00",
            "description": "Aktivitas hari kedua",
            "details": "Deskripsi..."
          }
        ]
      }
    ]
    """;

    try {
      final content = [Content.text(prompt)];
      final response = await _model.generateContent(content);

      if (response.text == null) {
        throw Exception("AI tidak memberikan jawaban.");
      }


      String jsonString = response.text!
          .replaceAll("```json", "")
          .replaceAll("```", "")
          .trim();


      final List<dynamic> jsonList = jsonDecode(jsonString);


      return jsonList.map((item) => AiDailyPlan.fromJson(item)).toList();
      
    } catch (e) {

      print("Error memanggil AI atau parsing JSON: $e");
      throw Exception("Maaf, myExploreAI sedang sibuk. Coba lagi sesaat.");
    }
  }
}