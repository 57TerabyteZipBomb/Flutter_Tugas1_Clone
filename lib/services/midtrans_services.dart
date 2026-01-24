import 'dart:convert';
import 'package:http/http.dart' as http;

class MidtransService {
  static const String baseUrl = "http://10.0.2.2:8000/api";

  static Future<String?> getSnapToken(String movieTitle, int price) async {
    final response = await http.post(
      Uri.parse("$baseUrl/transaction"),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'movie_name': movieTitle,
        'gross_amount': price,
        'user_email': 'user@binus.ac.id',
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body)['token'];
    }
    return null;
  }
}
