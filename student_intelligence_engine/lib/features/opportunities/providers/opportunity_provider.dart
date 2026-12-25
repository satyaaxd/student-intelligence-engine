import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/models/models.dart';
import '../../../core/repositories/repositories.dart';

final opportunityRepoProvider = Provider<OpportunityRepository>((ref) {
  return MockOpportunityRepository();
});

final opportunitiesProvider = FutureProvider.family<List<Opportunity>, String>((ref, type) async {
  final repo = ref.read(opportunityRepoProvider);
  return repo.getOpportunities(type: type.isEmpty ? null : type);
});

final opportunityDetailProvider = FutureProvider.family<Opportunity?, String>((ref, id) async {
  final repo = ref.read(opportunityRepoProvider);
  return repo.getOpportunityById(id);
});
