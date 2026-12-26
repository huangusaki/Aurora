import 'package:dio/dio.dart';

import '../../features/chat/domain/message.dart';
import '../../features/settings/domain/provider_route_config.dart';
import '../../features/settings/presentation/settings_provider.dart';
import 'capability_route_resolver.dart';
import 'chat_capability_handlers.dart';
import 'gemini_native_llm_service.dart';
import 'llm_service.dart';
import 'llm_service_config.dart';
import 'llm_transport_mode.dart';
import 'openai_llm_service.dart';
import 'tool_schema_sanitizer.dart';

class _ResolvedDelegate {
  final LlmTransportMode mode;
  final Future<LLMResponseChunk> Function(
    List<Message> messages, {
    List<Map<String, dynamic>>? tools,
    String? toolChoice,
    String? model,
    String? providerId,
    CancelToken? cancelToken,
  }) getResponse;
  final Stream<LLMResponseChunk> Function(
    List<Message> messages, {
    List<Map<String, dynamic>>? tools,
    String? toolChoice,
    String? model,
    String? providerId,
    CancelToken? cancelToken,
  }) streamResponse;

  const _ResolvedDelegate({
    required this.mode,
    required this.getResponse,
    required this.streamResponse,
  });
}

class ModelRoutedLlmService implements LLMService {
  final SettingsState _settings;
  final CapabilityRouteResolver _resolver = const CapabilityRouteResolver();
  late final OpenAILLMService _openAiCompatService =
      OpenAILLMService(_settings);
  late final GeminiNativeLlmService _geminiNativeService =
      GeminiNativeLlmService(_settings);
  late final OpenAiResponsesChatHandler _responsesHandler =
      OpenAiResponsesChatHandler();
  late final AnthropicMessagesChatHandler _anthropicHandler =
      AnthropicMessagesChatHandler();

  ModelRoutedLlmService(this._settings);

  _ResolvedDelegate _resolveDelegateResolution({
    String? model,
    String? providerId,
  }) {
    final resolved = LlmServiceConfig.resolveTarget(
      settings: _settings,
      providerId: providerId,
      requestedModel: model,
    );
    final provider = resolved.provider;
    final modelName = resolved.selectedModel;
    if (modelName == null) {
      return _delegateForOpenAiCompat();
    }

    final route = _resolver.resolve(
      provider: provider,
      capability: ProviderCapability.chat,
      modelName: modelName,
    );
    final RoutedChatHandler? handler = switch (route.preset) {
      ProtocolPreset.openaiResponses => _responsesHandler,
      ProtocolPreset.anthropicMessages => _anthropicHandler,
      ProtocolPreset.geminiNativeGenerateContent => _geminiNativeService,
      _ => null,
    };
    if (handler == null) return _delegateForOpenAiCompat();
    return _ResolvedDelegate(
      mode: route.preset == ProtocolPreset.geminiNativeGenerateContent
          ? LlmTransportMode.geminiNative
          : LlmTransportMode.openaiCompat,
      getResponse: (messages,
              {tools, toolChoice, model, providerId, cancelToken}) =>
          handler.getResponse(messages,
              tools: tools,
              toolChoice: toolChoice,
              model: modelName,
              provider: provider,
              route: route,
              cancelToken: cancelToken),
      streamResponse: (messages,
              {tools, toolChoice, model, providerId, cancelToken}) =>
          handler.streamResponse(messages,
              tools: tools,
              toolChoice: toolChoice,
              model: modelName,
              provider: provider,
              route: route,
              cancelToken: cancelToken),
    );
  }

  _ResolvedDelegate _delegateForOpenAiCompat() {
    return _ResolvedDelegate(
      mode: LlmTransportMode.openaiCompat,
      getResponse: _openAiCompatService.getResponse,
      streamResponse: _openAiCompatService.streamResponse,
    );
  }

  @override
  Stream<LLMResponseChunk> streamResponse(
    List<Message> messages, {
    List<Map<String, dynamic>>? tools,
    String? toolChoice,
    String? model,
    String? providerId,
    CancelToken? cancelToken,
  }) {
    final resolution = _resolveDelegateResolution(
      model: model,
      providerId: providerId,
    );
    final sanitizedTools = ToolSchemaSanitizer.sanitizeToolsForTransportMode(
      tools,
      resolution.mode,
    );
    return resolution.streamResponse(
      messages,
      tools: sanitizedTools,
      toolChoice: toolChoice,
      model: model,
      providerId: providerId,
      cancelToken: cancelToken,
    );
  }

  @override
  Future<LLMResponseChunk> getResponse(
    List<Message> messages, {
    List<Map<String, dynamic>>? tools,
    String? toolChoice,
    String? model,
    String? providerId,
    CancelToken? cancelToken,
  }) {
    final resolution = _resolveDelegateResolution(
      model: model,
      providerId: providerId,
    );
    final sanitizedTools = ToolSchemaSanitizer.sanitizeToolsForTransportMode(
      tools,
      resolution.mode,
    );
    return resolution.getResponse(
      messages,
      tools: sanitizedTools,
      toolChoice: toolChoice,
      model: model,
      providerId: providerId,
      cancelToken: cancelToken,
    );
  }
}
