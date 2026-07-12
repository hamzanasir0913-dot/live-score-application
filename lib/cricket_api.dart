import 'dart:convert';
import 'package:http/http.dart' as http;

class CricketAPI {
  static const String apiKey = 'bf70e9ce-ccd8-4992-b0ed-bf6154a74bb2';
  static const String baseUrl = 'https://api.cricapi.com/v1';

  // Get current/live matches
  static Future<List<dynamic>> getCurrentMatches() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/currentMatches?apikey=$apiKey&offset=0'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['status'] == 'success' && data['data'] != null) {
          return data['data'];
        }
      }
      return [];
    } catch (e) {
      print('Error fetching matches: $e');
      return [];
    }
  }

  // Get match details by ID
  static Future<Map<String, dynamic>?> getMatchInfo(String matchId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/match_info?apikey=$apiKey&id=$matchId'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['status'] == 'success') {
          return data['data'];
        }
      }
      return null;
    } catch (e) {
      print('Error fetching match info: $e');
      return null;
    }
  }

  // Get match score by ID
  static Future<Map<String, dynamic>?> getMatchScore(String matchId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/match_scorecard?apikey=$apiKey&id=$matchId'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['status'] == 'success') {
          return data['data'];
        }
      }
      return null;
    } catch (e) {
      print('Error fetching match score: $e');
      return null;
    }
  }
}
