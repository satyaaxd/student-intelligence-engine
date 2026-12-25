class RealityReportModel {
  final String overallStatus;
  final String summary;
  final List<OverlapItem> overlaps;
  final List<EvidenceItem> evidence;
  final List<String> unknowns;
  final List<String> differentiation;
  final String nextAction;

  const RealityReportModel({
    required this.overallStatus,
    required this.summary,
    required this.overlaps,
    required this.evidence,
    required this.unknowns,
    required this.differentiation,
    required this.nextAction,
  });
}

class OverlapItem {
  final String title;
  final String description;
  final String severity;

  const OverlapItem({
    required this.title,
    required this.description,
    required this.severity,
  });
}

class EvidenceItem {
  final String title;
  final String source;
  final String type;
  final String relevance;

  const EvidenceItem({
    required this.title,
    required this.source,
    required this.type,
    required this.relevance,
  });
}