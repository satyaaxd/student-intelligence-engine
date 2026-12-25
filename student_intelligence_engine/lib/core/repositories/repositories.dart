import '../models/models.dart';
import '../data/mock/mock_data.dart';

abstract class RealityCheckRepository {
  Future<RealityReport> analyzeIdea(Idea idea);
}

class MockRealityCheckRepository implements RealityCheckRepository {
  @override
  Future<RealityReport> analyzeIdea(Idea idea) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 3));
    return MockData.sampleReport;
  }
}

abstract class OpportunityRepository {
  Future<List<Opportunity>> getOpportunities({String? type});
  Future<Opportunity?> getOpportunityById(String id);
}

class MockOpportunityRepository implements OpportunityRepository {
  @override
  Future<List<Opportunity>> getOpportunities({String? type}) async {
    await Future.delayed(const Duration(seconds: 1));
    if (type != null && type.isNotEmpty) {
      return MockData.opportunities.where((o) => o.type.toLowerCase() == type.toLowerCase()).toList();
    }
    return MockData.opportunities;
  }

  @override
  Future<Opportunity?> getOpportunityById(String id) async {
    await Future.delayed(const Duration(seconds: 1));
    try {
      return MockData.opportunities.firstWhere((o) => o.id == id);
    } catch (_) {
      return null;
    }
  }
}

abstract class ResearchRepository {
  Future<List<ResearchPaper>> getResearchPapers();
}

class MockResearchRepository implements ResearchRepository {
  @override
  Future<List<ResearchPaper>> getResearchPapers() async {
    await Future.delayed(const Duration(seconds: 1));
    return MockData.researchPapers;
  }
}

abstract class StudentRepository {
  Future<Student> getCurrentStudent();
}

class MockStudentRepository implements StudentRepository {
  @override
  Future<Student> getCurrentStudent() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return MockData.currentStudent;
  }
}
