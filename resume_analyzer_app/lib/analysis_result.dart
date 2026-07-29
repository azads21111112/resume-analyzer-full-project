class AnalysisResult {
  final double atsScore;
  final double matchPercentage;
  final double resumeScore;

  final List<dynamic> atsChecks;
  final List<dynamic> matchedSkills;
  final List<dynamic> missingSkills;
  final List<dynamic> recommendations;
  final List<dynamic> recommendedJobs;

  final String summary;

  AnalysisResult({
    required this.atsScore,
    required this.matchPercentage,
    required this.resumeScore,
    required this.atsChecks,
    required this.matchedSkills,
    required this.missingSkills,
    required this.recommendations,
    required this.recommendedJobs,
    required this.summary,
  });

  factory AnalysisResult.fromJson(Map<String, dynamic> json) {
    return AnalysisResult(
      atsScore: (json["ats_score"] ?? 0).toDouble(),
      matchPercentage: (json["match_percentage"] ?? 0).toDouble(),
      resumeScore: (json["resume_score"] ?? 0).toDouble(),

      atsChecks: List<dynamic>.from(json["ats_checks"] ?? []),
      matchedSkills: List<dynamic>.from(json["matched_skills"] ?? []),
      missingSkills: List<dynamic>.from(json["missing_skills"] ?? []),
      recommendations: List<dynamic>.from(json["recommendations"] ?? []),
      recommendedJobs: List<dynamic>.from(json["recommended_jobs"] ?? []),

      summary: json["summary"]?.toString() ?? "",
    );
  }
}