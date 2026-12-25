class ResearchPaper {
  final String id;
  final String title;
  final String source;
  final String year;
  final List<String> tags;
  final int relevanceScore;

  ResearchPaper({
    required this.id,
    required this.title,
    required this.source,
    required this.year,
    required this.tags,
    required this.relevanceScore,
  });
}
