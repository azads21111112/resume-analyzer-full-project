import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import 'analysis_result.dart';
import 'dashboard_model.dart';
import 'history_model.dart';
import 'profile_model.dart';

class ApiService {
  // ==========================
  // Base URL
  // ==========================

  static const String baseUrl = "http://192.168.0.162:5001";

  // ==========================
  // Login
  // ==========================

  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse("$baseUrl/login"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    return jsonDecode(response.body);
  }

  // ==========================
  // Register
  // ==========================

  static Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse("$baseUrl/register"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "name": name,
        "email": email,
        "password": password,
      }),
    );

    return jsonDecode(response.body);
  }

  // ==========================
  // Resume Analysis
  // ==========================

  static Future<AnalysisResult> analyzeResume({
    required File resume,
    required String jobDescription,
    required int userId,
  }) async {
    final request = http.MultipartRequest(
      "POST",
      Uri.parse("$baseUrl/analyze"),
    );

    request.files.add(
      await http.MultipartFile.fromPath(
        "resume",
        resume.path,
      ),
    );

    request.fields["job_description"] = jobDescription;
    request.fields["user_id"] = userId.toString();

    final response = await request.send();

    final body = await response.stream.bytesToString();

    if (response.statusCode == 200) {
      final json = jsonDecode(body);

      if (json["success"] == true) {
        return AnalysisResult.fromJson(
          json["data"],
        );
      }

      throw Exception(json["message"]);
    }

    throw Exception(
      "Resume analysis failed (${response.statusCode})\n$body",
    );
  }

  // ==========================
  // Dashboard
  // ==========================

  static Future<DashboardModel> getDashboard(
      int userId,
      ) async {
    final response = await http.get(
      Uri.parse("$baseUrl/dashboard/$userId"),
    );

    print("Dashboard Response:");
    print(response.body);



    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);

      if (json["success"] == true) {
        return DashboardModel.fromJson(json["dashboard"]);
      }

      throw Exception(json["message"]);
    }

    throw Exception("Failed to load dashboard");
  }



  // ==========================
  // History
  // ==========================

  static Future<List<HistoryModel>> getHistory(
      int userId,
      ) async {
    final response = await http.get(
      Uri.parse("$baseUrl/history/$userId"),
    );

  print("History Response:");
  print(response.body);


    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);

      if (json["success"] == true) {
        final List history =
            json["history"] ?? json["data"] ?? [];

        return history
            .map(
              (e) => HistoryModel.fromJson(e),
        )
            .toList();
      }

      throw Exception(json["message"]);
    }

    throw Exception("Failed to load history");
  }



  // ==========================
  // Delete History
  // ==========================

  static Future<void> deleteHistory(
      int analysisId,
      ) async {
    final response = await http.delete(
      Uri.parse("$baseUrl/history/$analysisId"),
    );

    if (response.statusCode != 200) {
      throw Exception("Delete failed");
    }
  }

  // ==========================
  // Profile
  // ==========================

  static Future<ProfileModel> getProfile(
      int userId,
      ) async {
    final response = await http.get(
      Uri.parse("$baseUrl/profile/$userId"),
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);

      if (json["success"] == true) {
        return ProfileModel.fromJson(
          json["data"],
        );
      }

      throw Exception(json["message"]);
    }

    throw Exception("Failed to load profile");
  }
}