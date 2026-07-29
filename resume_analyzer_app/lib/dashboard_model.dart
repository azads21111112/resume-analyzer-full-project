class DashboardModel {
  final int totalAnalysis;
  final double averageATS;
  final double averageMatch;
  final double averageResumeScore;
  final String bestJob;

  DashboardModel({
    required this.totalAnalysis,
    required this.averageATS,
    required this.averageMatch,
    required this.averageResumeScore,
    required this.bestJob,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      totalAnalysis: json["total_analyses"] ?? 0,
      averageATS: (json["average_ats_score"] ?? 0).toDouble(),
      averageMatch: (json["average_match_score"] ?? 0).toDouble(),
      averageResumeScore: (json["best_resume_score"] ?? 0).toDouble(),
      bestJob: json["last_resume"] ?? "N/A",
    );
  }
}