import 'dart:convert';
import 'dart:math';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:isar_community/isar.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';
import 'package:aurora/shared/services/provider_capability_gateway.dart';

import '../../settings/data/settings_storage.dart';
import '../../settings/presentation/settings_provider.dart';
import '../domain/knowledge_models.dart';
import 'knowledge_entities.dart';

class KnowledgeIngestReport {
  final int successCount;
  final int failureCount;
  final List<String> errors;

  const KnowledgeIngestReport({
    required this.successCount,
    required this.failureCount,
    required this.errors,
  });
}

class KnowledgeStorage {
  KnowledgeStorage(SettingsStorage settingsStorage,
      {ProviderCapabilityGateway? gateway})
      : _isar = settingsStorage.isar,
        _gateway = gateway ?? ProviderCapabilityGateway();

  final Isar _isar;
  final ProviderCapabilityGateway _gateway;

  Future<List<KnowledgeBaseSummary>> loadBaseSummaries({
    String? scope,
    String? ownerProjectId,
  }) async {
    final allBases = await _loadBases();
    final bases = allBases.where((base) {
      final baseScope = _effectiveScope(base);
      if (scope != null && baseScope != scope) {
        return false;
      }
      if (ownerProjectId != null && base.ownerProjectId != ownerProjectId) {
        return false;
      }
      return true;
    }).toList(growable: false);

    final summaries = await Future.wait(bases.map(_summarizeBase));
    return summaries..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }

  Future<KnowledgeBaseSummary> _summarizeBase(KnowledgeBaseEntity base) async {
    return KnowledgeBaseSummary(
      baseId: base.baseId,
      name: base.name,
      description: base.description,
      isEnabled: base.isEnabled,
      documentCount: await _isar.knowledgeDocumentEntitys
          .where()
          .baseIdEqualTo(base.baseId)
          .count(),
      chunkCount: await _isar.knowledgeChunkEntitys
          .where()
          .baseIdEqualTo(base.baseId)
          .count(),
      updatedAt: base.updatedAt,
    );
  }

  Future<String> createBase({
    required String name,
    String description = '',
    String scope = KnowledgeBaseScope.chat,
    String? ownerProjectId,
  }) async {
    final now = DateTime.now();
    final id = const Uuid().v4();
    final entity = KnowledgeBaseEntity()
      ..baseId = id
      ..scope = scope
      ..ownerProjectId = ownerProjectId
      ..name = name.trim()
      ..description = description.trim()
      ..isEnabled = true
      ..createdAt = now
      ..updatedAt = now;

    await _isar.writeTxn(() async {
      await _isar.knowledgeBaseEntitys.put(entity);
    });

    return id;
  }

  Future<void> updateBase({
    required String baseId,
    String? name,
    String? description,
    bool? isEnabled,
  }) async {
    await _isar.writeTxn(() async {
      final base = await _isar.knowledgeBaseEntitys
          .filter()
          .baseIdEqualTo(baseId)
          .findFirst();
      if (base == null) return;

      if (name != null) {
        base.name = name.trim();
      }
      if (description != null) {
        base.description = description.trim();
      }
      if (isEnabled != null) {
        base.isEnabled = isEnabled;
      }
      base.updatedAt = DateTime.now();
      await _isar.knowledgeBaseEntitys.put(base);
    });
  }

  Future<String> ensureProjectBase({
    required String projectId,
    required String projectName,
    String? existingBaseId,
  }) async {
    final expectedName = '${projectName.trim()} - Knowledge';

    if (existingBaseId != null && existingBaseId.trim().isNotEmpty) {
      final byId = await _isar.knowledgeBaseEntitys
          .filter()
          .baseIdEqualTo(existingBaseId.trim())
          .findFirst();
      if (byId != null &&
          byId.scope == KnowledgeBaseScope.studioProject &&
          byId.ownerProjectId == projectId) {
        if (byId.name != expectedName) {
          byId.name = expectedName;
          byId.updatedAt = DateTime.now();
          await _isar.writeTxn(() async {
            await _isar.knowledgeBaseEntitys.put(byId);
          });
        }
        return byId.baseId;
      }
    }

    final existingByProject = await _isar.knowledgeBaseEntitys
        .filter()
        .scopeEqualTo(KnowledgeBaseScope.studioProject)
        .ownerProjectIdEqualTo(projectId)
        .findFirst();
    if (existingByProject != null) {
      if (existingByProject.name != expectedName) {
        existingByProject.name = expectedName;
        existingByProject.updatedAt = DateTime.now();
        await _isar.writeTxn(() async {
          await _isar.knowledgeBaseEntitys.put(existingByProject);
        });
      }
      return existingByProject.baseId;
    }

    return createBase(
      name: expectedName,
      description: 'Project dedicated knowledge base.',
      scope: KnowledgeBaseScope.studioProject,
      ownerProjectId: projectId,
    );
  }

  Future<void> deleteProjectBase(String projectId) async {
    final existing = await _isar.knowledgeBaseEntitys
        .filter()
        .scopeEqualTo(KnowledgeBaseScope.studioProject)
        .ownerProjectIdEqualTo(projectId)
        .findFirst();
    if (existing == null) return;
    await deleteBase(existing.baseId);
  }

  Future<KnowledgeBaseSummary?> loadBaseSummaryById(String baseId) async {
    final bases = await _loadBases();
    final base = bases.where((base) => base.baseId == baseId).firstOrNull;
    return base == null ? null : _summarizeBase(base);
  }

  Future<KnowledgeBaseSummary?> loadProjectBaseSummary(String projectId) async {
    final all = await loadBaseSummaries(
      scope: KnowledgeBaseScope.studioProject,
      ownerProjectId: projectId,
    );
    if (all.isEmpty) return null;
    return all.first;
  }

  Future<void> deleteBase(String baseId) async {
    await _isar.writeTxn(() async {
      final docs = await _isar.knowledgeDocumentEntitys
          .filter()
          .baseIdEqualTo(baseId)
          .findAll();

      for (final doc in docs) {
        await _isar.knowledgeChunkEntitys
            .filter()
            .documentIdEqualTo(doc.documentId)
            .deleteAll();
      }

      await _isar.knowledgeDocumentEntitys
          .filter()
          .baseIdEqualTo(baseId)
          .deleteAll();

      await _isar.knowledgeBaseEntitys
          .filter()
          .baseIdEqualTo(baseId)
          .deleteAll();
    });
  }

  Future<KnowledgeIngestReport> ingestFiles({
    required String baseId,
    required List<String> filePaths,
    bool useEmbedding = false,
    String? embeddingModel,
    ProviderConfig? embeddingProvider,
  }) async {
    var success = 0;
    var failed = 0;
    final errors = <String>[];

    final cleanedPaths = filePaths
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toSet()
        .toList();

    for (final filePath in cleanedPaths) {
      final docId = const Uuid().v4();
      final fileName = p.basename(filePath);

      try {
        final extracted = await _extractTextFromFile(filePath);
        if (extracted == null || extracted.trim().isEmpty) {
          throw Exception('No extractable text content.');
        }

        final chunkTexts = _splitIntoChunks(extracted);
        if (chunkTexts.isEmpty) {
          throw Exception('No valid chunks were produced.');
        }

        List<List<double>>? vectors;
        final canEmbed = useEmbedding &&
            (embeddingModel != null && embeddingModel.trim().isNotEmpty) &&
            embeddingProvider != null;

        if (canEmbed) {
          try {
            vectors = await _gateway.embedTexts(
              inputs: chunkTexts,
              model: embeddingModel.trim(),
              provider: embeddingProvider,
            );
          } catch (e) {
            errors.add(
                '$fileName: embedding failed, fallback to lexical only ($e)');
          }
        }

        final createdAt = DateTime.now();
        final chunks = <KnowledgeChunkEntity>[];
        for (int i = 0; i < chunkTexts.length; i++) {
          final text = chunkTexts[i];
          final tokens = _tokenizeForSearch(text);
          final tokenString = tokens.join(' ');

          final chunk = KnowledgeChunkEntity()
            ..chunkId = const Uuid().v4()
            ..baseId = baseId
            ..documentId = docId
            ..chunkIndex = i
            ..text = text
            ..tokens = tokenString
            ..tokenCount = tokens.length
            ..sourceLabel = '$fileName#${i + 1}'
            ..embeddingJson = (vectors != null && i < vectors.length)
                ? jsonEncode(vectors[i])
                : null
            ..createdAt = createdAt;
          chunks.add(chunk);
        }

        final doc = KnowledgeDocumentEntity()
          ..documentId = docId
          ..baseId = baseId
          ..fileName = fileName
          ..sourcePath = filePath
          ..status = 'ready'
          ..chunkCount = chunks.length
          ..createdAt = createdAt
          ..updatedAt = createdAt;
        await _replaceDocument(doc, chunks);

        success++;
      } catch (e) {
        failed++;
        errors.add('$fileName: $e');
      }
    }

    return KnowledgeIngestReport(
      successCount: success,
      failureCount: failed,
      errors: errors,
    );
  }

  Future<KnowledgeRetrievalResult> retrieveContext({
    required String query,
    required List<String> baseIds,
    int topK = 5,
    bool useEmbedding = false,
    String? embeddingModel,
    ProviderConfig? embeddingProvider,
    String? requiredScope,
    String? requiredProjectId,
  }) async {
    final trimmedQuery = query.trim();
    final pickedBaseIds = baseIds.toSet();
    if (trimmedQuery.isEmpty || pickedBaseIds.isEmpty) {
      return const KnowledgeRetrievalResult();
    }

    final allBases = await _loadBases();
    final allowedBaseIds = allBases
        .where((base) {
          final baseScope = _effectiveScope(base);
          if (!pickedBaseIds.contains(base.baseId)) {
            return false;
          }
          if (requiredScope != null && baseScope != requiredScope) {
            return false;
          }
          if (requiredProjectId != null &&
              base.ownerProjectId != requiredProjectId) {
            return false;
          }
          return true;
        })
        .map((base) => base.baseId)
        .toSet();
    if (allowedBaseIds.isEmpty) {
      return const KnowledgeRetrievalResult();
    }

    final queryTerms = _tokenizeForSearch(trimmedQuery).toSet();
    if (queryTerms.isEmpty) {
      return const KnowledgeRetrievalResult();
    }

    final chunks = await _isar.knowledgeChunkEntitys
        .where()
        .anyOf(allowedBaseIds, (q, id) => q.baseIdEqualTo(id))
        .findAll();
    if (chunks.isEmpty) {
      return const KnowledgeRetrievalResult();
    }
    // Preserve collection order across indexes for equal-scoring chunks.
    if (allowedBaseIds.length > 1) {
      chunks.sort((a, b) => a.id.compareTo(b.id));
    }

    final termFreqByDoc = <Map<String, int>>[];
    final docLengths = <int>[];
    final df = <String, int>{};
    for (final chunk in chunks) {
      var length = 0;
      final tf = <String, int>{};
      for (final token in chunk.tokens.split(' ')) {
        if (token.isEmpty) continue;
        length++;
        if (queryTerms.contains(token)) {
          tf[token] = (tf[token] ?? 0) + 1;
        }
      }
      termFreqByDoc.add(tf);
      docLengths.add(length);
      for (final term in tf.keys) {
        df[term] = (df[term] ?? 0) + 1;
      }
    }

    final n = chunks.length;
    final avgDl = docLengths.reduce((a, b) => a + b) / n;
    const k1 = 1.5;
    const b = 0.75;

    final lexicalScores = List<double>.filled(n, 0);
    for (int i = 0; i < n; i++) {
      final tf = termFreqByDoc[i];
      final dl = max(docLengths[i], 1);
      var score = 0.0;

      for (final term in queryTerms) {
        final termTf = tf[term] ?? 0;
        if (termTf <= 0) continue;

        final termDf = df[term] ?? 0;
        final idf = log(((n - termDf + 0.5) / (termDf + 0.5)) + 1.0);
        final numerator = termTf * (k1 + 1.0);
        final denominator =
            termTf + k1 * (1.0 - b + b * (dl / max(avgDl, 1.0)));
        score += idf * (numerator / denominator);
      }

      lexicalScores[i] = score;
    }

    final lexicalMin = lexicalScores.reduce(min);
    final lexicalMax = lexicalScores.reduce(max);
    double normalizeLexical(double v) {
      if ((lexicalMax - lexicalMin).abs() < 1e-9) {
        return v > 0 ? 1.0 : 0.0;
      }
      return (v - lexicalMin) / (lexicalMax - lexicalMin);
    }

    List<double>? queryVector;
    final canEmbed = useEmbedding &&
        (embeddingModel != null && embeddingModel.trim().isNotEmpty) &&
        embeddingProvider != null &&
        chunks.any((chunk) => chunk.embeddingJson?.isNotEmpty == true);

    if (canEmbed) {
      try {
        queryVector = (await _gateway.embedTexts(
          inputs: [trimmedQuery],
          model: embeddingModel.trim(),
          provider: embeddingProvider,
        ))
            .firstOrNull;
      } catch (_) {
        // Continue with keyword search when the embedding provider is unavailable.
      }
    }

    var usedEmbedding = false;
    final scored = <RetrievedKnowledgeChunk>[];
    for (int i = 0; i < n; i++) {
      final lexical = normalizeLexical(lexicalScores[i]);
      final chunk = chunks[i];
      final semantic = queryVector == null
          ? null
          : _semanticScore(queryVector, chunk.embeddingJson);
      if (semantic != null) usedEmbedding = true;
      final finalScore =
          semantic == null ? lexical : 0.65 * lexical + 0.35 * semantic;

      if (finalScore <= 0) continue;

      scored.add(
        RetrievedKnowledgeChunk(
          chunkId: chunk.chunkId,
          baseId: chunk.baseId,
          documentId: chunk.documentId,
          sourceLabel: chunk.sourceLabel,
          text: chunk.text,
          lexicalScore: lexical,
          semanticScore: semantic ?? 0.0,
          finalScore: finalScore,
        ),
      );
    }

    scored.sort((a, b) => b.finalScore.compareTo(a.finalScore));
    final limitedTopK = topK.clamp(1, 20);
    final top = scored.take(limitedTopK).toList(growable: false);

    return KnowledgeRetrievalResult(chunks: top, usedEmbedding: usedEmbedding);
  }

  Future<void> _replaceDocument(
    KnowledgeDocumentEntity doc,
    List<KnowledgeChunkEntity> chunks,
  ) async {
    await _isar.writeTxn(() async {
      final base = await _isar.knowledgeBaseEntitys.getByBaseId(doc.baseId);
      if (base == null) throw StateError('Knowledge base was removed.');
      final oldDocs = await _isar.knowledgeDocumentEntitys
          .where()
          .baseIdEqualTo(doc.baseId)
          .filter()
          .sourcePathEqualTo(doc.sourcePath)
          .findAll();
      for (final oldDoc in oldDocs) {
        await _isar.knowledgeChunkEntitys
            .where()
            .documentIdEqualTo(oldDoc.documentId)
            .deleteAll();
        await _isar.knowledgeDocumentEntitys.delete(oldDoc.id);
      }

      await _isar.knowledgeDocumentEntitys.put(doc);
      await _isar.knowledgeChunkEntitys.putAll(chunks);
      base.updatedAt = doc.updatedAt;
      await _isar.knowledgeBaseEntitys.put(base);
    });
  }

  Future<String?> _extractTextFromFile(String filePath) async {
    final ext = p.extension(filePath).toLowerCase();
    final file = File(filePath);
    if (!await file.exists()) {
      throw Exception('File not found: $filePath');
    }

    switch (ext) {
      case '.txt':
      case '.md':
      case '.csv':
      case '.json':
      case '.xml':
      case '.yaml':
      case '.yml':
        return file.readAsString();
      case '.docx':
        final bytes = await file.readAsBytes();
        return _extractDocxText(bytes);
      case '.pdf':
      case '.doc':
      case '.xlsx':
      case '.pptx':
        throw Exception('Unsupported file type for local indexing: $ext');
      default:
        throw Exception('Unsupported file extension: $ext');
    }
  }

  String _extractDocxText(List<int> bytes) {
    final archive = ZipDecoder().decodeBytes(bytes);
    final documentFile = archive.findFile('word/document.xml');
    if (documentFile == null) return '';

    final content = utf8.decode(documentFile.content as List<int>);
    final paragraphRegExp = RegExp(r'<w:p[^>]*>(.*?)</w:p>');
    final textRegExp = RegExp(r'<w:t[^>]*>(.*?)</w:t>');

    final sb = StringBuffer();
    final matches = paragraphRegExp.allMatches(content);
    for (final paragraph in matches) {
      final inner = paragraph.group(1) ?? '';
      for (final t in textRegExp.allMatches(inner)) {
        sb.write(_xmlDecode(t.group(1) ?? ''));
      }
      sb.writeln();
    }

    return sb.toString().trim();
  }

  String _xmlDecode(String input) {
    return input
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&amp;', '&')
        .replaceAll('&quot;', '"')
        .replaceAll('&apos;', "'");
  }

  List<String> _splitIntoChunks(
    String text, {
    int chunkSize = 700,
    int chunkOverlap = 100,
  }) {
    final words = text
        .replaceAll('\r\n', '\n')
        .replaceAll('\r', '\n')
        .split(RegExp(r'\s+'))
        .where((w) => w.trim().isNotEmpty)
        .toList(growable: false);

    if (words.isEmpty) return const [];
    if (words.length <= chunkSize) return [words.join(' ')];

    final chunks = <String>[];
    var start = 0;
    while (start < words.length) {
      final end = min(start + chunkSize, words.length);
      final chunkWords = words.sublist(start, end);
      chunks.add(chunkWords.join(' '));
      if (end >= words.length) break;

      final nextStart = end - chunkOverlap;
      start = nextStart > start ? nextStart : end;
    }

    return chunks;
  }

  List<String> _tokenizeForSearch(String text) {
    final lower = text.toLowerCase();
    final regex = RegExp(r'[a-z0-9]+|[\u4e00-\u9fff]');
    return regex
        .allMatches(lower)
        .map((m) => m.group(0)!)
        .where((token) => token.trim().isNotEmpty)
        .toList(growable: false);
  }

  double? _semanticScore(List<double> query, String? embeddingJson) {
    if (embeddingJson == null || embeddingJson.isEmpty || query.isEmpty) {
      return null;
    }
    final dynamic values;
    try {
      values = jsonDecode(embeddingJson);
    } on FormatException {
      return null;
    }
    if (values is! List || values.length != query.length) return null;
    var dot = 0.0;
    var normA = 0.0;
    var normB = 0.0;
    for (var i = 0; i < query.length; i++) {
      final value = values[i];
      if (value is! num) return null;
      dot += query[i] * value;
      normA += query[i] * query[i];
      normB += value * value;
    }
    if (normA == 0 || normB == 0) return null;
    final cosine = dot / (sqrt(normA) * sqrt(normB));
    return cosine.isFinite ? ((cosine + 1.0) / 2.0).clamp(0.0, 1.0) : null;
  }

  Future<List<KnowledgeBaseEntity>> _loadBases() async {
    final bases = await _isar.knowledgeBaseEntitys.where().findAll();
    final legacy = bases
        .where((base) => base.scope.trim().isEmpty)
        .toList(growable: false);
    if (legacy.isEmpty) return bases;

    await _isar.writeTxn(() async {
      final now = DateTime.now();
      for (final base in legacy) {
        base.scope = KnowledgeBaseScope.chat;
        base.updatedAt = now;
      }
      await _isar.knowledgeBaseEntitys.putAll(legacy);
    });
    return bases;
  }

  String _effectiveScope(KnowledgeBaseEntity base) {
    final scope = base.scope.trim();
    return scope.isEmpty ? KnowledgeBaseScope.chat : scope;
  }
}
