import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'analysis_result.dart';
import 'api_service.dart';
import 'job_card.dart';
import 'login_screen.dart';
import 'recommendation_card.dart';
import 'score_card.dart';
import 'skills_card.dart';
import 'summary_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  File? selectedResume;
  final TextEditingController jobController = TextEditingController();

  bool isLoading = false;
  AnalysisResult? result;

  @override
  void dispose() {
    jobController.dispose();
    super.dispose();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => LoginScreen(),
      ),
    );
  }

  Future<void> pickResume() async {
    final picked = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (picked != null && picked.files.single.path != null) {
      setState(() {
        selectedResume = File(picked.files.single.path!);
      });
    }
  }

  Future<void> analyzeResume() async {
    if (selectedResume == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select a PDF resume."),
        ),
      );
      return;
    }

    if (jobController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter a Job Description."),
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getInt("user_id") ?? 1;

      final analysis = await ApiService.analyzeResume(
        resume: selectedResume!,
        jobDescription: jobController.text.trim(),
        userId: userId,
      );

      if (!mounted) return;

      setState(() {
        result = analysis;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error: $e"),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("AI Resume Analyzer"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Upload Resume",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            ElevatedButton.icon(
              onPressed: pickResume,
              icon: const Icon(Icons.upload_file),
              label: Text(
                selectedResume == null
                    ? "Choose PDF Resume"
                    : selectedResume!.path.split('/').last,
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Job Description",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: jobController,
              maxLines: 8,
              decoration: InputDecoration(
                hintText: "Paste Job Description here...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              height: 50,
              child: ElevatedButton.icon(
                onPressed: isLoading ? null : analyzeResume,
                icon: const Icon(Icons.analytics),
                label: const Text("Analyze Resume"),
              ),
            ),

            const SizedBox(height: 25),

            if (isLoading)
              const Center(
                child: CircularProgressIndicator(),
              ),

            if (result != null) ...[
              ScoreCard(
                atsScore: result!.atsScore,
                matchScore: result!.matchPercentage,
                resumeScore: result!.resumeScore,
              ),

              const SizedBox(height: 20),

              SkillsCard(
                atsChecks: result!.atsChecks,
                matchedSkills: result!.matchedSkills,
                missingSkills: result!.missingSkills,
              ),

              const SizedBox(height: 20),

              SummaryCard(
                summary: result!.summary,
              ),

              const SizedBox(height: 20),

              RecommendationCard(
                recommendations: result!.recommendations,
              ),

              const SizedBox(height: 20),

              JobCard(
                jobs: result!.recommendedJobs,
              ),
            ],
          ],
        ),
      ),
    );
  }
}