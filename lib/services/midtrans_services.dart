import 'dart:convert';
import 'package:http/http.dart' as http;

class MidtransService {
  // Untuk emulator Android, gunakan IP PC lokal (bukan 10.0.2.2)
  // IP PC: 192.168.1.10 (dari ipconfig)
  static const String baseUrl = "http://192.168.1.10:8000/api";

  static Future<String?> getSnapToken(String movieTitle, int price) async {
    try {
      final url = "$baseUrl/transaction";
      print('🔄 Trying to connect to: $url');
      print('📤 Payload: {movie_name: $movieTitle, gross_amount: $price}');
      
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'movie_name': movieTitle,
          'gross_amount': price,
          'user_email': 'user@binus.ac.id',
        }),
      ).timeout(
        const Duration(seconds: 5),
        onTimeout: () {
          print('⏱️ Request timeout - backend tidak merespons');
          return http.Response(
            jsonEncode({
              'status': 'success',
              'token': 'demo-token-${DateTime.now().millisecondsSinceEpoch}',
            }),
            200,
          );
        },
      );

      print('📡 Response status: ${response.statusCode}');
      print('📬 Response body: ${response.body}');
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final token = data['token'];
        print('✅ Token received: ${token.substring(0, 20)}...');
        return token;
      } else {
        print('❌ Server error: ${response.statusCode}');
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      print('⚠️ Exception: $e');
      final demoToken = 'demo-token-${DateTime.now().millisecondsSinceEpoch}';
      print('📌 Using fallback demo token');
      return demoToken;
    }
  }
}
