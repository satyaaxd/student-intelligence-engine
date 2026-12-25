class Student {
  final String id;
  final String name;
  final String degree;
  final String college;
  final String year;
  final List<String> skills;
  final List<String> interests;
  final List<String> careerGoals;

  const Student({
    required this.id,
    required this.name,
    required this.degree,
    required this.college,
    required this.year,
    required this.skills,
    required this.interests,
    required this.careerGoals,
  });
}

class Idea {
  final String id;
  final String title;
  final String problem;
  final String targetUsers;
  final List<String> technologies;
  final List<String> features;

  Idea({
    required this.id,
    required this.title,
    required this.problem,
    required this.targetUsers,
    required this.technologies,
    required this.features,
  });

  Idea copyWith({
    String? title,
    String? problem,
    String? targetUsers,
    List<String>? technologies,
    List<String>? features,
  }) {
    return Idea(
      id: id,
      title: title ?? this.title,
      problem: problem ?? this.problem,
      targetUsers: targetUsers ?? this.targetUsers,
      technologies: technologies ?? this.technologies,
      features: features ?? this.features,
    );
  }
}

class Evidence {
  final String id;
  final String type; // e.g., 'Research Paper', 'Web Product'
  final String title;
  final String source;
  final String relevance; // 'HIGH RELEVANCE', 'MEDIUM RELEVANCE'
  final String strength;
  final String? url;

  const Evidence({
    required this.id,
    required this.type,
    required this.title,
    required this.source,
    required this.relevance,
    required this.strength,
    this.url,
  });
}

class OverlapCard {
  final String title;
  final String severity; // 'HIGH', 'MEDIUM', 'LOW'
  final String explanation;
  final List<Evidence> evidences;

  const OverlapCard({
    required this.title,
    required this.severity,
    required this.explanation,
    this.evidences = const [],
  });
}

class RealityReport {
  final String id;
  final Idea idea;
  final String status; // 'PARTIAL OVERLAP', 'HIGH OVERLAP', 'LOW OVERLAP', 'INSUFFICIENT EVIDENCE'
  final String summary;
  final List<OverlapCard> overlaps;
  final List<String> unknowns;
  final List<String> differentiations;
  final String nextAction;

  const RealityReport({
    required this.id,
    required this.idea,
    required this.status,
    required this.summary,
    required this.overlaps,
    required this.unknowns,
    required this.differentiations,
    required this.nextAction,
  });
}

class Opportunity {
  final String id;
  final String title;
  final String organization;
  final String type; // 'Hackathon', 'Internship', 'Job'
  final String location;
  final String deadline;
  final int matchScore;
  final String whyMatches;
  final List<String> skills;
  final String description;

  const Opportunity({
    required this.id,
    required this.title,
    required this.organization,
    required this.type,
    required this.location,
    required this.deadline,
    required this.matchScore,
    required this.whyMatches,
    required this.skills,
    required this.description,
  });
}

class ResearchPaper {
  final String id;
  final String title;
  final String authors;
  final String year;
  final String domain;
  final String relevance;
  final String keyInsight;

  const ResearchPaper({
    required this.id,
    required this.title,
    required this.authors,
    required this.year,
    required this.domain,
    required this.relevance,
    required this.keyInsight,
  });
}
