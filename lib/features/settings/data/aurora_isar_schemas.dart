import 'package:isar_community/isar.dart';

import 'package:aurora/features/assistant/data/assistant_entity.dart';
import 'package:aurora/features/assistant/data/assistant_memory_item_entity.dart';
import 'package:aurora/features/assistant/data/assistant_memory_job_entity.dart';
import 'package:aurora/features/assistant/data/assistant_memory_state_entity.dart';
import 'package:aurora/features/chat/data/message_entity.dart';
import 'package:aurora/features/chat/data/session_entity.dart';
import 'package:aurora/features/chat/data/topic_entity.dart';
import 'package:aurora/features/knowledge/data/knowledge_entities.dart';
import 'package:aurora/features/settings/data/chat_preset_entity.dart';
import 'package:aurora/features/settings/data/daily_usage_stats_entity.dart';
import 'package:aurora/features/settings/data/provider_config_entity.dart';
import 'package:aurora/features/settings/data/usage_stats_entity.dart';

const auroraIsarSchemas = <CollectionSchema<dynamic>>[
  ProviderConfigEntitySchema,
  AppSettingsEntitySchema,
  MessageEntitySchema,
  SessionEntitySchema,
  UsageStatsEntitySchema,
  DailyUsageStatsEntitySchema,
  TopicEntitySchema,
  ChatPresetEntitySchema,
  AssistantEntitySchema,
  AssistantMemoryItemEntitySchema,
  AssistantMemoryStateEntitySchema,
  AssistantMemoryJobEntitySchema,
  KnowledgeBaseEntitySchema,
  KnowledgeDocumentEntitySchema,
  KnowledgeChunkEntitySchema,
];
