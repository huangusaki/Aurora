import '../domain/cleaner_models.dart';
import '../domain/cleaner_services.dart';

class CleanerOrchestrator {
  final CleanerDeleteExecutor deleteExecutor;

  const CleanerOrchestrator({required this.deleteExecutor});

  CleanerRunResult summarize(List<CleanerReviewItem> items) {
    if (items.isEmpty) return CleanerRunResult.empty();
    return CleanerRunResult(
      analyzedAt: DateTime.now().toUtc(),
      items: items,
      summary: _buildSummary(items),
    );
  }

  Future<CleanerDeleteBatchResult> deleteByDecision(
    CleanerRunResult result, {
    Set<CleanerDecision> decisions = const {
      CleanerDecision.deleteRecommend,
    },
  }) {
    final selected = result.items
        .where((item) => decisions.contains(item.finalDecision))
        .map((item) => item.candidate)
        .toList();
    if (selected.isEmpty) {
      return Future.value(CleanerDeleteBatchResult.empty());
    }
    return deleteExecutor.softDelete(selected);
  }

  Future<CleanerDeleteBatchResult> deleteByIds(
    CleanerRunResult result,
    List<String> candidateIds,
  ) {
    final selectedIds = candidateIds.toSet();
    final selected = result.items
        .where((item) => selectedIds.contains(item.candidate.id))
        .map((item) => item.candidate)
        .toList();
    if (selected.isEmpty) {
      return Future.value(CleanerDeleteBatchResult.empty());
    }
    return deleteExecutor.softDelete(selected);
  }

  CleanerRunSummary _buildSummary(List<CleanerReviewItem> items) {
    var recommended = 0;
    var reviewRequired = 0;
    var keep = 0;
    var adjusted = 0;
    var reclaimBytes = 0;

    for (final item in items) {
      switch (item.finalDecision) {
        case CleanerDecision.deleteRecommend:
          recommended++;
          reclaimBytes += item.candidate.sizeBytes;
          break;
        case CleanerDecision.reviewRequired:
          reviewRequired++;
          break;
        case CleanerDecision.keep:
          keep++;
          break;
      }

      if (item.policyAdjusted) {
        adjusted++;
      }
    }

    return CleanerRunSummary(
      totalCandidates: items.length,
      deleteRecommendedCount: recommended,
      reviewRequiredCount: reviewRequired,
      keepCount: keep,
      policyAdjustedCount: adjusted,
      estimatedReclaimBytes: reclaimBytes,
    );
  }
}
