import 'package:aurora/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:aurora/shared/riverpod_legacy.dart';

import '../../../shared/services/model_routed_llm_service.dart';
import '../../settings/presentation/settings_provider.dart';
import '../application/cleaner_orchestrator.dart';
import '../application/cleaner_policy_engine.dart';
import '../application/heuristic_cleaner_directory_planner.dart';
import '../application/llm_cleaner_ai_advisor.dart';
import '../application/llm_cleaner_directory_planner.dart';
import '../data/cleaner_scan_service.dart';
import '../data/soft_delete_executor.dart';
import '../domain/cleaner_directory_planner.dart';
import '../domain/cleaner_models.dart';
import '../domain/cleaner_services.dart';

final cleanerScannerProvider = Provider<CleanerScanner>((ref) {
  return CleanerScanService(
    directoryPlanner: ref.watch(cleanerDirectoryPlannerProvider),
  );
});

final cleanerDeleteExecutorProvider = Provider<CleanerDeleteExecutor>((ref) {
  return const CleanerSoftDeleteExecutor();
});

final cleanerPolicyEngineProvider = Provider<CleanerPolicyEngine>((ref) {
  return const CleanerPolicyEngine();
});

final cleanerAiAdvisorProvider = Provider<LlmCleanerAiAdvisor>((ref) {
  return LlmCleanerAiAdvisor(
    llmService: ModelRoutedLlmService(ref.watch(settingsProvider)),
  );
});

final cleanerFallbackDirectoryPlannerProvider =
    Provider<CleanerDirectoryPlanner>((ref) {
  return const HeuristicCleanerDirectoryPlanner();
});

final cleanerDirectoryPlannerProvider =
    Provider<CleanerDirectoryPlanner>((ref) {
  final settings = ref.watch(settingsProvider);
  final llmService = ModelRoutedLlmService(settings);
  final fallbackPlanner = ref.watch(cleanerFallbackDirectoryPlannerProvider);
  final context = CleanerAiContext(
    language: settings.language,
    model: settings.executionModel ?? settings.selectedModel,
    providerId: settings.executionProviderId ?? settings.activeProviderId,
    redactPaths: true,
  );
  return LlmCleanerDirectoryPlanner(
    llmService: llmService,
    context: context,
    fallbackPlanner: fallbackPlanner,
  );
});

final cleanerOrchestratorProvider = Provider<CleanerOrchestrator>((ref) {
  return CleanerOrchestrator(
    deleteExecutor: ref.watch(cleanerDeleteExecutorProvider),
  );
});

class CleanerState {
  final bool isAnalyzing;
  final bool isDeleting;
  final bool canContinueAnalyze;
  final bool stopRequested;
  final int processedCandidates;
  final int totalCandidates;
  final int processedBatches;
  final int totalBatches;
  final String? error;
  final CleanerRunResult? runResult;
  final CleanerDeleteBatchResult? lastDeleteResult;

  const CleanerState({
    this.isAnalyzing = false,
    this.isDeleting = false,
    this.canContinueAnalyze = false,
    this.stopRequested = false,
    this.processedCandidates = 0,
    this.totalCandidates = 0,
    this.processedBatches = 0,
    this.totalBatches = 0,
    this.error,
    this.runResult,
    this.lastDeleteResult,
  });

  CleanerState copyWith({
    bool? isAnalyzing,
    bool? isDeleting,
    bool? canContinueAnalyze,
    bool? stopRequested,
    int? processedCandidates,
    int? totalCandidates,
    int? processedBatches,
    int? totalBatches,
    Object? error = _cleanerSentinel,
    Object? runResult = _cleanerSentinel,
    Object? lastDeleteResult = _cleanerSentinel,
  }) {
    return CleanerState(
      isAnalyzing: isAnalyzing ?? this.isAnalyzing,
      isDeleting: isDeleting ?? this.isDeleting,
      canContinueAnalyze: canContinueAnalyze ?? this.canContinueAnalyze,
      stopRequested: stopRequested ?? this.stopRequested,
      processedCandidates: processedCandidates ?? this.processedCandidates,
      totalCandidates: totalCandidates ?? this.totalCandidates,
      processedBatches: processedBatches ?? this.processedBatches,
      totalBatches: totalBatches ?? this.totalBatches,
      error: error == _cleanerSentinel ? this.error : error as String?,
      runResult: runResult == _cleanerSentinel
          ? this.runResult
          : runResult as CleanerRunResult?,
      lastDeleteResult: lastDeleteResult == _cleanerSentinel
          ? this.lastDeleteResult
          : lastDeleteResult as CleanerDeleteBatchResult?,
    );
  }
}

const Object _cleanerSentinel = Object();

class CleanerNotifier extends StateNotifier<CleanerState> {
  final Ref _ref;

  CleanerScanOptions? _rescanOptions;
  late CleanerAiContext _context;
  final _pending = <String, CleanerCandidate>{};

  CleanerNotifier(this._ref) : super(const CleanerState());

  Future<void> analyze({
    CleanerScanOptions options = const CleanerScanOptions(),
  }) async {
    if (state.isAnalyzing) return;

    _rescanOptions = null;
    _context = _buildAiContext();
    _pending.clear();

    state = state.copyWith(
      isAnalyzing: true,
      canContinueAnalyze: false,
      stopRequested: false,
      processedCandidates: 0,
      totalCandidates: 0,
      processedBatches: 0,
      totalBatches: 0,
      error: null,
      runResult: null,
    );

    try {
      final candidates = await _ref.read(cleanerScannerProvider).scan(
            options,
            shouldStop: _isStopRequested,
          );
      final policy = _ref.read(cleanerPolicyEngineProvider);
      final reviews = {
        for (final candidate in candidates)
          candidate.id: policy.pendingReview(candidate, _context.language),
      };
      if (state.stopRequested || candidates.isEmpty) {
        if (state.stopRequested) _rescanOptions = options;
        state = state.copyWith(
          isAnalyzing: false,
          canContinueAnalyze: _rescanOptions != null,
          stopRequested: false,
          totalCandidates: reviews.length,
          runResult: _ref
              .read(cleanerOrchestratorProvider)
              .summarize(reviews.values.toList()),
        );
        return;
      }

      for (final candidate in candidates) {
        _pending[candidate.id] = candidate;
      }
      state = state.copyWith(totalCandidates: reviews.length);
      await _analyzePending(reviews);
    } catch (e) {
      final l10n = _localizations();
      state = state.copyWith(
        isAnalyzing: false,
        stopRequested: false,
        canContinueAnalyze: false,
        error: l10n.cleanerErrorAnalyzeFailed('$e'),
      );
    }
  }

  void requestStopAnalyze() {
    if (!state.isAnalyzing) return;
    state = state.copyWith(stopRequested: true);
  }

  Future<void> continueAnalyze() async {
    if (state.isAnalyzing || !state.canContinueAnalyze) return;

    final options = _rescanOptions;
    if (options != null) {
      await analyze(options: options);
      return;
    }

    final reviews = {
      for (final item in state.runResult!.items) item.candidate.id: item,
    };
    state = state.copyWith(
        isAnalyzing: true, canContinueAnalyze: false, error: null);
    try {
      await _analyzePending(reviews);
    } catch (e) {
      state = state.copyWith(
        isAnalyzing: false,
        stopRequested: false,
        canContinueAnalyze: true,
        error: _localizations().cleanerErrorContinueFailed('$e'),
      );
    }
  }

  Future<void> _analyzePending(Map<String, CleanerReviewItem> reviews) async {
    final policy = _ref.read(cleanerPolicyEngineProvider);
    final orchestrator = _ref.read(cleanerOrchestratorProvider);
    final completedBatches = state.processedBatches;
    await _ref.read(cleanerAiAdvisorProvider).suggest(
          candidates: _pending.values.toList(),
          context: _context,
          shouldStop: _isStopRequested,
          onBatch: (suggestions, totalBatches) {
            for (final suggestion in suggestions) {
              final candidate = _pending.remove(suggestion.candidateId)!;
              reviews[candidate.id] =
                  policy.evaluate(candidate: candidate, suggestion: suggestion);
            }
            state = state.copyWith(
              runResult: orchestrator.summarize(reviews.values.toList()),
              processedCandidates: reviews.length - _pending.length,
              processedBatches: state.processedBatches + 1,
              totalBatches: completedBatches + totalBatches,
            );
          },
        );
    state = state.copyWith(
      isAnalyzing: false,
      stopRequested: false,
      canContinueAnalyze: _pending.isNotEmpty,
      runResult:
          state.runResult ?? orchestrator.summarize(reviews.values.toList()),
    );
  }

  CleanerAiContext _buildAiContext() {
    final settings = _ref.read(settingsProvider);
    return CleanerAiContext(
      language: settings.language,
      model: settings.executionModel ?? settings.selectedModel,
      providerId: settings.executionProviderId ?? settings.activeProviderId,
      redactPaths: true,
    );
  }

  bool _isStopRequested() => state.stopRequested;

  Future<void> deleteRecommended({
    bool includeReviewRequired = false,
  }) async {
    final runResult = state.runResult;
    if (runResult == null) return;

    state = state.copyWith(
      isDeleting: true,
      error: null,
    );

    try {
      final decisions = includeReviewRequired
          ? {
              CleanerDecision.deleteRecommend,
              CleanerDecision.reviewRequired,
            }
          : {
              CleanerDecision.deleteRecommend,
            };
      final deleteResult =
          await _ref.read(cleanerOrchestratorProvider).deleteByDecision(
                runResult,
                decisions: decisions,
              );
      state = state.copyWith(
        isDeleting: false,
        lastDeleteResult: deleteResult,
      );
    } catch (e) {
      final l10n = _localizations();
      state = state.copyWith(
        isDeleting: false,
        error: l10n.cleanerErrorDeleteFailed('$e'),
      );
    }
  }

  Future<void> deleteByIds(List<String> candidateIds) async {
    final runResult = state.runResult;
    if (runResult == null || candidateIds.isEmpty) return;

    state = state.copyWith(
      isDeleting: true,
      error: null,
    );

    try {
      final deleteResult =
          await _ref.read(cleanerOrchestratorProvider).deleteByIds(
                runResult,
                candidateIds,
              );
      state = state.copyWith(
        isDeleting: false,
        lastDeleteResult: deleteResult,
      );
    } catch (e) {
      final l10n = _localizations();
      state = state.copyWith(
        isDeleting: false,
        error: l10n.cleanerErrorDeleteFailed('$e'),
      );
    }
  }

  AppLocalizations _localizations() {
    final lang = _context.language.toLowerCase();
    final locale = Locale(lang.startsWith('zh') ? 'zh' : 'en');
    return lookupAppLocalizations(locale);
  }
}

final cleanerProvider = StateNotifierProvider<CleanerNotifier, CleanerState>(
  (ref) => CleanerNotifier(ref),
);
