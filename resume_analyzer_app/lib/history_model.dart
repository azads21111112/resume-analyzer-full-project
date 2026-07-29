class HistoryModel {
  final int id;
  final String fileName;
  final double atsScore;
  final double matchScore;
  final double resumeScore;
  final String date;

  HistoryModel({
    required this.id,
    required this.fileName,
    required this.atsScore,
    required this.matchScore,
    required this.resumeScore,
    required this.date,
  });

  factory HistoryModel.fromJson(Map<String, dynamic> json) {
    return HistoryModel(
      id: json["id"] ?? 0,
      fileName: json["resume_filename"] ?? "",
      atsScore: (json["ats_score"] ?? 0).toDouble(),
      matchScore: (json["match_score"] ?? 0).toDouble(),
      resumeScore: (json["resume_score"] ?? 0).toDouble(),
      date: json["date"] ?? "",
    );
  }
}