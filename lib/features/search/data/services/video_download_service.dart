import 'dart:convert';
import 'package:http/http.dart' as http;

class VideoDownloadService {
  static const String _apiKey = '0f5bd052femsh4c415c7cd25e0f7p1cebcfjsnb43cd2b6d42a';
  static const String _apiHost = 'porn-xnxx-api.p.rapidapi.com';
  static const String _baseUrl = 'https://porn-xnxx-api.p.rapidapi.com';

  Future<Map<String, String>> getDownloadLinks(String videoLink) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/download'),
        headers: {
          'x-rapidapi-key': _apiKey,
          'x-rapidapi-host': _apiHost,
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'video_link': videoLink,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        
        return {
          'thumbnail': data['thumbel'] ?? '',
          'video_high': data['video_high'] ?? '',
          'video_low': data['video_low'] ?? '',
        };
      } else {
        throw Exception('Failed to get download links: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching download links: $e');
    }
  }
}
