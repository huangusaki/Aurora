// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get settingsSaveFailed => '设置保存失败，请重试。';

  @override
  String get invalidParamValue => '请输入符合所选类型的值。';

  @override
  String get skillReadFailed => '无法读取技能文件。';

  @override
  String get skillSaveFailed => '技能保存失败，编辑内容已保留。';

  @override
  String get novelLoadFailed => '无法打开写作项目。';

  @override
  String get novelSaveFailed => '最近的修改未能保存。';

  @override
  String get appTitle => 'Aurora';

  @override
  String get newChat => '新对话';

  @override
  String get searchChatHistory => '搜索聊天记录';

  @override
  String get send => '发送';

  @override
  String get sendAndRegenerate => '发送并重新生成';

  @override
  String get retry => '重试';

  @override
  String get copy => '复制';

  @override
  String get copied => '已复制';

  @override
  String get delete => '删除';

  @override
  String get cancel => '取消';

  @override
  String get confirm => '确认';

  @override
  String get save => '保存';

  @override
  String get done => '完成';

  @override
  String get close => '关闭';

  @override
  String get yes => '是';

  @override
  String get no => '否';

  @override
  String get none => '无';

  @override
  String get optional => '可选';

  @override
  String get deleteSuccess => '删除成功';

  @override
  String get history => '历史';

  @override
  String get debugTools => '调试';

  @override
  String get modelNotSelected => '未选择模型';

  @override
  String get closeComparison => '关闭对照';

  @override
  String get bilingualComparison => '双语对照';

  @override
  String get clear => '清空';

  @override
  String get reset => '重置';

  @override
  String get translating => '翻译中...';

  @override
  String get translationResultPlaceholder => '翻译结果将显示在这里';

  @override
  String get selectModel => '选择模型';

  @override
  String get switchModel => '切换模型';

  @override
  String get deepThinking => '思考中...';

  @override
  String deepThoughtFinished(String duration) {
    return '已思考 (用时 $duration 秒)';
  }

  @override
  String get thoughtChain => '思维链';

  @override
  String get camera => '相机';

  @override
  String get photos => '相册';

  @override
  String get userSettings => '用户设置';

  @override
  String get chatExperience => '对话体验';

  @override
  String get restoreLastChatOnLaunch => '启动时恢复上次对话';

  @override
  String get restoreLastChatOnLaunchHint => '开启后，应用启动时会回到上次退出前使用的对话。';

  @override
  String get keepChatScrollPositionOnResponse => '回复时保持当前窗口位置';

  @override
  String get keepChatScrollPositionOnResponseHint =>
      '开启后，模型在生成回复（流式输出等）时会保持你当前的滚动位置不变。';

  @override
  String get llmRequestTimeoutSeconds => 'LLM 请求超时（秒）';

  @override
  String get llmRequestTimeoutSecondsHint =>
      '对所有对话 LLM 请求生效。增大该值可减少长回复或大图分析时的超时失败。';

  @override
  String get chatJumpToTop => '跳至最顶端';

  @override
  String get chatJumpToPrevMessage => '跳至上一条消息';

  @override
  String get chatJumpToNextMessage => '跳至下一条消息';

  @override
  String get chatJumpToBottom => '跳至最底端';

  @override
  String get smartTopicGeneration => '智能话题生成';

  @override
  String get smartTopicDescription => '使用 LLM 自动总结作为话题标题';

  @override
  String get generationModel => '生成模型';

  @override
  String get notSelectedFallback => '未选择 (回退到截断)';

  @override
  String get userInfo => '用户信息';

  @override
  String get userName => '用户名称';

  @override
  String get userAvatar => '用户头像';

  @override
  String get assistantAvatar => '助理头像';

  @override
  String get globalConfig => '全局配置';

  @override
  String get excludedModels => '排除模型';

  @override
  String get excludedModelsHint => '全局配置在这些模型上不生效';

  @override
  String get enterModelNameHint => '输入模型名称并回车添加';

  @override
  String get clickToChangeAvatar => '点击更换头像';

  @override
  String get aiInfo => 'AI 信息';

  @override
  String get aiName => 'AI 名称';

  @override
  String get aiNamePlaceholder => '助手';

  @override
  String get aiAvatar => 'AI 头像';

  @override
  String get pleaseEnter => '请输入';

  @override
  String changeAvatarTitle(String target) {
    return '更换$target头像';
  }

  @override
  String get removeAvatar => '移除头像';

  @override
  String permissionRequired(String name) {
    return '需要$name权限';
  }

  @override
  String permissionContent(String name) {
    return '请在设置中允许应用访问$name，以便拍摄头像。';
  }

  @override
  String get goToSettings => '去设置';

  @override
  String get keyValuePerLineHint => '每行一条：KEY=VALUE';

  @override
  String get pickImageFailed => '选择图片失败';

  @override
  String get textTranslation => '翻译';

  @override
  String get selectLanguage => '选择语言';

  @override
  String get sourceText => '原文';

  @override
  String get targetText => '译文';

  @override
  String get enterTextToTranslate => '在此输入要翻译的文本...';

  @override
  String get translateButton => '翻译';

  @override
  String get compareMode => '双语对照';

  @override
  String get enableCompare => '开启双语对照';

  @override
  String get disableCompare => '关闭双语对照';

  @override
  String get sessionDetails => '会话详情';

  @override
  String get selectOrNewTopic => '请选择或新建一个话题';

  @override
  String get edit => '编辑';

  @override
  String get add => '添加';

  @override
  String get create => '创建';

  @override
  String get enabled => '已启用';

  @override
  String get disabled => '已禁用';

  @override
  String get loading => '加载中';

  @override
  String get loadingEllipsis => '加载中...';

  @override
  String get logRecords => '日志记录';

  @override
  String get logRecordsHint => '查看最近 2000 条运行日志，按每页 100 条分页显示';

  @override
  String get logFilterHint => '显示最近 2000 条日志，每页 100 条，可按级别筛选。';

  @override
  String get noLogRecords => '暂无日志记录';

  @override
  String get previousPage => '上一页';

  @override
  String get nextPage => '下一页';

  @override
  String logPageSummary(
      int current, int totalPages, int start, int end, int totalItems) {
    return '第 $current / $totalPages 页 · $start-$end / $totalItems';
  }

  @override
  String get logLevelDebug => 'Debug';

  @override
  String get logLevelInfo => 'Info';

  @override
  String get logLevelWarning => 'Warning';

  @override
  String get logLevelError => 'Error';

  @override
  String get error => '错误';

  @override
  String errorWithMessage(String message) {
    return '错误：$message';
  }

  @override
  String get success => '成功';

  @override
  String get failed => '失败';

  @override
  String get unknown => '未知';

  @override
  String get settings => '设置';

  @override
  String get modelProvider => '模型提供';

  @override
  String get chatSettings => '对话设置';

  @override
  String get displaySettings => '外观设置';

  @override
  String get dataSettings => '数据备份';

  @override
  String get usageStats => '数据统计';

  @override
  String get agentSkills => '技能';

  @override
  String get mcpLoadFailed => '无法读取 MCP 设置，请检查配置文件后重试。';

  @override
  String get mcpSaveFailed => 'MCP 设置保存失败，请重试。';

  @override
  String get mcpTitle => 'MCP';

  @override
  String get mcpNoServers => '未配置 MCP 服务器';

  @override
  String get mcpAddServer => '添加服务器';

  @override
  String get mcpEditServer => '编辑服务器';

  @override
  String get mcpDeleteServerTitle => '删除 MCP 服务器';

  @override
  String get mcpDeleteServerConfirm => '确定要删除该 MCP 服务器吗？此操作不可撤销。';

  @override
  String get mcpTestConnection => '测试连接';

  @override
  String get mcpTestResultTitle => '测试结果';

  @override
  String get mcpToolsCount => '工具数';

  @override
  String get mcpStderr => 'stderr';

  @override
  String get mcpServerName => '服务器名称';

  @override
  String get mcpServerNameHint => '输入名称（例如：Git MCP）';

  @override
  String get mcpCommand => '命令';

  @override
  String get mcpCommandHint => '可执行文件（例如：npx）';

  @override
  String get mcpArgs => '参数';

  @override
  String get mcpArgsHint => '每行一个参数（例如：-y）';

  @override
  String get mcpCwd => '工作目录';

  @override
  String get mcpEnv => '环境变量';

  @override
  String get mcpRunInShell => '通过 shell 运行';

  @override
  String get mcpTransport => '传输方式';

  @override
  String get mcpTransportStdio => 'stdio';

  @override
  String get mcpTransportHttp => 'HTTP（Streamable）';

  @override
  String get mcpUrl => 'URL';

  @override
  String get mcpUrlHint => '服务器 URL（例如 http://127.0.0.1:3000/mcp）';

  @override
  String get mcpHeaders => '请求头';

  @override
  String get mcpStatus => '连接状态';

  @override
  String get mcpStatusConnected => '已连接';

  @override
  String get mcpStatusConnecting => '连接中';

  @override
  String get mcpStatusDisconnected => '未连接';

  @override
  String get mcpLastError => '最近错误';

  @override
  String get mcpLastConnectedAt => '最近连接';

  @override
  String get mcpLastPingAt => '最近心跳';

  @override
  String get mcpLastToolListAt => '最近 tools/list';

  @override
  String get mcpLastCallAt => '最近 tools/call';

  @override
  String get mcpCachedToolsCount => '缓存工具数';

  @override
  String get mcpLastToolListDuration => 'tools/list 耗时';

  @override
  String get mcpLastCallDuration => 'tools/call 耗时';

  @override
  String get mcpRefreshToolsCache => '刷新工具缓存';

  @override
  String get mcpRefreshToolsCacheSuccess => '工具已刷新';

  @override
  String get mcpReconnect => '重连';

  @override
  String get mcpDisconnect => '断开';

  @override
  String get mcpStderrTail => 'stderr 尾日志';

  @override
  String get mcpServersTitle => 'MCP 服务器';

  @override
  String get mcpSessionServersTitle => '会话 MCP 服务器';

  @override
  String get mcpNoEnabledServers => '没有启用的 MCP 服务器';

  @override
  String get mcpFollowAssistant => '跟随助手/默认';

  @override
  String get mcpFollowAssistantHint => '关闭后可为当前会话自定义服务器。';

  @override
  String get mcpFollowGlobal => '跟随全局';

  @override
  String get mcpFollowGlobalHint => '关闭后可为该助手自定义服务器。';

  @override
  String get mcpToggleTooltip => '会话 MCP 服务器';

  @override
  String mcpServersSelectedCount(int count) {
    return '已选择 $count 个';
  }

  @override
  String get mcpValidationErrorName => '服务器名称不能为空。';

  @override
  String get mcpValidationErrorCommand => 'stdio 传输需要填写命令。';

  @override
  String get mcpValidationErrorUrl => 'HTTP 传输需要填写 URL。';

  @override
  String get mcpValidationError => '名称和命令不能为空。';

  @override
  String get executionModel => '执行模型';

  @override
  String get executionModelHint => '用于 Worker Agent 执行技能的模型。';

  @override
  String get defaultModelSameAsChat => '默认 (跟随主对话)';

  @override
  String get agentSkillsDescription =>
      '插件从应用根目录下的 \'./skills\' 文件夹加载。创建一个包含 \'SKILL.md\' 文件的文件夹即可添加新插件。';

  @override
  String get noSkillsFound => '未在 ./skills 目录下发现插件';

  @override
  String get openSkillsFolder => '打开插件目录';

  @override
  String get instructions => '指令/说明';

  @override
  String get tools => '工具定义';

  @override
  String get newSkill => '新建插件';

  @override
  String get editSkill => '编辑插件';

  @override
  String get deleteSkill => '删除插件';

  @override
  String get deleteSkillTitle => '确认删除';

  @override
  String get deleteSkillConfirm => '确定要删除这个插件吗？此操作无法撤销。';

  @override
  String get updateSkill => '更新插件';

  @override
  String get saveSuccess => '保存成功';

  @override
  String get skillName => '插件文件夹名称';

  @override
  String get skillNameHint => '输入文件夹名称 (如 translation_helper)';

  @override
  String get skillMarkdownPlaceholder => 'SKILL.md 内容...';

  @override
  String get providerName => '供应商名称';

  @override
  String get currentProvider => '当前供应商';

  @override
  String get selectProvider => '选择供应商';

  @override
  String get addProvider => '添加供应商';

  @override
  String get deleteProvider => '删除供应商';

  @override
  String get deleteProviderConfirm => '确定要删除此供应商配置吗？此操作无法撤销。';

  @override
  String get renameProvider => '重命名供应商';

  @override
  String get enterProviderName => '请输入供应商名称';

  @override
  String get notConfigured => '未配置';

  @override
  String get noModelSelected => '未选择模型';

  @override
  String get enabledStatus => '启用状态';

  @override
  String get availableModels => '可用模型';

  @override
  String get refreshList => '刷新列表';

  @override
  String get fetchModelList => '获取模型列表';

  @override
  String get noModelsData => '暂无模型数据，请配置后点击获取';

  @override
  String get noModelsFetch => '暂无模型，请点击右上角获取';

  @override
  String get enableAll => '全部启用';

  @override
  String get disableAll => '全部禁用';

  @override
  String get configureModelParams => '为该模型配置专属参数';

  @override
  String get paramsHigherPriority => '这些参数优先级高于全局设置';

  @override
  String get noCustomParams => '暂无自定义参数';

  @override
  String get addCustomParam => '添加自定义参数';

  @override
  String get editParam => '编辑参数';

  @override
  String get paramKey => '参数名 (Key)';

  @override
  String get paramKeyPlaceholder => '例如 _aurora_image_config';

  @override
  String get paramValue => '值 (Value)';

  @override
  String get typeText => '文本';

  @override
  String get typeNumber => '数字';

  @override
  String get typeBoolean => '布尔值';

  @override
  String get typeJson => 'JSON';

  @override
  String get formatError => '格式错误';

  @override
  String get selectTopicModel => '选择话题生成模型';

  @override
  String get noModelFallback => '未选择模型将回退到默认截断逻辑';

  @override
  String get selectImage => '选择图片';

  @override
  String get cropAvatar => '裁剪头像';

  @override
  String get themeAndUiComingSoon => '主题和 UI 样式设置 (即将推出)';

  @override
  String get language => '语言';

  @override
  String get languageChinese => '中文 (简体)';

  @override
  String get languageEnglish => 'English';

  @override
  String get exportData => '导出数据';

  @override
  String get importData => '导入数据';

  @override
  String get backup => '备份';

  @override
  String get backupAndRestore => '备份与恢复';

  @override
  String get clearAllData => '清除所有数据';

  @override
  String get totalCalls => '总调用';

  @override
  String get modelCallDistribution => '模型调用分布';

  @override
  String get clearStats => '清除统计数据';

  @override
  String get clearStatsConfirm => '确定要清除所有使用统计吗？此操作无法撤销。';

  @override
  String get clearData => '清除数据';

  @override
  String get clearDataConfirm => '确定要清除所有统计数据吗？';

  @override
  String get noUsageData => '暂无使用数据';

  @override
  String callsCount(int count) {
    return '$count 次调用';
  }

  @override
  String successCount(int count) {
    return '$count 成功';
  }

  @override
  String failureCount(int count) {
    return '$count 失败';
  }

  @override
  String averageDuration(String duration) {
    return '平均: ${duration}s';
  }

  @override
  String averageFirstToken(String duration) {
    return 'TTFT: ${duration}s';
  }

  @override
  String totalTokensCount(int count) {
    return '累计: $count Tokens';
  }

  @override
  String tokensPerSecond(String tps) {
    return 'Token/s: $tps';
  }

  @override
  String get totalTokens => '累计Token';

  @override
  String get tokensPerSecondShort => 'Token/s';

  @override
  String get ttft => 'TTFT';

  @override
  String get avgDuration => '平均';

  @override
  String get mobileSettings => '移动端设置';

  @override
  String get mobileSettingsHint => '请使用顶部导航栏的设置按钮访问完整设置页面';

  @override
  String get user => '用户';

  @override
  String get translation => '翻译';

  @override
  String get theme => '主题';

  @override
  String get model => '模型';

  @override
  String get stats => '统计';

  @override
  String get about => '关于';

  @override
  String get studio => '工坊';

  @override
  String get novelWriting => '小说写作';

  @override
  String get taskOrchestration => '任务编排';

  @override
  String get createTask => '创建任务';

  @override
  String get pendingTasks => '待完成任务';

  @override
  String get taskDescription => '任务描述';

  @override
  String get decompose => '拆解任务';

  @override
  String get pause => '暂停';

  @override
  String get resume => '继续';

  @override
  String get start => '开始';

  @override
  String get novelName => '小说名称';

  @override
  String get chapterTitle => '章节标题';

  @override
  String get chapters => '章节列表';

  @override
  String get novelStructure => '小说结构';

  @override
  String get modelConfig => '模型配置';

  @override
  String get reviewModel => '审查';

  @override
  String get writerModel => '写作模型';

  @override
  String get decomposeModel => '拆解模型';

  @override
  String get project => '项目';

  @override
  String get selectProject => '选择项目';

  @override
  String get createProject => '新建项目';

  @override
  String get deleteProject => '删除项目';

  @override
  String get deleteProjectConfirm => '确定要删除这个项目吗？';

  @override
  String get deleteChapter => '删除章节';

  @override
  String get deleteChapterConfirm => '确定要删除这个章节吗？';

  @override
  String get writing => '写作';

  @override
  String get context => '设定';

  @override
  String get preview => '预览';

  @override
  String get startWriting => '开始';

  @override
  String get outlineSettings => '大纲与设定';

  @override
  String get clearOutline => '清除大纲';

  @override
  String get startConceiving => '开始构思你的故事';

  @override
  String get outlineHint => '在下方输入你的故事构想，AI 将为你生成详细大纲。';

  @override
  String get outlinePlaceholder => '例如：写一本关于赛博朋克世界的侦探小说，主角是...';

  @override
  String get generateOutline => '生成大纲';

  @override
  String get editOutlinePlaceholder => '在此处编辑大纲...';

  @override
  String get rerunOutline => '重跑大纲';

  @override
  String get rerunOutlineFromLastPromptHint => '基于上次需求词重新生成大纲';

  @override
  String get noRerunnableOutlinePrompt => '暂无可重跑的大纲需求词';

  @override
  String get generateChapters => '生成章节列表';

  @override
  String get regenerateChapters => '重新生成章节';

  @override
  String get regenerateChapterOutlineTitle => '重新生成细纲';

  @override
  String get regenerateChapterOutlineConfirm =>
      '将按最新大纲重新生成章节细纲。\n若中途出现异常，系统会自动回滚到当前章节内容。';

  @override
  String get continueGenerate => '继续生成';

  @override
  String get clearChaptersWarning =>
      '这将清除现有的所有章节和写作进度。\n建议在操作前备份重要内容。\n\n确定要继续吗？';

  @override
  String get clearAndRegenerate => '清除并重新生成';

  @override
  String get chaptersAndTasks => '章节与任务';

  @override
  String get addChapter => '添加自定义章节';

  @override
  String get noTasks => '暂无任务';

  @override
  String get taskDetails => '任务详情';

  @override
  String get selectTaskToView => '选择一个任务查看详情';

  @override
  String get taskRequirement => '任务要求';

  @override
  String get generatedContent => '生成内容';

  @override
  String get waitingForGeneration => '等待生成...';

  @override
  String get worldSettings => '世界设定';

  @override
  String get autoIncludeHint => '勾选的分类会在写作时自动携带';

  @override
  String get clearWorldSettingsTooltip => '清空所有设定';

  @override
  String get clearWorldSettingsTitle => '清空世界设定';

  @override
  String get clearWorldSettingsConfirm =>
      '确定要清空所有世界设定数据吗？\n（人物设定、人物关系、场景地点、伏笔/线索等）';

  @override
  String get worldRules => '世界规则';

  @override
  String get characterSettings => '人物设定';

  @override
  String get relationships => '人物关系';

  @override
  String get locations => '场景地点';

  @override
  String get foreshadowing => '伏笔/线索';

  @override
  String get noDataYet => '暂无数据（写作后自动提取）';

  @override
  String get pleaseSelectChapter => '请先选择一个章节';

  @override
  String get copyFullText => '复制全文';

  @override
  String get unknownChapter => '未知章节';

  @override
  String get noContentYet => '暂无内容';

  @override
  String get allTasksPending => '按顺序执行所有待办任务';

  @override
  String get noPendingTasks => '没有可执行的待办任务';

  @override
  String get restartAllTasksTooltip => '重置所有任务状态，从头开始重新生成';

  @override
  String get restartAllTasksTitle => '重新执行所有任务';

  @override
  String get restartAllTasksConfirm => '确定要重置所有任务吗？\n这将清空已生成的内容，所有章节需要重新生成。';

  @override
  String get restartAllTasksAction => '重新执行';

  @override
  String get executeTask => '执行任务';

  @override
  String get reviewFeedback => '审查反馈';

  @override
  String get reject => '拒绝';

  @override
  String get approve => '批准';

  @override
  String get rewrite => '重写';

  @override
  String get pending => '待处理';

  @override
  String get running => '进行中';

  @override
  String get completed => '已完成';

  @override
  String get paused => '已暂停';

  @override
  String get reviewing => '审查中';

  @override
  String get decomposing => '拆解中';

  @override
  String get needsRevision => '待重试';

  @override
  String batchProgress(int current, int total) {
    return '批次进度：$current/$total';
  }

  @override
  String get projectOnlyKnowledgeBaseHint => '该知识库仅用于当前项目写作，不会应用在对话中。';

  @override
  String get importingEllipsis => '导入中...';

  @override
  String chapterProgressSummary(int completed, int total, int words) {
    return '$completed/$total 章完成 · $words 字';
  }

  @override
  String get noProjectSelected => '未选择项目';

  @override
  String get createYourFirstProject => '开始你的创作吧';

  @override
  String get createProjectDescription => '新建一个项目来开始编写你的故事大纲和章节。';

  @override
  String get styleImitation => '文风模仿';

  @override
  String get styleSampleHint => '粘贴一段例文，AI 将分析其文风特征供写作参考';

  @override
  String get styleSamplePlaceholder => '在此粘贴例文...';

  @override
  String get analyzeStyle => '分析文风';

  @override
  String get analyzingStyle => '分析中...';

  @override
  String get styleAnalysisResult => '文风分析结果';

  @override
  String get clearStyle => '清除文风';

  @override
  String get styleAnalyzed => '已分析';

  @override
  String get styleNotAnalyzed => '未设置';

  @override
  String get clearStyleConfirm => '确定要清除文风设置吗？这将同时清除例文和分析结果。';

  @override
  String get aboutAurora => '关于 Aurora';

  @override
  String get crossPlatformLlmClient => '一个跨平台 LLM 客户端';

  @override
  String get githubProject => 'GitHub 项目';

  @override
  String get takePhoto => '拍照';

  @override
  String get selectFromGallery => '从相册选择';

  @override
  String get selectVideo => '选择视频';

  @override
  String get selectFile => '选择文件';

  @override
  String get stopGenerating => '停止生成';

  @override
  String get regenerate => '重新生成';

  @override
  String get copyCode => '复制代码';

  @override
  String get codeCopied => '代码已复制';

  @override
  String get contentCopied => '内容已复制';

  @override
  String get footnotes => '脚注';

  @override
  String undefinedFootnote(String id) {
    return '未定义脚注：$id';
  }

  @override
  String get thinking => '思考中';

  @override
  String get thinkingProcess => '思考过程';

  @override
  String get expandThinking => '展开思考过程';

  @override
  String get collapseThinking => '收起思考过程';

  @override
  String get searchWeb => '搜索网页';

  @override
  String get searchResults => '搜索结果';

  @override
  String searchResultsWithEngine(int count, String engine) {
    return '$count 个搜索结果 ($engine)';
  }

  @override
  String citationsCount(int count) {
    return '$count 个引用内容';
  }

  @override
  String get agentResponse => '智能助手响应';

  @override
  String get agentOutput => '智能助手输出';

  @override
  String terminalError(int code) {
    return '终端错误 (错误码 $code)';
  }

  @override
  String get terminalOutput => '终端输出';

  @override
  String get noOutput => '[无输出]';

  @override
  String get images => '图片';

  @override
  String get imageGenerated => '图片已生成';

  @override
  String get imageCopied => '图片已复制';

  @override
  String get imageCopiedToClipboard => '图片已复制到剪贴板';

  @override
  String get clipboardError => '剪贴板错误';

  @override
  String get clipboardAccessFailed => '无法访问剪贴板，请完全重启应用。';

  @override
  String get copyImage => '复制图片';

  @override
  String get saveImage => '保存图片';

  @override
  String get saveImageAs => '图片另存为...';

  @override
  String get imageSaved => '图片已保存';

  @override
  String imageSavedToPath(String path) {
    return '图片已保存到 $path';
  }

  @override
  String get imageSaveFailed => '图片保存失败';

  @override
  String get rotateLeft => '向左旋转';

  @override
  String get rotateRight => '向右旋转';

  @override
  String get flipHorizontal => '水平翻转';

  @override
  String get flipVertical => '垂直翻转';

  @override
  String get zoomIn => '放大';

  @override
  String get zoomOut => '缩小';

  @override
  String get today => '今天';

  @override
  String get yesterday => '昨天';

  @override
  String get last7Days => '最近 7 天';

  @override
  String get last30Days => '最近 30 天';

  @override
  String get earlier => '更早';

  @override
  String get deleteChat => '删除对话';

  @override
  String get deleteChatConfirm => '确定要删除此对话吗？';

  @override
  String get pinChat => '置顶对话';

  @override
  String get unpinChat => '取消置顶';

  @override
  String get noMessages => '暂无消息';

  @override
  String get typeMessage => '输入消息...';

  @override
  String get editMessagePlaceholder => '编辑消息...';

  @override
  String get editBaseUrl => '编辑 API Base URL';

  @override
  String get sourceLanguage => '源语言';

  @override
  String get targetLanguage => '目标语言';

  @override
  String get autoDetect => '自动检测';

  @override
  String get english => '英语';

  @override
  String get japanese => '日语';

  @override
  String get korean => '韩语';

  @override
  String get simplifiedChinese => '简体中文';

  @override
  String get traditionalChinese => '繁体中文';

  @override
  String get russian => '俄语';

  @override
  String get french => '法语';

  @override
  String get german => '德语';

  @override
  String get streamOutput => '流式输出';

  @override
  String get enableSearch => '启用搜索';

  @override
  String get searchSettings => '搜索设置';

  @override
  String get searchEngine => '搜索引擎';

  @override
  String get searchRegion => '搜索地区';

  @override
  String get searchSafeSearch => '安全搜索';

  @override
  String get searchSafeSearchOff => '关闭过滤';

  @override
  String get searchSafeSearchModerate => '适度过滤';

  @override
  String get searchSafeSearchStrict => '严格过滤';

  @override
  String get searchMaxResults => '最大结果数';

  @override
  String get searchTimeoutSeconds => '超时（秒）';

  @override
  String get knowledgeBase => '知识库';

  @override
  String get knowledgeBases => '知识库列表';

  @override
  String get general => '通用';

  @override
  String get enableKnowledgeRetrieval => '启用知识库检索';

  @override
  String get knowledgeTopKChunks => 'Top K 片段数';

  @override
  String get useEmbeddingRerank => '启用 Embedding 重排';

  @override
  String get knowledgeLlmEnhancementMode => 'LLM 增强模式（可选）';

  @override
  String get knowledgeModeOff => '关闭';

  @override
  String get knowledgeModeRewrite => '查询改写';

  @override
  String get embeddingProvider => 'Embedding 提供商';

  @override
  String get embeddingModel => 'Embedding 模型';

  @override
  String get noEmbeddingModelsInProvider => '该提供商下没有可用的 embedding 模型';

  @override
  String get embeddingModelAutoDetectHint => '仅展示名称中包含 \"embedding\" 的模型。';

  @override
  String get createBase => '新建知识库';

  @override
  String get importFiles => '导入文件';

  @override
  String get deleteBase => '删除知识库';

  @override
  String get noKnowledgeBaseYetCreateOne => '暂无知识库，请先新建。';

  @override
  String get knowledgeActive => '启用';

  @override
  String knowledgeDocsAndChunks(int docs, int chunks) {
    return '文档: $docs  片段: $chunks';
  }

  @override
  String get createKnowledgeBase => '新建知识库';

  @override
  String get knowledgeBaseName => '知识库名称';

  @override
  String get descriptionOptional => '描述（可选）';

  @override
  String get deleteKnowledgeBase => '删除知识库';

  @override
  String get deleteKnowledgeBaseConfirm => '确定删除该知识库及其所有索引片段吗？此操作不可撤销。';

  @override
  String get knowledgeFiles => '知识库文件';

  @override
  String get importFinished => '导入完成';

  @override
  String knowledgeImportSummary(int success, int failed) {
    return '成功: $success\n失败: $failed';
  }

  @override
  String knowledgeEnabledWithActiveCount(int count) {
    return '已启用 • $count 个激活';
  }

  @override
  String get knowledgeGlobalFallbackHint => '全局知识库仅在未选择助理时生效。';

  @override
  String get knowledgeGlobalSelectionLabel => '全局模式使用';

  @override
  String get knowledgeGlobalSelectionHint => '仅在未选择助理时生效。';

  @override
  String get knowledgeBaseEnabledLabel => '知识库可用';

  @override
  String get knowledgeBaseEnabledHint => '关闭后该知识库将不参与任何检索。';

  @override
  String get clearContext => '清空上下文';

  @override
  String get clearContextConfirm => '确定要清空当前对话的历史记录吗？此操作不可撤销。';

  @override
  String get streamEnabled => '已开启流式传输';

  @override
  String get streamDisabled => '已关闭流式传输';

  @override
  String get searchEnabled => '已开启联网搜索';

  @override
  String get searchDisabled => '已关闭联网搜索';

  @override
  String get desktopInputHint => '输入消息（Enter 换行，Ctrl+Enter 发送，@ 模型，/ 预设）';

  @override
  String get mobileInputHint => '随便输入点什么吧';

  @override
  String get greetingMessage => '有什么可以帮您？';

  @override
  String get topics => '话题分组';

  @override
  String get createTopic => '新建分组';

  @override
  String get editTopic => '编辑分组';

  @override
  String get deleteTopic => '删除分组';

  @override
  String get deleteTopicConfirm => '确定要删除此分组吗？该分组下的会话将移至默认分组。';

  @override
  String get topicNamePlaceholder => '分组名称';

  @override
  String get errorLoadingTopics => '加载话题失败';

  @override
  String get noGroups => '暂无分组';

  @override
  String get allChats => '所有';

  @override
  String get requestConfig => '请求配置';

  @override
  String get thinkingConfig => '思考配置';

  @override
  String get enableThinking => '启用思考';

  @override
  String get thinkingBudget => '思考预算';

  @override
  String get thinkingBudgetHint => '输入数字 (如 1024) 或级别 (如 low, high)';

  @override
  String get transmissionMode => '思考传输模式';

  @override
  String get modeAuto => '自动（按模型族）';

  @override
  String get modeExtraBody => 'Extra Body (Google)';

  @override
  String get modeReasoningEffort => 'Reasoning Effort (OpenAI)';

  @override
  String get imageTransmissionMode => '图片参数传输模式';

  @override
  String get imageModeAuto => '自动（按路由）';

  @override
  String get imageModeOpenaiImageConfig => 'image_config（OpenAI）';

  @override
  String get imageModeGoogleExtraBody => 'extra_body.google（Gemini）';

  @override
  String get imageIncludeThoughts => '包含 Thoughts';

  @override
  String get imageIncludeThoughtsHint =>
      '控制 Gemini 3 图片模型是否返回 thought summary 和相关 thought signature 元数据。';

  @override
  String get transportMode => '传输模式';

  @override
  String get transportModeSubtitle => '按模型选择请求协议';

  @override
  String get transportModeType => '模式';

  @override
  String get transportModeAuto => '自动（按模型与服务商）';

  @override
  String get transportModeOpenaiCompat => 'OpenAI 兼容';

  @override
  String get transportModeGeminiNative => 'Gemini 原生';

  @override
  String get geminiNativeTools => 'Gemini 原生工具';

  @override
  String get geminiNativeToolsSubtitle => '官方内置工具';

  @override
  String get geminiNativeGoogleSearch => 'Google 搜索';

  @override
  String get geminiNativeUrlContext => 'URL 上下文';

  @override
  String get geminiNativeCodeExecution => '代码执行';

  @override
  String get geminiNativeSearchDisablesLegacySearch =>
      '启用 Google 搜索后，该模型会禁用 Aurora 旧版联网搜索流程。';

  @override
  String get providers => '服务商';

  @override
  String get promptPresets => 'Prompt 预设';

  @override
  String get defaultPreset => '默认';

  @override
  String get newPreset => '新建自定义预设';

  @override
  String get editPreset => '编辑预设';

  @override
  String get managePresets => '预设管理';

  @override
  String get presetName => '预设名称';

  @override
  String get presetDescription => '描述 (可选)';

  @override
  String get systemPrompt => '系统提示词';

  @override
  String get savePreset => '保存预设';

  @override
  String get selectPresetHint => '选择左侧预设进行编辑，或新建预设。';

  @override
  String get presetNamePlaceholder => '例如：Python 专家';

  @override
  String get presetDescriptionPlaceholder => '可选描述...';

  @override
  String get systemPromptPlaceholder => '在此输入系统提示词...';

  @override
  String get noPresets => '暂无预设';

  @override
  String get deletePreset => '删除预设';

  @override
  String deletePresetConfirmation(String name) {
    return '确定要删除预设 \"$name\" 吗？';
  }

  @override
  String get fillRequiredFields => '请填写所有必填字段';

  @override
  String get callTrend => '调用趋势 (最近30天)';

  @override
  String get errorDistribution => '错误分布';

  @override
  String get errorTimeout => '超时';

  @override
  String get errorNetwork => '网络错误';

  @override
  String get errorBadRequest => '请求错误 (400)';

  @override
  String get errorUnauthorized => '鉴权失败 (401)';

  @override
  String get errorServerError => '服务器错误 (5XX)';

  @override
  String get errorRateLimit => '限流 (429)';

  @override
  String get errorUnknown => '其他错误';

  @override
  String get bgDefault => '默认';

  @override
  String get bgPureBlack => '纯黑';

  @override
  String get bgWarm => '暖色';

  @override
  String get bgCool => '冷色';

  @override
  String get bgRose => '玫瑰';

  @override
  String get bgLavender => '薰衣草';

  @override
  String get bgMint => '薄荷';

  @override
  String get bgSky => '天空';

  @override
  String get bgGray => '高级灰';

  @override
  String get bgSunset => '日落';

  @override
  String get bgOcean => '海洋';

  @override
  String get bgForest => '森林';

  @override
  String get bgDream => '梦境';

  @override
  String get bgAurora => '极光';

  @override
  String get bgVolcano => '火山';

  @override
  String get bgMidnight => '午夜';

  @override
  String get bgDawn => '晨曦';

  @override
  String get bgNeon => '霓虹';

  @override
  String get bgBlossom => '樱花';

  @override
  String get themeMode => '主题模式';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get accentColor => '强调色';

  @override
  String get themeCustom => '自定义';

  @override
  String get customThemeDescription => '允许设置自定义背景图片、亮度和模糊度';

  @override
  String get backgroundStyle => '背景风格';

  @override
  String get renameSession => '重命名';

  @override
  String get renameSessionHint => '输入新名称';

  @override
  String get providerColor => '颜色 (Hex)';

  @override
  String get apiKeyPlaceholder => 'sk-xxxxxxxx';

  @override
  String get baseUrlPlaceholder => 'https://api.openai.com/v1';

  @override
  String get apiBaseUrl => 'API Base URL';

  @override
  String get providerProtocol => 'Provider 协议';

  @override
  String get providerProtocolOpenaiCompatible => 'OpenAI 兼容';

  @override
  String get providerProtocolGemini => 'Gemini';

  @override
  String get providerProtocolGeminiOpenai => 'Gemini OpenAI';

  @override
  String get providerProtocolGeminiNative => 'Gemini 原生';

  @override
  String get providerProtocolAnthropic => 'Anthropic';

  @override
  String get apiKeys => 'API Keys';

  @override
  String apiKeysCount(int count) {
    return '$count 个 Key';
  }

  @override
  String get addApiKey => '添加 Key';

  @override
  String get autoRotateKeys => '自动轮询';

  @override
  String get editApiKey => '编辑 API Key';

  @override
  String get fontSize => '字体大小';

  @override
  String get fontSizeHint => '调整全局文字显示大小';

  @override
  String get backgroundImage => '背景图片';

  @override
  String get backgroundBlur => '背景模糊';

  @override
  String get backgroundBrightness => '背景亮度';

  @override
  String get selectBackgroundImage => '选择背景图片';

  @override
  String get clearBackgroundImage => '清除背景图片';

  @override
  String get cropImage => '裁剪图片';

  @override
  String get generationConfig => '生成配置';

  @override
  String get customParams => '自定义参数';

  @override
  String get temperature => '温度';

  @override
  String get temperatureHint => '0.0 - 2.0，越低越聚焦';

  @override
  String get maxTokens => '最大Token数';

  @override
  String get maxTokensHint => '最大输出 Token 数（如 4096）';

  @override
  String get contextLength => '上下文长度';

  @override
  String get contextLengthHint => '上下文中包含的消息数量';

  @override
  String get studioDescription => '在这里配置和编排你的智能助手';

  @override
  String get cloudSync => '数据云同步';

  @override
  String get webdavConfig => 'WebDAV 配置';

  @override
  String get webdavUrl => 'WebDAV 地址 (URL)';

  @override
  String get webdavUrlHint => 'https://dav.jianguoyun.com/dav/';

  @override
  String get username => '用户名';

  @override
  String get usernameHint => 'email@example.com';

  @override
  String get passwordOrToken => '密码 / 应用授权码';

  @override
  String get testConnection => '连接';

  @override
  String get backupNow => '备份';

  @override
  String get cloudBackupList => '云端备份列表';

  @override
  String get noBackupsOrNotConnected => '暂无备份或未连接';

  @override
  String get restore => '恢复';

  @override
  String get confirmRestore => '确认恢复?';

  @override
  String get restoreWarning => '恢复操作将尝试合并云端数据到本地。如果存在冲突可能会更新本地数据。建议先备份当前数据。';

  @override
  String get confirmRestoreButton => '确定恢复';

  @override
  String get deleteBackup => '删除备份';

  @override
  String deleteBackupConfirm(Object name) {
    return '确定删除云端备份“$name”吗？此操作无法撤销。';
  }

  @override
  String get connectionSuccess => '连接成功';

  @override
  String get connectionFailed => '连接失败: 请检查配置';

  @override
  String get connectionError => '连接异常';

  @override
  String get backupSuccess => '备份上传成功';

  @override
  String get backupFailed => '备份失败';

  @override
  String get restoreSuccess => '数据恢复成功';

  @override
  String get restoreFailed => '恢复失败';

  @override
  String get deleteBackupSuccess => '云端备份删除成功';

  @override
  String get deleteBackupFailed => '云端备份删除失败';

  @override
  String get fetchBackupListFailed => '获取备份列表失败';

  @override
  String get exportSuccess => '导出成功';

  @override
  String get exportFailed => '导出失败';

  @override
  String get importSuccess => '导入成功';

  @override
  String get importFailed => '导入失败';

  @override
  String get clearDataConfirmTitle => '确认清空所有数据?';

  @override
  String get clearDataConfirmContent => '此操作将永久删除所有会话、消息和话题数据，且无法撤销。建议先导出备份。';

  @override
  String get clearDataSuccess => '数据已清空';

  @override
  String get clearDataFailed => '清空数据失败';

  @override
  String get novelWritingDescription => '配置写作、审查、大纲模型';

  @override
  String get schedulePlanning => '日程规划';

  @override
  String get schedulePlanningDescription => '规划和管理你的创作日程';

  @override
  String get imageManagement => '图片管理';

  @override
  String get imageManagementDescription => '整理和管理项目图片素材';

  @override
  String get comingSoon => '即将推出';

  @override
  String get generating => '生成中...';

  @override
  String get branch => '分支';

  @override
  String get trayShow => '显示程序';

  @override
  String get trayExit => '退出程序';

  @override
  String get confirmClose => '确认关闭';

  @override
  String get minimizeToTray => '是否最小化到系统托盘？';

  @override
  String get minimize => '最小化';

  @override
  String get exit => '退出';

  @override
  String get rememberChoice => '记住我的选择';

  @override
  String get closeBehavior => '关闭行为';

  @override
  String get askEveryTime => '每次询问';

  @override
  String get minimizeToTrayOption => '最小化到托盘';

  @override
  String get exitApplicationOption => '直接退出程序';

  @override
  String get novelPreset => '预设';

  @override
  String get selectPreset => '选择预设';

  @override
  String get noCustomPresets => '暂无自定义预设';

  @override
  String get systemDefault => '系统默认';

  @override
  String get systemDefaultRestored => '已恢复系统默认预设';

  @override
  String get restoreSystemDefaultPromptHint => '将提示词恢复为系统默认预设';

  @override
  String presetLoaded(String name) {
    return '已加载预设: $name';
  }

  @override
  String get newNovelPreset => '新建预设';

  @override
  String get savePresetHint => '将保存当前所有角色的提示词配置。';

  @override
  String presetSaved(String name) {
    return '预设 \"$name\" 已保存';
  }

  @override
  String get outline => '大纲';

  @override
  String get outlineModel => '大纲模型';

  @override
  String get savePresetOverrideHint => '保存当前配置覆盖选中的预设';

  @override
  String get selectiveBackup => '可选备份';

  @override
  String get backupChatHistory => '聊天记录';

  @override
  String get backupProviderConfigs => '模型供应商配置';

  @override
  String get backupStudioContent => 'Studio 内容';

  @override
  String get backupAppSettings => '应用设置';

  @override
  String get backupAssistants => '助手与记忆';

  @override
  String get backupKnowledgeBases => '知识库';

  @override
  String get backupUsageStats => '使用统计';

  @override
  String get noOptionsSelected => '请至少选择一项进行备份';

  @override
  String get pressAgainToExit => '再按一次退出应用';

  @override
  String get pleaseConfigureModel => '请先在设置中配置模型';

  @override
  String get version => '版本';

  @override
  String get assistantSystem => '助理';

  @override
  String get imagePayload => '图片参数';

  @override
  String get aspectRatio => '宽高比';

  @override
  String get imageSize => '图片分辨率';

  @override
  String get auto => '自动';

  @override
  String get assistantBasicConfig => '基本配置';

  @override
  String get assistantName => '名称';

  @override
  String get assistantDescription => '描述';

  @override
  String get assistantCoreSettings => '核心设定';

  @override
  String get assistantCapabilities => '能力配置';

  @override
  String get assistantSkillManagement => '技能管理';

  @override
  String assistantSkillEnabledCount(int count) {
    return '已启用 $count 个技能';
  }

  @override
  String get assistantLongTermMemory => '长期记忆';

  @override
  String get assistantMemoryConsolidationModel => '记忆整理模型';

  @override
  String get assistantMemoryFollowCurrentChatModel => '跟随当前对话模型';

  @override
  String get assistantMemoryGlobalDefaults => '记忆配置';

  @override
  String get assistantMemoryMinNewUserTurns => '触发整理前最少新增用户轮次';

  @override
  String get assistantMemoryIdleSecondsBeforeConsolidation => '触发整理前空闲秒数';

  @override
  String get assistantMemoryMaxBufferedMessages => '触发整理前最大缓冲消息数';

  @override
  String get assistantMemoryMaxRunsPerDay => '每日最多整理次数';

  @override
  String get assistantMemoryContextWindowSize => '上下文窗口大小（K 条消息）';

  @override
  String get assistantAdvancedSettings => '高级设置';

  @override
  String get assistantSelectOrCreateHint => '选择或创建一个助理开始配置';

  @override
  String get assistantKnowledgeBindingHint => '选择此助理时，仅使用这里勾选的知识库。';

  @override
  String get assistantAvailableSkillsTitle => '可用技能';

  @override
  String get assistantNoSkillsAvailable => '暂无可用技能';

  @override
  String get assistantDeleteTitle => '确认删除助理';

  @override
  String assistantDeleteConfirm(String name) {
    return '确认要删除助理 \"$name\" 吗？此操作无法撤销。';
  }

  @override
  String get defaultAssistant => '默认';

  @override
  String get noSpecificAssistant => '不使用特定助理';

  @override
  String get noAssistantDescription => '没有描述';

  @override
  String get newAssistant => '新助理';

  @override
  String get lightMode => '浅色模式';

  @override
  String get darkMode => '深色模式';

  @override
  String get followSystem => '跟随系统';

  @override
  String switchedToTheme(String label) {
    return '已切换到$label';
  }

  @override
  String get appTagline => '一款优雅的跨平台 AI 对话助手';

  @override
  String get back => '返回';

  @override
  String get rotate => '旋转';

  @override
  String translationPromptIntro(String sourceLanguage, String targetLanguage) {
    return '你是一位精通多国语言的专业翻译专家。请将以下$sourceLanguage文本翻译成$targetLanguage。';
  }

  @override
  String translationPromptIntroAuto(String targetLanguage) {
    return '你是一位精通多国语言的专业翻译专家。请将以下文本翻译成$targetLanguage。';
  }

  @override
  String get translationPromptRequirements => '要求：';

  @override
  String get translationPromptRequirement1 => '1. 翻译准确、地道，符合目标语言的表达习惯。';

  @override
  String get translationPromptRequirement2 => '2. 严格保留原文的换行格式和段落结构，不要合并段落。';

  @override
  String get translationPromptRequirement3 => '3. 只输出翻译后的内容，不要包含任何解释、前言或后缀。';

  @override
  String get translationPromptSourceText => '原文内容：';

  @override
  String get cleanerStatusAnalyzing => '分析中';

  @override
  String get cleanerStatusReady => '待命';

  @override
  String get cleanerTitle => '智能清理';

  @override
  String get cleanerHeaderSubtitle => '规则扫描 + AI 建议 + 策略护栏（全程可中止与继续）';

  @override
  String get cleanerRuleAiPolicyTitle => '规则扫描 + AI 建议 + 策略护栏';

  @override
  String get cleanerRuleAiPolicySubtitle => '先做目录画像，再由 AI 选择需要深度扫描的目录；可额外添加目录。';

  @override
  String get cleanerScanSetupTitle => '扫描配置';

  @override
  String get cleanerExecutionModelDefaultChat => '默认（跟随聊天模型）';

  @override
  String get cleanerDefaultUseChatModel => '默认会使用聊天当前模型。';

  @override
  String get cleanerAddExtraFolder => '添加额外目录';

  @override
  String get cleanerClearFolders => '清空目录';

  @override
  String get cleanerDetectDuplicates => '启用重复文件检测';

  @override
  String get cleanerIncludeReviewOnDelete => '按建议删除时包含“需复核”';

  @override
  String get cleanerActionsTitle => '执行操作';

  @override
  String get cleanerActionsSubtitle => '分析支持中止与继续；删除需手动触发。';

  @override
  String get cleanerStartAnalyze => '开始分析';

  @override
  String get cleanerStopping => '中止中…';

  @override
  String get cleanerStop => '中止';

  @override
  String get cleanerContinue => '继续';

  @override
  String cleanerDeleteSelectedCount(int count) {
    return '删除已选($count)';
  }

  @override
  String get cleanerDeleteRecommended => '按建议删除';

  @override
  String cleanerProgressLine(
      int processed, int total, int batchesProcessed, String batchesTotal) {
    return '进度 $processed/$total · 批次 $batchesProcessed/$batchesTotal';
  }

  @override
  String get cleanerDeleteResultTitle => '删除结果';

  @override
  String cleanerDeleteResultSummary(String freed, int success, int total) {
    return '释放 $freed · 成功 $success/$total';
  }

  @override
  String get cleanerNoAnalysisYetStartScan => '尚未分析，先开始扫描。';

  @override
  String get cleanerAnalysisOverviewTitle => '分析总览';

  @override
  String get cleanerAnalysisOverviewSubtitle => '按结果、体积、风险三组汇总。';

  @override
  String get cleanerCandidates => '候选';

  @override
  String get cleanerDelete => '建议删除';

  @override
  String get cleanerReview => '需复核';

  @override
  String get cleanerKeep => '保留';

  @override
  String get cleanerEstimatedReclaim => '预计释放';

  @override
  String get cleanerRiskLow => '低风险';

  @override
  String get cleanerRiskMedium => '中风险';

  @override
  String get cleanerRiskHigh => '高风险';

  @override
  String get cleanerSizeFilter => '大小筛选';

  @override
  String get cleanerRiskFilter => '风险筛选';

  @override
  String get cleanerAllRisk => '全部风险';

  @override
  String cleanerShowingCount(int shown, int total) {
    return '当前显示 $shown/$total';
  }

  @override
  String get cleanerSelectDeletable => '选中可删项';

  @override
  String get cleanerClearSelection => '清空选择';

  @override
  String get cleanerScanningAndAnalyzing => '正在扫描与分析';

  @override
  String get cleanerScanningHint => '稍候，候选项会实时出现。';

  @override
  String get cleanerReadyTitle => '准备就绪';

  @override
  String get cleanerReadyHint => '点击“开始分析”启动扫描';

  @override
  String get cleanerNoResultsTitle => '筛选后无结果';

  @override
  String get cleanerNoResultsHint => '调整大小或风险筛选条件。';

  @override
  String get cleanerConfidence => '置信度';

  @override
  String cleanerRuleTag(String group) {
    return '规则:$group';
  }

  @override
  String get cleanerPolicyGuard => '策略护栏';

  @override
  String get cleanerAutoModeHint => '当前自动模式：先做目录画像，再由 AI 筛选目录进行深度扫描。';

  @override
  String get cleanerAllSize => '全部大小';

  @override
  String get cleanerClassificationFilter => '分类筛选';

  @override
  String get cleanerNoCandidatesYet => '暂无候选项';

  @override
  String get cleanerNoItemsUnderFilters => '当前筛选下无结果';

  @override
  String get cleanerAndroidStorageRestriction =>
      'Android 受系统存储策略限制，部分目录（如 Android/data）可能无法选择或访问。';

  @override
  String get cleanerIncludeReviewRequiredItems => '包含“需复核”项';

  @override
  String cleanerFreedBytesOnly(String freed) {
    return '已释放 $freed';
  }

  @override
  String cleanerErrorAnalyzeFailed(String message) {
    return '清理分析失败: $message';
  }

  @override
  String cleanerErrorContinueFailed(String message) {
    return '清理继续分析失败: $message';
  }

  @override
  String cleanerErrorDeleteFailed(String message) {
    return '清理删除失败: $message';
  }

  @override
  String get cleanerPolicyDefaultAiUnavailable => 'AI 建议不可用。';

  @override
  String get cleanerHeuristicNoExtension => '无扩展名';

  @override
  String get cleanerHeuristicProtected => '命中保护规则，默认保留。';

  @override
  String cleanerHeuristicExecutableReview(String extLabel) {
    return '检测到可执行/脚本文件（$extLabel），不自动建议删除。';
  }

  @override
  String cleanerHeuristicValuableKeep(String extLabel) {
    return '文件类型看起来是内容型数据（$extLabel），默认保留。';
  }

  @override
  String cleanerHeuristicDisposableDelete(String extLabel) {
    return '文件名/后缀显示为临时或日志产物（$extLabel），通常可清理。';
  }

  @override
  String cleanerHeuristicCachePathDelete(String extLabel) {
    return '该文件位于缓存/临时路径（$extLabel），通常可清理。';
  }

  @override
  String cleanerHeuristicDuplicateReview(String extLabel) {
    return '疑似重复文件（$extLabel），建议先确认保留哪一份。';
  }

  @override
  String cleanerHeuristicLargeFileReview(String extLabel) {
    return '大文件（$extLabel），价值未知，建议先人工复核。';
  }

  @override
  String cleanerHeuristicStaleFileReview(String extLabel) {
    return '长期未修改（$extLabel），可能可清理，建议确认后执行。';
  }

  @override
  String cleanerHeuristicInsufficientSignal(String extLabel) {
    return '信号不足（$extLabel），默认保留。';
  }

  @override
  String get cleanerLlmSuggestionFallback => 'LLM 建议';

  @override
  String get novelUnlimitedMode => '破限';

  @override
  String get novelUnlimitedModeHint => '启用不受限制的创作模式，注入角色扮演指令';

  @override
  String get templates => '模板';

  @override
  String get newTemplate => '新建模板';

  @override
  String get templateNameHint => '模板名称';

  @override
  String get renameTemplate => '重命名模板';

  @override
  String deleteTemplateConfirm(String name) {
    return '删除模板“$name”？';
  }

  @override
  String deleteNodeConfirm(String name) {
    return '删除节点“$name”？';
  }

  @override
  String get noTemplate => '暂无模板';

  @override
  String get createTemplateHint => '先创建一个模板开始搭建工作流。';

  @override
  String get startInput => 'Start 输入';

  @override
  String get startInputHint => '作为 Start 节点输出传入工作流';

  @override
  String get run => '运行';

  @override
  String get stop => '停止';

  @override
  String get addNode => '添加节点';

  @override
  String get addLlmNode => '添加 LLM 节点';

  @override
  String get addSkillNode => '添加 Skill 节点';

  @override
  String get addMcpNode => '添加 MCP 节点';

  @override
  String get addUserInputNode => '添加 User Input 节点';

  @override
  String get saved => '已保存';

  @override
  String get inspector => '检查器';

  @override
  String get selectNodeToEdit => '选择一个节点以编辑其配置。';

  @override
  String get typeLabel => '类型';

  @override
  String get titleLabel => '标题';

  @override
  String get bodyTemplate => '内容模板';

  @override
  String get bodyTemplateHint => '使用占位符（双大括号）引用输入。';

  @override
  String get toolName => '工具名';

  @override
  String get toolNameHint => '请输入 MCP 工具名';

  @override
  String get selectMcpToolHint => '选择工具';

  @override
  String get mcpToolInputSchema => '工具输入 Schema';

  @override
  String get warnings => '警告';

  @override
  String get warning => '警告';

  @override
  String get rawOutput => '原始输出';

  @override
  String get outputJsonPretty => '输出（JSON）';

  @override
  String get validation => '校验';

  @override
  String get inputValidation => '输入校验';

  @override
  String get outputValidation => '输出校验';

  @override
  String get validationOff => '关闭';

  @override
  String get validationWarn => '告警';

  @override
  String get validationStrict => '严格';

  @override
  String get structuredOutput => '结构化输出';

  @override
  String get structuredOutputHint => '需要主输出端口为 JSON 且 Schema 顶层为 object。';

  @override
  String get autoRepairAttempts => '自动修复次数';

  @override
  String get structuredOutputMissingPrimaryPort => '缺少主输出端口。';

  @override
  String structuredOutputRequiresJsonPort(String port) {
    return '主输出端口“$port”必须为 JSON。';
  }

  @override
  String structuredOutputRequiresSchema(String port) {
    return '主输出端口“$port”必须配置 JSON Schema。';
  }

  @override
  String structuredOutputRequiresObjectSchema(String port) {
    return '主输出端口“$port”的 Schema 顶层 type 必须为“object”。';
  }

  @override
  String get portConfig => '端口配置';

  @override
  String get name => '名称';

  @override
  String get valueType => '类型';

  @override
  String get schemaJson => 'Schema JSON';

  @override
  String get schemaJsonHint => '在此粘贴 JSON Schema（Draft-7）';

  @override
  String get invalidJson => 'JSON 不合法';

  @override
  String get invalidSchema => 'JSON Schema 不合法';

  @override
  String get schemaMustBeObject => 'Schema 必须是 JSON 对象。';

  @override
  String get debug => '调试';

  @override
  String get status => '状态';

  @override
  String get durationMs => '耗时（ms）';

  @override
  String get output => '输出';

  @override
  String get finalOutput => '最终结果';

  @override
  String get noOutputYet => '暂无输出。';

  @override
  String get skill => '技能';

  @override
  String get selectSkillHint => '选择一个技能';

  @override
  String get mcpServer => 'MCP 服务器';

  @override
  String get selectMcpServerHint => '选择一个 MCP 服务器';

  @override
  String get renamePort => '重命名端口';

  @override
  String get inputs => '输入';

  @override
  String get outputs => '输出';

  @override
  String get connections => '连接';

  @override
  String get inbound => '入边';

  @override
  String get outbound => '出边';

  @override
  String get noConnectionsYet => '暂无连接。';

  @override
  String get providerLabel => '提供商';

  @override
  String get capabilityRoutesTitle => '高级选项';

  @override
  String get capabilityRoutesSubtitle =>
      '为聊天、模型列表、Embedding、图片和音频能力分别配置协议预设与接口覆盖。';

  @override
  String get modelCapabilityRoutesTitle => '模型能力路由';

  @override
  String get modelCapabilityRoutesSubtitle => '仅覆盖当前模型；留空时继承 Provider 路由。';

  @override
  String get capabilityChatLabel => '聊天';

  @override
  String get capabilityModelsLabel => '模型列表';

  @override
  String get capabilityEmbeddingsLabel => '向量嵌入';

  @override
  String get capabilityImagesLabel => '图片生成';

  @override
  String get capabilitySpeechLabel => '语音合成';

  @override
  String get capabilityTranscriptionsLabel => '音频转录';

  @override
  String get capabilityTranslationsLabel => '音频翻译';

  @override
  String get capabilityChatDescription => '聊天补全与流式响应';

  @override
  String get capabilityModelsDescription => '拉取可用模型列表';

  @override
  String get capabilityEmbeddingsDescription => '向量生成与检索';

  @override
  String get capabilityImagesDescription => '图片生成能力';

  @override
  String get capabilitySpeechDescription => '文本转语音';

  @override
  String get capabilityTranscriptionsDescription => '语音转文字';

  @override
  String get capabilityTranslationsDescription => '音频翻译为文本';

  @override
  String get protocolPresetOpenaiResponses => 'OpenAI Responses';

  @override
  String get protocolPresetOpenaiChatCompletions => 'OpenAI Chat Completions';

  @override
  String get protocolPresetAnthropicMessages => 'Anthropic Messages';

  @override
  String get protocolPresetGeminiNativeGenerateContent =>
      'Gemini Native GenerateContent';

  @override
  String get protocolPresetGeminiOpenaiChatCompletions =>
      'Gemini OpenAI Chat Completions';

  @override
  String get protocolPresetOpenaiModels => 'OpenAI Models';

  @override
  String get protocolPresetAnthropicModels => 'Anthropic Models';

  @override
  String get protocolPresetGeminiModels => 'Gemini Models';

  @override
  String get protocolPresetOpenaiEmbeddings => 'OpenAI Embeddings';

  @override
  String get protocolPresetGeminiEmbedContent => 'Gemini EmbedContent';

  @override
  String get protocolPresetOpenaiImages => 'OpenAI Images';

  @override
  String get protocolPresetOpenaiAudioSpeech => 'OpenAI Audio Speech';

  @override
  String get protocolPresetOpenaiAudioTranscriptions =>
      'OpenAI Audio Transcriptions';

  @override
  String get protocolPresetOpenaiAudioTranslations =>
      'OpenAI Audio Translations';

  @override
  String get protocolPresetCustomJson => '自定义 JSON';

  @override
  String get protocolPresetCustomMultipart => '自定义 Multipart';

  @override
  String get authModeBearerHeader => 'Bearer Header';

  @override
  String get authModeXApiKeyHeader => 'X-API-Key Header';

  @override
  String get authModeCustomHeader => '自定义 Header';

  @override
  String get authModeQueryParameter => 'Query 参数';

  @override
  String get authModeNoAuth => '无认证';

  @override
  String get streamModeAutoLabel => '自动';

  @override
  String get streamModeSseLabel => 'SSE';

  @override
  String get streamModeNonStreamingLabel => '非流式';

  @override
  String get inheritProviderRoute => '继承 Provider 路由';

  @override
  String get routeNoFallback => '不使用回退';

  @override
  String get routeBaseUrlOverride => '基础 URL 覆盖';

  @override
  String get routePathOverride => '接口路径覆盖';

  @override
  String get routeAdvancedOptions => '高级选项';

  @override
  String get routeMethodOverride => '请求方法覆盖';

  @override
  String get routeAuthMode => '认证模式';

  @override
  String get routeAuthHeaderName => '认证 Header 名称';

  @override
  String get routeAuthQueryKey => '认证 Query Key';

  @override
  String get routeApiKeyOverride => 'API Key 覆盖';

  @override
  String get routeUseProviderApiKeyWhenEmpty => '留空则使用 Provider API Key';

  @override
  String get routePresetDefault => '跟随预设';

  @override
  String get routeUseDefaultWhenEmpty => '留空使用默认值';

  @override
  String get routeStreamMode => '流式模式';

  @override
  String get routeTimeoutMs => '超时(ms)';

  @override
  String get routeFallbackPreset => '回退预设';

  @override
  String get routeStaticHeadersJson => '静态 Headers(JSON)';

  @override
  String get routeStaticQueryJson => '静态 Query(JSON)';

  @override
  String get routeTestButton => '测试';

  @override
  String get routeSelectModelFirst => '请先选择模型。';

  @override
  String get routeReplyWithOk => '请回复 ok';

  @override
  String get routeChatTestCompleted => '聊天测试已完成。';

  @override
  String routeChatTestSucceeded(String content) {
    return '聊天测试成功: $content';
  }

  @override
  String routeModelListTestSucceeded(int count) {
    return '模型列表测试成功，共 $count 个模型';
  }

  @override
  String routeEmbeddingTestSucceeded(int dimension) {
    return 'Embedding 测试成功，维度 $dimension';
  }

  @override
  String routeImageTestSucceeded(int count) {
    return '图片测试成功，返回 $count 张图片';
  }

  @override
  String routeSpeechTestSucceeded(int bytes, String contentType) {
    return '语音测试成功（$bytes bytes，$contentType）';
  }

  @override
  String routeAudioTestSucceeded(String text) {
    return '音频测试成功: $text';
  }

  @override
  String routeTestFailed(String error) {
    return '测试失败: $error';
  }

  @override
  String get capabilityLabTitle => '能力实验台';

  @override
  String get capabilityLabDescription => '图片、语音、转录和翻译能力的正式调试入口';

  @override
  String get capabilityLabPromptLabel => '提示词';

  @override
  String get capabilityLabInputTextLabel => '朗读内容';

  @override
  String get capabilityLabOutputTextLabel => '输出文本';

  @override
  String get capabilityLabNoAudioFile => '未选择音频文件';

  @override
  String get capabilityLabSelectAudio => '选择音频';

  @override
  String get capabilityLabGenerateImage => '生成图片';

  @override
  String get capabilityLabSynthesizeSpeech => '生成语音';

  @override
  String get capabilityLabTranscribeAudio => '开始转录';

  @override
  String get capabilityLabTranslateAudio => '开始翻译';

  @override
  String capabilityLabImageGenerated(int count) {
    return '图片生成成功，返回 $count 张图片';
  }

  @override
  String capabilityLabSpeechGenerated(int bytes, String contentType) {
    return '语音合成成功（$bytes bytes，$contentType）';
  }

  @override
  String get capabilityLabAudioProcessed => '音频处理成功';

  @override
  String capabilityLabRequestFailed(String error) {
    return '执行失败: $error';
  }

  @override
  String get capabilityLabDefaultImagePrompt => '清晨日出的电影感城市天际线，画面简洁。';

  @override
  String get capabilityLabDefaultSpeechText => '你好，这里是 Aurora 能力实验台。';
}
