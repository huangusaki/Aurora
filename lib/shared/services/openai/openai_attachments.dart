part of '../openai_llm_service.dart';

const Set<String> _supportedVisionImageMimes = {
  'image/jpeg',
  'image/png',
  'image/gif',
  'image/webp',
};

class _AttachmentBinaryPayload {
  final String mimeType;
  final String base64Data;

  const _AttachmentBinaryPayload({
    required this.mimeType,
    required this.base64Data,
  });
}

_AttachmentBinaryPayload _normalizeAttachmentBinaryPayload({
  required String mimeType,
  required Uint8List bytes,
}) {
  if (!mimeType.startsWith('image/')) {
    return _AttachmentBinaryPayload(
      mimeType: mimeType,
      base64Data: base64Encode(bytes),
    );
  }

  final detectedMime = detectImageMimeType(bytes);
  if (detectedMime != null &&
      _supportedVisionImageMimes.contains(detectedMime)) {
    return _AttachmentBinaryPayload(
      mimeType: detectedMime,
      base64Data: base64Encode(bytes),
    );
  }

  final decoded = img.decodeImage(bytes);
  if (decoded == null) {
    return _AttachmentBinaryPayload(
      mimeType: detectedMime ?? mimeType,
      base64Data: base64Encode(bytes),
    );
  }

  final transcoded = img.encodeJpg(decoded, quality: 90);
  if (transcoded.isEmpty) {
    return _AttachmentBinaryPayload(
      mimeType: detectedMime ?? mimeType,
      base64Data: base64Encode(bytes),
    );
  }

  return _AttachmentBinaryPayload(
    mimeType: 'image/jpeg',
    base64Data: base64Encode(transcoded),
  );
}

String? _normalizeImageDataUrl(String url) {
  if (!url.startsWith('data:')) return url;
  final commaIndex = url.indexOf(',');
  if (commaIndex <= 0) return null;
  final header = url.substring(0, commaIndex);
  final rawPayload = url.substring(commaIndex + 1);
  final headerMatch =
      RegExp(r'^data:([^;]+);base64$', caseSensitive: false).firstMatch(header);
  if (headerMatch == null) return null;

  final declaredMime = (headerMatch.group(1) ?? '').toLowerCase();
  if (!declaredMime.startsWith('image/')) return url;

  final payload = normalizeBase64Payload(rawPayload);
  if (_supportedVisionImageMimes.contains(declaredMime)) {
    final prefixBytes = tryDecodeBase64Prefix(payload, maxChars: 512);
    if (prefixBytes != null && prefixBytes.isNotEmpty) {
      final detectedMime = detectImageMimeType(prefixBytes);
      if (detectedMime == null || detectedMime == declaredMime) {
        return 'data:$declaredMime;base64,$payload';
      }
      if (_supportedVisionImageMimes.contains(detectedMime)) {
        return 'data:$detectedMime;base64,$payload';
      }
    }
  }

  Uint8List bytes;
  try {
    bytes = base64Decode(payload);
  } catch (_) {
    return null;
  }
  if (bytes.isEmpty) return null;

  final normalized = _normalizeAttachmentBinaryPayload(
    mimeType: declaredMime,
    bytes: bytes,
  );
  return 'data:${normalized.mimeType};base64,${normalized.base64Data}';
}

List<Map<String, dynamic>> _sanitizeOutgoingImageMessages(
  List<Map<String, dynamic>> apiMessages, {
  required String selectedModel,
  required String baseUrl,
}) {
  final List<Map<String, dynamic>> sanitized = [];
  final isGeminiModel = selectedModel.toLowerCase().contains('gemini');
  final enforceGeminiRoleCompat =
      isGeminiModel && _isOfficialGeminiOpenAIEndpoint(baseUrl);
  for (final msg in apiMessages) {
    final Map<String, dynamic> newMsg = Map<String, dynamic>.from(msg);
    final role = (newMsg['role'] ?? '').toString().toLowerCase();
    final content = newMsg['content'];
    if (content is List) {
      final List<dynamic> newContent = [];
      bool removedImage = false;
      bool removedForGeminiRoleCompat = false;
      for (final item in content) {
        if (item is Map && item['type'] == 'image_url') {
          if (enforceGeminiRoleCompat && role != 'user') {
            // Gemini OpenAI-compatible chat/completions currently rejects
            // non-user image parts on the official endpoint and expects
            // assistant parts to be text/refusal.
            removedImage = true;
            removedForGeminiRoleCompat = true;
            continue;
          }
          final imageUrlObj = item['image_url'];
          final url = imageUrlObj is Map ? imageUrlObj['url'] : null;
          if (url is String && url.startsWith('data:')) {
            final normalizedUrl = _normalizeImageDataUrl(url);
            if (normalizedUrl == null) {
              removedImage = true;
              continue;
            }
            final Map<String, dynamic> newItem =
                Map<String, dynamic>.from(item);
            if (imageUrlObj is Map) {
              final newImageUrlObj = Map<String, dynamic>.from(imageUrlObj);
              newImageUrlObj['url'] = normalizedUrl;
              newItem['image_url'] = newImageUrlObj;
            } else {
              newItem['image_url'] = {'url': normalizedUrl};
            }
            newContent.add(newItem);
            continue;
          }
        }
        newContent.add(item);
      }
      if (newContent.isEmpty && removedImage) {
        if (removedForGeminiRoleCompat) {
          newMsg['content'] =
              '[Image omitted: unsupported in non-user role for Gemini compatibility]';
        } else {
          newMsg['content'] = '[Image omitted: invalid or unsupported format]';
        }
      } else {
        newMsg['content'] = newContent;
      }
    }
    sanitized.add(newMsg);
  }
  return sanitized;
}

String? _extractImageUrlFromContent(dynamic content) {
  if (content is! List) return null;
  for (int i = content.length - 1; i >= 0; i--) {
    final item = content[i];
    if (item is! Map) continue;
    if (item['type'] != 'image_url') continue;
    final imageUrlObj = item['image_url'];
    if (imageUrlObj is Map) {
      final url = imageUrlObj['url'];
      if (url is String && url.trim().isNotEmpty) return url;
    } else if (imageUrlObj is String && imageUrlObj.trim().isNotEmpty) {
      return imageUrlObj;
    }
  }
  return null;
}

bool _contentHasImagePart(dynamic content) {
  if (content is! List) return false;
  for (final item in content) {
    if (item is Map && item['type'] == 'image_url') return true;
  }
  return false;
}

List<Map<String, dynamic>> _applyGeminiImageEditFallback(
  List<Map<String, dynamic>> apiMessages, {
  required String selectedModel,
  required String baseUrl,
}) {
  // Legacy proxy escape hatch. Disabled by default because it rewrites role
  // semantics by moving assistant images into the latest user turn.
  final isGeminiModel = selectedModel.toLowerCase().contains('gemini');
  if (!isGeminiModel) return apiMessages;
  if (_isOfficialGeminiOpenAIEndpoint(baseUrl)) return apiMessages;

  final List<Map<String, dynamic>> result =
      apiMessages.map((m) => Map<String, dynamic>.from(m)).toList();

  final lastUserIndex = result.lastIndexWhere(
      (m) => (m['role'] ?? '').toString().toLowerCase() == 'user');
  if (lastUserIndex <= 0) return result;

  final userMessage = Map<String, dynamic>.from(result[lastUserIndex]);
  final userContent = userMessage['content'];
  if (_contentHasImagePart(userContent)) return result;

  String? referenceImageUrl;
  int sourceAssistantIndex = -1;
  for (int i = lastUserIndex - 1; i >= 0; i--) {
    final role = (result[i]['role'] ?? '').toString().toLowerCase();
    if (role != 'assistant') continue;
    referenceImageUrl = _extractImageUrlFromContent(result[i]['content']);
    if (referenceImageUrl != null) {
      sourceAssistantIndex = i;
      break;
    }
  }
  if (referenceImageUrl == null) return result;

  final List<dynamic> nextContent = [
    {
      'type': 'image_url',
      'image_url': {'url': referenceImageUrl},
    }
  ];

  if (userContent is String) {
    if (userContent.trim().isNotEmpty) {
      nextContent.add({'type': 'text', 'text': userContent});
    }
  } else if (userContent is List) {
    nextContent.addAll(userContent);
  } else if (userContent != null) {
    final fallbackText = userContent.toString();
    if (fallbackText.trim().isNotEmpty) {
      nextContent.add({'type': 'text', 'text': fallbackText});
    }
  }

  userMessage['content'] = nextContent;
  result[lastUserIndex] = userMessage;

  // Avoid duplicated reference image: once moved into current user turn,
  // strip image parts from the source assistant turn.
  if (sourceAssistantIndex >= 0) {
    final sourceMessage =
        Map<String, dynamic>.from(result[sourceAssistantIndex]);
    final sourceContent = sourceMessage['content'];
    if (sourceContent is List) {
      final stripped = <dynamic>[];
      for (final item in sourceContent) {
        if (item is Map && item['type'] == 'image_url') continue;
        stripped.add(item);
      }
      if (stripped.isEmpty) {
        // Keep the request valid for legacy proxy chains if the rewrite emptied
        // the original assistant turn.
        result.removeAt(sourceAssistantIndex);
      } else {
        sourceMessage['content'] = stripped;
        result[sourceAssistantIndex] = sourceMessage;
      }
    }
  }

  return result;
}

List<Map<String, dynamic>> _compressImagesTask(
    List<Map<String, dynamic>> apiMessages) {
  return apiMessages.map((message) {
    final content = message['content'];
    return {
      ...message,
      if (content is List) 'content': content.map(_compressImagePart).toList(),
    };
  }).toList();
}

dynamic _compressImagePart(dynamic item) {
  if (item is! Map || item['type'] != 'image_url') return item;
  final imageInfo = item['image_url'];
  if (imageInfo is! Map) return item;
  final url = imageInfo['url'];
  if (url is! String || !url.startsWith('data:image/')) return item;
  final commaIndex = url.indexOf(',');
  if (commaIndex < 0) return item;

  try {
    final bytes = base64Decode(url.substring(commaIndex + 1));
    final image = img.decodeImage(bytes);
    if (image == null) return item;
    int targetWidth = image.width;
    int targetHeight = image.height;
    if (targetWidth > 1920 || targetHeight > 1080) {
      final aspectRatio = targetWidth / targetHeight;
      if (aspectRatio > 1920 / 1080) {
        targetWidth = 1920;
        targetHeight = (1920 / aspectRatio).round();
      } else {
        targetHeight = 1080;
        targetWidth = (1080 * aspectRatio).round();
      }
    }
    final resized = (targetWidth != image.width || targetHeight != image.height)
        ? img.copyResize(image, width: targetWidth, height: targetHeight)
        : image;
    final compressed = base64Encode(img.encodeJpg(resized, quality: 85));
    return {
      ...item,
      'image_url': {...imageInfo, 'url': 'data:image/jpeg;base64,$compressed'},
    };
  } catch (_) {
    return item;
  }
}
