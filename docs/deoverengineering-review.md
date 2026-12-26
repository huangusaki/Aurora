# Aurora 反过度工程化代码审查

2026-12-01 · 当前 `main` 工作区，包含 `4cd9048` 之后尚未提交的本地修改。

下表记录修复前的静态审查。问题、建议及行号均对应当时的源码，覆盖聊天与翻译、设置与备份、模型协议、MCP、写作、知识库、助手、Skills、清理和搜索。

## 2026-12-12 第二轮审查与修复

复核时本地和远端 `main` 均为 `4cd9048`。扫描了工作区 289 个应用、包、平台宿主和工具实现文件，随后沿重复片段的调用方检查状态变更、持久化和错误处理。下表仅记录本轮实际修改。

| 问题位置 | 分类 | 诊断 | 已落实的修改 |
| --- | --- | --- | --- |
| 全局与模型设置弹窗的 `_commitDraftIfNeeded` | 过度设计 | 两套表单各自维护一份保存状态。前一次异步写入返回时无条件清除修改标记，足以丢掉等待期间的编辑。模型参数列表已有条目时还会失去新增入口。 | 两个入口共用 `ProviderConfigDialog`。保存等待后续编辑全部落盘再关闭，失败保留草稿并允许重试，参数新增按钮常驻。 |
| `SettingsConfigDraft`、Gemini 快捷设置 | 过度设计、过度防御 | 改一个工具开关会临时创建再销毁四个文本控制器。聊天面板还单独解释同一组工具字段。移动端 JSON 美化失败后又尝试编码同一对象。 | 草稿仅在保存时组装参数，Gemini 字段共用 `GeminiNativeToolsFields` 和同一个解析器。无效输入就地反馈。 |
| `SettingsNotifier.addProvider`、`updateProvider`、移动端模型编辑 | 过度设计 | 新供应商先进入内存，随后按默认名称更新，会因“值相等”直接跳过写库。移动端从打开页面时捕获的模型列表回写，可能覆盖其他模型随后发生的变化。 | 空库使用事务写入默认供应商，新供应商落盘后进入列表，模型更新合并当前状态。同值重试会补写之前失败的保存。 |
| 聊天输入与消息编辑的 `_processReader` | 过度设计 | 两份实现逐一枚举六种图片格式、复制到磁盘、再替换选区。原先读图超时后，迟到的回调仍能写出无引用的附件。 | 两个入口共用 `chat_clipboard.dart`。读取成功后才写图片，使用唯一文件名，目录与 HTML 图片检查使用异步 I/O，两处沿用相同的选区和文本回退规则。 |
| 清理器两个目录规划器与 `CleanerScanService` | 过度设计 | 三处实现相同的父子目录比较。规则规划器还会把同一批候选转成列表两次。 | 统一调用 `CleanerPathPolicyPack.overlapsAnyDirectory`，收集后直接排序，按完整目录边界比较。 |
| `SettingsStorage.init` 与三个 Isar 维护工具 | 过度设计 | 桌面应用与命令行分别登记同一组 15 个集合。诊断和清理工具还各有一份相同的 Base64 碎片筛选逻辑。 | 启动、压缩重开和离线工具共用 `aurora_isar_schemas.dart`。两种维护工具沿用同一套判定条件。 |
| `BaseSearchEngine.request`、Bing、Brave、Mojeek、Yandex | 过度防御、过度设计 | 请求层捕获后原样重抛。Bing 手写 Base64 位运算，再把 UTF-8 字节逐个当字符，中文目标地址会损坏。其余三家复制了同一套 HTML 结果提取。 | 请求错误直接传回调用方。Bing 用 Dart 标准库解码并保留目标 URL 中的转义。三家共用 HTML 提取，各自声明站点选择器。 |
| `AssistantState.selectedAssistant`、`SettingsNotifier.getModelSettings` | 过度防御 | 正常的未选择或找不到条目需要抛出异常，再用通用 `catch` 转回空结果。 | 直接查找可空条目，保留原有的可空助手和空模型设置。 |

本轮在 Windows 11、Flutter 3.41.4 上完成验证。`flutter analyze --no-pub` 零诊断，主应用 19 项测试、搜索包 4 项测试全部通过。数据库用例使用临时 Isar 数据库，搜索解析用例使用离线 HTML。Windows 10 原机闪退仍待复测。

## 2026-12-01 第一轮修复记录

| 范围 | 已落实的变更 |
| --- | --- |
| 01–06 · 会话与设置 | 分支缓存重新读取真实消息 ID，备份记录父 ID。翻译历史逐字展示和恢复。单项设置在写事务内更新，预设和历史行按会话订阅。 |
| 07–11 · 请求与 MCP | Responses 终帧补足缺失输出，工具结果按调用 ID 配对。Gemini 统一使用当前路由，旧路由字段留在磁盘。MCP 原子写入配置，RPC 请求在收到答复或到期时结束。工具 schema 保留用户定义的属性名。 |
| 12–18 · 写作、知识库、助手与技能 | 损坏稿件阻止覆盖，保存失败可重试。重新导入成功后才替换旧索引，缺向量时按关键词检索。助手任务在事务内领取。技能编辑显示实际文件错误，移除了重复的 YAML 转换和无调用的 JSON 入口。 |
| 19–20 · 清理与搜索 | 只处理本批新增建议，暂停后继续待处理文件。搜索包移除无效的线程数、持久化缓存、并发和重试配置。 |

使用项目锁定的依赖和 Flutter 3.38.7 验证。静态分析零诊断，主项目 16 项测试和搜索包 2 项测试通过。Windows x64 Release 构建通过，验证包内 72 个文件均与构建产物或仓内技能原件的 SHA-256 一致。Windows 10 原机上的闪退仍待复测。

Windows 启动另核对了原生导入表和本地 1.3.5 ZIP。EXE 和插件直接依赖的 `msvcp140.dll`、`vcruntime140.dll`、`vcruntime140_1.dll` 在旧包中全部缺失，新包将三者放在 EXE 旁。窗口消息处理也已修复，只在 Flutter 控制器可用时转发字体变化，并用消息实际携带的窗口句柄调用系统默认处理函数。

## 原始审查

优先级按可观察后果排列。**高**表示可能损坏数据、请求失效或重复付费调用；**中**表示输出、交互或效率有明确偏差；**低**表示证据充分且可独立清理的维护负担。

## 会话、设置与备份

| 问题位置 | 问题分类 | 屎山诊断 | 瘦身建议 |
| --- | --- | --- | --- |
| 01 · 高 · 分支聊天 · `ChatStorage.saveHistory` | 过度设计 | 创建分支时复制了原消息。Isar 给副本分配新 ID，内存缓存却保留原 ID；新分支命中缓存时，编辑或删除会按原 ID 改到原会话。`deleteMessage` 收到的会话 ID 只用于更新缓存，数据库删除仍只看消息 ID。 [分支写入 373](../lib/features/chat/presentation/sessions_notifier.dart#L373) · [缓存赋值 235](../lib/features/chat/data/chat_storage.dart#L235) · [删除 327](../lib/features/chat/data/chat_storage.dart#L327) · [编辑 391](../lib/features/chat/data/chat_storage.dart#L391) | 批量写入后让新分支缓存失效，由数据库读回真实 ID。单条写入已有回填 ID 的正确做法。 |
| 02 · 高 · 翻译历史 · `sanitizeTranslationUserMessages` | 过度兼容 | 旧版确实把完整翻译提示存入历史；现版本已单独保存用户原文。读取历史仍扫描全部翻译用户消息，只要标记前出现指定提示语就截去前文并写回。用户翻译提示模板本身就满足条件。 [现行写入 415](../lib/features/chat/presentation/chat_notifier.dart#L415) · [加载入口 113](../lib/features/chat/presentation/chat_notifier.dart#L113) · [截断规则 19](../lib/shared/utils/translation_prompt_utils.dart#L19) · [永久回写 817](../lib/features/chat/data/chat_storage.dart#L817) | 先停止读历史时改写数据库。旧条目缺少可靠版本标识，保留原文或执行一次性迁移应由用户决定。 |
| 03 · 高 · 设置 · `saveAppSettings` / `_updateExistingAppSettings` | 过度设计 | 改单个字段也在事务外读取整份设置、重建实体，再在事务内清空集合并写回。会话与话题切换若同时读取旧快照，后提交者会撤销另一项更新。历史侧栏还与根组件重复保存最近会话。 [整对象复制 793](../lib/features/settings/data/settings_storage.dart#L793) · [清空并保存 726](../lib/features/settings/data/settings_storage.dart#L726) · [根监听 323](../lib/main.dart#L323) · [侧栏监听 353](../lib/features/history/presentation/history_content.dart#L353) | 在同一写事务内读取现有设置、原位改字段并保存，空库时才初始化。最近会话只保留一个写入入口。 |
| 04 · 高 · 备份 · `SessionBackup` 双向映射 | 过度设计 | 会话关系分别由实体、备份模型和两段手写映射维护。创建分支会写 `parentSessionId`，导出和导入都漏了它。完整备份恢复到新设备后，历史页会把子会话显示为根会话。 [写父 ID 369](../lib/features/chat/presentation/sessions_notifier.dart#L369) · [导出 219](../lib/features/sync/application/backup_service.dart#L219) · [导入 472](../lib/features/sync/application/backup_service.dart#L472) · [会话树 100](../lib/features/history/presentation/history_content.dart#L100) | 保留独立备份格式，把会话的双向映射集中到一处，往返保留父 ID。旧包缺少的信息无法从标题可靠重建。 |
| 05 · 中 · 桌面预设 · `PresetSelector._buildTriggerContent` | 过度兼容 | 用户选“默认”会清除会话预设，桌面按钮却用历史全局 `lastPresetId` 补名。旧备份能恢复这个值，导致按钮显示某个预设，而当前会话实际已清除它。移动端直接显示当前会话状态。 [回退取名 42](../lib/features/chat/presentation/widgets/preset_selector.dart#L42) · [选择默认 79](../lib/features/chat/presentation/widgets/preset_selector.dart#L79) · [清除会话预设 940](../lib/features/chat/presentation/chat_notifier.dart#L940) · [移动端 32](../lib/features/chat/presentation/widgets/mobile_preset_selector.dart#L32) | 桌面也以会话预设为准，空值直接显示“默认”。这项修复无需删除旧备份字段。 |
| 06 · 中 · 历史侧栏 · `chatStateUpdateTriggerProvider` | 过度设计 | 聊天状态更新后递增一个全局计数器。流式文本刷新也会唤醒订阅它的历史列表，再遍历会话重建树；预设按钮同样收到与预设无关的通知。状态广播的范围大于实际依赖范围。 [状态更新 49](../lib/features/chat/presentation/chat_notifier.dart#L49) · [全局计数 24](../lib/features/chat/presentation/chat_session_manager.dart#L24) · [重建树 374](../lib/features/history/presentation/history_content.dart#L374) · [预设订阅 35](../lib/features/chat/presentation/widgets/preset_selector.dart#L35) | 会话树只订阅会话结构、筛选和折叠状态。需要显示生成状态的行与预设按钮分别订阅对应会话的字段。 |

## 模型协议与 MCP

| 问题位置 | 问题分类 | 屎山诊断 | 瘦身建议 |
| --- | --- | --- | --- |
| 07 · 高 · Responses · `OpenAiResponsesChatHandler.streamResponse` 的完成事件 | 过度设计 | 普通文本先作为 `delta` 发出。完成事件又交给非流式解析器，正常的 `status` 就足以让整份正文再次发出。下游只会追加，所以两次增量“甲”“乙”加上完成快照“甲乙”，最终可显示“甲乙甲乙”。工具参数也走重复追加路径。 [发增量 149](../lib/shared/services/chat_capability_handlers.dart#L149) · [重放快照 214](../lib/shared/services/chat_capability_handlers.dart#L214) · [结束状态 386](../lib/shared/services/chat_capability_handlers.dart#L386) · [追加正文 270](../lib/features/chat/domain/ui_message.dart#L270) | 每项输出只交付一次增量。终帧补齐尚未发送的内容、图片及结束信息，同时移除只写不读的工具参数缓冲。 |
| 08 · 高 · Gemini · 流式、非流式请求各自重新选地址和密钥 | 过度兼容 | 通用路由器已经按模型覆盖配置解析地址和凭证。Gemini 又用旧参数或供应商地址覆盖结果，并在路由生效前检查另一来源的密钥。只配置路由密钥时可被判为空；配置了模型专用网关时也可能发往供应商默认地址。 [合并模型配置 143](../lib/shared/services/capability_route_resolver.dart#L143) · [旧参数 62](../lib/shared/services/gemini_native_llm_service.dart#L62) · [流式覆盖 999](../lib/shared/services/gemini_native_llm_service.dart#L999) · [非流式覆盖 1222](../lib/shared/services/gemini_native_llm_service.dart#L1222) | 统一消费一次路由解析结果，URL、鉴权头和空值检查使用同一有效配置。已有旧键的优先级放到配置读取边界处理，并明确旧配置处置策略。 |
| 09 · 高 · MCP 持久化 · `loadServers` / `saveServers`、绑定文件 | 过度防御 | 文件不存在、JSON 损坏、读取失败都会得到空配置。两份写入器又各自尝试临时写入、删除旧文件、重命名、直接写入，最后一次写失败仍正常返回；上层已经更新内存。结果可能是界面显示已保存，重启后配置丢失，甚至用空列表衍生的新配置覆盖旧文件。 [读取回退 53](../lib/features/mcp/data/mcp_server_storage.dart#L53) · [写入回退 76](../lib/features/mcp/data/mcp_server_storage.dart#L76) · [绑定同样实现 79](../lib/features/mcp/data/mcp_bindings_storage.dart#L79) · [先改内存 79](../lib/features/mcp/presentation/mcp_server_provider.dart#L79) | 只让文件不存在返回初始空值。两处复用单一的临时文件替换操作，保留上一个有效文件，成功后再确认状态，失败交给设置页处理。 |
| 10 · 高 · MCP 请求 · `JsonRpcPeer.request` | 过度设计 | 请求先注册到 `_pending`，再等待 `send` 完成，最后才给回复设超时。HTTP 的 `send` 遇到 SSE 要一直读到流结束；即使已经收到匹配 ID 的回复，只要连接保持打开，调用仍可能卡住。发送抛错也绕过超时清理。 [先等发送 55](../lib/shared/services/mcp/json_rpc_peer.dart#L55) · [开始计时 58](../lib/shared/services/mcp/json_rpc_peer.dart#L58) · [读取 SSE 159](../lib/shared/services/mcp/mcp_streamable_http_transport.dart#L159) · [等流结束 193](../lib/shared/services/mcp/mcp_streamable_http_transport.dart#L193) | 让匹配 ID 的回复结束本次请求，让同一个期限覆盖发送和应答；发送失败、超时和完成共用一次清理。保留 SSE 本身的持续接收能力。 |
| 11 · 中 · 工具描述 · `ToolSchemaSanitizer` | 过度防御 | 常规函数工具的同一棵参数树随 `function` 复制一次，单独清洗一次，又随整个 `tool` 复制一次。Gemini 清洗还在任意层删除 `$` 开头的键，连 `properties` 中名为 `$value` 的普通参数也会被删除。 [请求入口 176](../lib/shared/services/model_routed_llm_service.dart#L176) · [重复复制 22](../lib/shared/services/tool_schema_sanitizer.dart#L22) · [再次复制 30](../lib/shared/services/tool_schema_sanitizer.dart#L30) · [删除规则 42](../lib/shared/services/tool_schema_sanitizer.dart#L42) | 在协议出口遍历一次，区分 schema 关键字与调用者命名的属性。保留确有协议要求的清洗。 |

## 写作、知识库与助手

| 问题位置 | 问题分类 | 屎山诊断 | 瘦身建议 |
| --- | --- | --- | --- |
| 12 · 高 · 小说工作室 · `loadState` / `_enqueueSaveWrite` | 过度防御 | 已有稿件的 JSON 解析失败，加载函数吞错并标记“已加载”。此时新建项目会基于空列表排队保存，直接覆盖原文件。写入失败也被吞掉，编辑者无法判断修改是否落盘。 [读取与加载标记 102](../lib/features/studio/presentation/novel/novel_notifier_workflow_io.dart#L102) · [覆盖及吞错 147](../lib/features/studio/presentation/novel/novel_notifier_workflow_io.dart#L147) · [新建项目触发保存 142](../lib/features/studio/presentation/novel/novel_provider.dart#L142) | 仅在文件不存在时建立空项目列表。已有文件读坏时保留原件、显示错误并阻止覆盖；用临时文件完成替换，并把保存失败回传给编辑器。 |
| 13 · 高 · 知识库 · `ingestFiles` / `_replaceSameSource` | 过度设计 | 重新导入同一路径时，先单独提交事务删除旧文档及分块，再创建占位文档，最后才读取新文件。新文件不可读或没有可提取文本时，只留下失败记录，原本可用的索引已被删除。 [先替换 248](../lib/features/knowledge/data/knowledge_storage.dart#L248) · [后读取 264](../lib/features/knowledge/data/knowledge_storage.dart#L264) · [失败分支 340](../lib/features/knowledge/data/knowledge_storage.dart#L340) · [删除旧块 563](../lib/features/knowledge/data/knowledge_storage.dart#L563) | 先解析新内容，成功后用一次事务替换同来源的文档与分块。失败由现有导入报告反馈，保留旧索引。 |
| 14 · 中 · 知识库 · `retrieveContext` 缺失向量回退 | 过度防御 | 导入允许只建词法索引。检索时缺失向量被记为余弦分 `0`；只要查询向量生成成功，该分数就被归一化为 `0.5`。一个完全没有关键词命中的块也得到 `0.35 × 0.5 = 0.175`，可以被选入聊天上下文。 [允许无向量 308](../lib/features/knowledge/data/knowledge_storage.dart#L308) · [缺失回退 495](../lib/features/knowledge/data/knowledge_storage.dart#L495) · [归一化与混分 516](../lib/features/knowledge/data/knowledge_storage.dart#L516) · [使用检索结果 261](../lib/features/chat/presentation/chat_request_context_builder.dart#L261) | 单独表示“无向量”。有可比向量才混合两种分数，其余块沿用词法得分。 |
| 15 · 高 · 助手记忆 · `_runDueJobs` / `_runSingleJob` | 过度防御 | 任务筛选和锁检查在事务外做了两遍，真正写入 `running` 的事务却只检查记录存在。请求结束与空闲定时器交错时，两者可同时通过旧检查，各自领取同一任务并调用模型。 [两种触发 111](../lib/features/assistant/data/assistant_memory_service.dart#L111) · [候选筛选 139](../lib/features/assistant/data/assistant_memory_service.dart#L139) · [事务内领取 246](../lib/features/assistant/data/assistant_memory_service.dart#L246) · [调用模型 301](../lib/features/assistant/data/assistant_memory_service.dart#L301) | 候选扫描只负责找任务。在一次写事务内重新判定状态与租约并领取，只有领取成功的一方调用模型，保留现有重试语义。 |

## Skills、清理与搜索

| 问题位置 | 问题分类 | 屎山诊断 | 瘦身建议 |
| --- | --- | --- | --- |
| 16 · 中 · 技能编辑 · `getSkillMarkdown` / `saveSkill` | 过度防御 | 读失败返回空字符串，编辑器照常打开；写失败只记入列表状态，方法仍正常完成。桌面编辑框在 `await` 返回后关闭并显示“保存成功”。这使权限错误看起来像空文件或成功保存。 [读写回退 119](../lib/features/skills/presentation/skill_provider.dart#L119) · [构建编辑器 549](../lib/features/skills/presentation/skills_page.dart#L549) · [保存成功提示 593](../lib/features/skills/presentation/skills_page.dart#L593) | 读取、写入各传递一次真实结果。失败时保留编辑框和输入，只有写入成功才关闭并提示。 |
| 17 · 低 · 技能解析 · `SkillParser.parse` 的示例类型检查 | 过度防御 | 工具节点在第 52 行已转成普通 Map，其中 YAML 列表里的每个映射项也已转成普通 Map。随后又检查同一示例是否为 `YamlMap` 并准备再转一次；正常解析路径到不了该分支。 [先转换 52](../lib/features/skills/data/skill_parser.dart#L52) · [再次判断 68](../lib/features/skills/data/skill_parser.dart#L68) · [列表元素转换 121](../lib/features/skills/data/skill_parser.dart#L121) | 在 YAML 入口规范化一次。后续只处理规范化后的示例列表，保留对外部文件结构的校验。 |
| 18 · 低 · 技能模型 · `Skill.fromJson` / `SkillTool.fromJson` | 过度兼容 | 实际加载链从 `SKILL.md` 的 YAML 直接构造模型，工具管理器直接消费这些对象。仓内未找到 `Skill.fromJson` 调用方，`SkillTool.fromJson` 只被上层这个未使用的工厂引用。当前产品维护着一套没有读取入口的 JSON 结构。 [JSON 入口 56](../lib/features/skills/domain/skill_entity.dart#L56) · [嵌套入口 132](../lib/features/skills/domain/skill_entity.dart#L132) · [实际构造 87](../lib/features/skills/data/skill_parser.dart#L87) · [实际消费 43](../lib/shared/services/tool_manager.dart#L43) | 移除无调用的 JSON 读取链，保留 YAML 解析、领域字段和实际发给模型的工具描述。无需迁移项目现有的 Markdown 技能文件。 |
| 19 · 中 · 存储清理 · `analyzeCandidates` 和进度回调 | 过度设计 | 每批回调复制并发送截至当前的全部建议。编排器和页面状态分别把同一批数据重新放入各自的 Map；编排器最终生成的评估结果又被首次分析及继续分析两个调用方丢弃，各自再算一遍。批次越多，重复处理的旧建议越多。 [累计发送 44](../lib/features/cleaner/application/llm_cleaner_ai_advisor.dart#L44) · [再次累计 59](../lib/features/cleaner/application/cleaner_orchestrator.dart#L59) · [首次分析 226](../lib/features/cleaner/presentation/cleaner_provider.dart#L226) · [继续分析 351](../lib/features/cleaner/presentation/cleaner_provider.dart#L351) | 回调只发送本批新增建议；由持有暂停、续跑状态的一层累计，最终评估只做一次。保留删除策略和人工复核。 |
| 20 · 低 · 搜索包 · `CacheConfig.persistent`、`threads` 和策略预设 | 过度设计 | `persistent(directory)` 接受目录，但缓存实现只读写内存 Map；进程重启后结果消失。`AuroraSearch.threads` 没有读取方，并发数另行计算。导出的并发和重试配置也没有搜索入口接收。 [持久化工厂 104](../packages/aurora_search/lib/src/search_options.dart#L104) · [实际缓存 114](../packages/aurora_search/lib/src/search_options.dart#L114) · [threads 37](../packages/aurora_search/lib/src/aurora_search_client.dart#L37) · [实际并发 147](../packages/aurora_search/lib/src/aurora_search_client.dart#L147) · [重试配置 174](../packages/aurora_search/lib/src/streaming.dart#L174) | 保留真实工作的内存缓存和并发调度。移除不生效的公开选项；若还有仓外调用者，单独列出 API 变化。 |

## 建议的处理顺序

1. 先保住已有数据。优先处理分支消息 ID、翻译历史读时回写、设置并发覆盖和小说稿件保存，再处理知识库替换及备份分支关系。
2. 再统一请求与反馈的契约。优先修复 Responses 终帧、Gemini 路由、MCP 的持久化和请求超时，让界面看到真实的成功或失败。
3. 最后删除无效配置、不可达分支和重复评估。旧翻译记录、旧供应商配置和历史备份分别沿各自的格式边界处理；有关旧数据的迁移或舍弃，需先确认策略。
