class IdeaModel {
  final String rawIdea;
  final String title;
  final String problem;
  final String targetUsers;
  final List<String> technologies;
  final List<String> keyFeatures;

  const IdeaModel({
    required this.rawIdea,
    required this.title,
    required this.problem,
    required this.targetUsers,
    required this.technologies,
    required this.keyFeatures,
  });

  IdeaModel copyWith({
    String? rawIdea,
    String? title,
    String? problem,
    String? targetUsers,
    List<String>? technologies,
    List<String>? keyFeatures,
  }) {
    return IdeaModel(
      rawIdea: rawIdea ?? this.rawIdea,
      title: title ?? this.title,
      problem: problem ?? this.problem,
      targetUsers: targetUsers ?? this.targetUsers,
      technologies: technologies ?? this.technologies,
      keyFeatures: keyFeatures ?? this.keyFeatures,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'rawIdea': rawIdea,
      'title': title,
      'problem': problem,
      'targetUsers': targetUsers,
      'technologies': technologies,
      'keyFeatures': keyFeatures,
    };
  }

  factory IdeaModel.fromJson(Map<String, dynamic> json) {
    return IdeaModel(
      rawIdea: json['rawIdea'] as String? ?? '',
      title: json['title'] as String? ?? '',
      problem: json['problem'] as String? ?? '',
      targetUsers: json['targetUsers'] as String? ?? '',
      technologies: List<String>.from(
        json['technologies'] ?? const [],
      ),
      keyFeatures: List<String>.from(
        json['keyFeatures'] ?? const [],
      ),
    );
  }
}