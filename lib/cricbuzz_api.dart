import 'dart:convert';
import 'package:http/http.dart' as http;

class CricbuzzAPI {
  static const String apiKey = '9c266cbb0cmsh9e640f6d033dbe0p1e896bjsn8dc54097736c';
  static const String apiHost = 'cricbuzz-cricket.p.rapidapi.com';
  static const String baseUrl = 'https://cricbuzz-cricket.p.rapidapi.com';

  // Get current/recent matches
  static Future<List<dynamic>> getMatches() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/matches/v1/recent'),
        headers: {
          'x-rapidapi-host': apiHost,
          'x-rapidapi-key': apiKey,
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        // Extract matches from typeMatches
        List<dynamic> allMatches = [];
        if (data['typeMatches'] != null) {
          for (var typeMatch in data['typeMatches']) {
            if (typeMatch['seriesMatches'] != null) {
              for (var seriesMatch in typeMatch['seriesMatches']) {
                if (seriesMatch['seriesAdWrapper'] != null) {
                  var matches = seriesMatch['seriesAdWrapper']['matches'];
                  if (matches != null) {
                    allMatches.addAll(matches);
                  }
                }
              }
            }
          }
        }
        
        return allMatches;
      }
      return [];
    } catch (e) {
      ('Error fetching matches: $e');
      return [];
    }
  }

  // Get live matches
  static Future<List<dynamic>> getLiveMatches() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/matches/v1/live'),
        headers: {
          'x-rapidapi-host': apiHost,
          'x-rapidapi-key': apiKey,
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        List<dynamic> allMatches = [];
        if (data['typeMatches'] != null) {
          for (var typeMatch in data['typeMatches']) {
            if (typeMatch['seriesMatches'] != null) {
              for (var seriesMatch in typeMatch['seriesMatches']) {
                if (seriesMatch['seriesAdWrapper'] != null) {
                  var matches = seriesMatch['seriesAdWrapper']['matches'];
                  if (matches != null) {
                    allMatches.addAll(matches);
                  }
                }
              }
            }
          }
        }
        
        return allMatches;
      }
      return [];
    } catch (e) {
      ('Error fetching live matches: $e');
      return [];
    }
  }

  // Get upcoming matches
  static Future<List<dynamic>> getUpcomingMatches() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/matches/v1/upcoming'),
        headers: {
          'x-rapidapi-host': apiHost,
          'x-rapidapi-key': apiKey,
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        List<dynamic> allMatches = [];
        if (data['typeMatches'] != null) {
          for (var typeMatch in data['typeMatches']) {
            if (typeMatch['seriesMatches'] != null) {
              for (var seriesMatch in typeMatch['seriesMatches']) {
                if (seriesMatch['seriesAdWrapper'] != null) {
                  var matches = seriesMatch['seriesAdWrapper']['matches'];
                  if (matches != null) {
                    allMatches.addAll(matches);
                  }
                }
              }
            }
          }
        }
        
        return allMatches;
      }
      return [];
    } catch (e) {
      ('Error fetching upcoming matches: $e');
      return [];
    }
  }

  // Get match scorecard
  static Future<Map<String, dynamic>?> getScorecard(int matchId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/mcenter/v1/$matchId/hscard'),
        headers: {
          'x-rapidapi-host': apiHost,
          'x-rapidapi-key': apiKey,
        },
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
      return null;
    } catch (e) {
      ('Error fetching scorecard: $e');
      return null;
    }
  }

  // Get combined matches (live + recent + upcoming)
  static Future<List<dynamic>> getAllMatches() async {
    try {
      List<dynamic> allMatches = [];
      
      // Get live matches first
      final live = await getLiveMatches();
      allMatches.addAll(live);
      
      // Get recent matches
      final recent = await getMatches();
      allMatches.addAll(recent);
      
      // Get upcoming matches
      final upcoming = await getUpcomingMatches();
      allMatches.addAll(upcoming);
      
      // Remove duplicates based on matchId
      final uniqueMatches = <int, dynamic>{};
      for (var match in allMatches) {
        if (match['matchInfo'] != null && match['matchInfo']['matchId'] != null) {
          uniqueMatches[match['matchInfo']['matchId']] = match;
        }
      }
      
      return uniqueMatches.values.toList();
    } catch (e) {
      ('Error fetching all matches: $e');
      return [];
    }
  }
}
