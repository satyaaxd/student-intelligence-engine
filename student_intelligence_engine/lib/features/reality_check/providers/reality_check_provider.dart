import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/models/models.dart';
import '../../../core/repositories/repositories.dart';


final realityCheckRepoProvider = Provider<RealityCheckRepository>((ref) {
  return MockRealityCheckRepository();
});

final currentIdeaProvider = StateProvider<Idea?>((ref) => null);

final realityReportProvider = FutureProvider.autoDispose<RealityReport>((ref) async {
  final idea = ref.watch(currentIdeaProvider);
  if (idea == null) throw Exception('No idea set');
  final repo = ref.read(realityCheckRepoProvider);
  return repo.analyzeIdea(idea);
});