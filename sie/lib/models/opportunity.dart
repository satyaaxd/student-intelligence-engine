class Opportunity {
  final String id;
  final String title;
  final String organization;
  final String location;
  final int matchPercentage;
  final String type; // Internship, Job, Hackathon

  Opportunity({
    required this.id,
    required this.title,
    required this.organization,
    required this.location,
    required this.matchPercentage,
    required this.type,
  });
}
