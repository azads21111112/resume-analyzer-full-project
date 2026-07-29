class ProfileModel {
  final String name;
  final String email;
  final int totalAnalysis;
  final double averageATS;
  final double averageMatch;

  ProfileModel({
    required this.name,
    required this.email,
    required this.totalAnalysis,
    required this.averageATS,
    required this.averageMatch,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      name: json["name"] ?? "",
      email: json["email"] ?? "",
      totalAnalysis: json["total_resumes"] ?? 0,
      averageATS: (json["average_ats_score"] ?? 0).toDouble(),
      averageMatch: (json["average_match_score"] ?? 0).toDouble(),
    );
  }
}