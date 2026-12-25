class StudentProfile {
  final String id;
  final String name;
  final String avatarUrl;
  final String academicYear;
  final String degree;
  final String college;
  final double cgpa;
  final int projectsCount;
  final int hackathonsCount;
  final int certificationsCount;
  final List<String> interests;
  final double overallMatch;

  StudentProfile({
    required this.id,
    required this.name,
    required this.avatarUrl,
    required this.academicYear,
    required this.degree,
    required this.college,
    required this.cgpa,
    required this.projectsCount,
    required this.hackathonsCount,
    required this.certificationsCount,
    required this.interests,
    required this.overallMatch,
  });
}
