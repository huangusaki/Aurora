import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('zh')
  ];

  /// No description provided for @settingsSaveFailed.
  ///
  /// In zh, this message translates to:
  /// **'设置保存失败，请重试。'**
  String get settingsSaveFailed;

  /// No description provided for @invalidParamValue.
  ///
  /// In zh, this message translates to:
  /// **'请输入符合所选类型的值。'**
  String get invalidParamValue;

  /// No description provided for @skillReadFailed.
  ///
  /// In zh, this message translates to:
  /// **'无法读取技能文件。'**
  String get skillReadFailed;

  /// No description provided for @skillSaveFailed.
  ///
  /// In zh, this message translates to:
  /// **'技能保存失败，编辑内容已保留。'**
  String get skillSaveFailed;

  /// No description provided for @novelLoadFailed.
  ///
  /// In zh, this message translates to:
  /// **'无法打开写作项目。'**
  String get novelLoadFailed;

  /// No description provided for @novelSaveFailed.
  ///
  /// In zh, this message translates to:
  /// **'最近的修改未能保存。'**
  String get novelSaveFailed;

  /// No description provided for @appTitle.
  ///
  /// In zh, this message translates to:
  /// **'Aurora'**
  String get appTitle;

  /// No description provided for @newChat.
  ///
  /// In zh, this message translates to:
  /// **'新对话'**
  String get newChat;

  /// No description provided for @searchChatHistory.
  ///
  /// In zh, this message translates to:
  /// **'搜索聊天记录'**
  String get searchChatHistory;

  /// No description provided for @send.
  ///
  /// In zh, this message translates to:
  /// **'发送'**
  String get send;

  /// No description provided for @sendAndRegenerate.
  ///
  /// In zh, this message translates to:
  /// **'发送并重新生成'**
  String get sendAndRegenerate;

  /// No description provided for @retry.
  ///
  /// In zh, this message translates to:
  /// **'重试'**
  String get retry;

  /// No description provided for @copy.
  ///
  /// In zh, this message translates to:
  /// **'复制'**
  String get copy;

  /// No description provided for @copied.
  ///
  /// In zh, this message translates to:
  /// **'已复制'**
  String get copied;

  /// No description provided for @delete.
  ///
  /// In zh, this message translates to:
  /// **'删除'**
  String get delete;

  /// No description provided for @cancel.
  ///
  /// In zh, this message translates to:
  /// **'取消'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In zh, this message translates to:
  /// **'确认'**
  String get confirm;

  /// No description provided for @save.
  ///
  /// In zh, this message translates to:
  /// **'保存'**
  String get save;

  /// No description provided for @done.
  ///
  /// In zh, this message translates to:
  /// **'完成'**
  String get done;

  /// No description provided for @close.
  ///
  /// In zh, this message translates to:
  /// **'关闭'**
  String get close;

  /// No description provided for @yes.
  ///
  /// In zh, this message translates to:
  /// **'是'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In zh, this message translates to:
  /// **'否'**
  String get no;

  /// No description provided for @none.
  ///
  /// In zh, this message translates to:
  /// **'无'**
  String get none;

  /// No description provided for @optional.
  ///
  /// In zh, this message translates to:
  /// **'可选'**
  String get optional;

  /// No description provided for @deleteSuccess.
  ///
  /// In zh, this message translates to:
  /// **'删除成功'**
  String get deleteSuccess;

  /// No description provided for @history.
  ///
  /// In zh, this message translates to:
  /// **'历史'**
  String get history;

  /// No description provided for @debugTools.
  ///
  /// In zh, this message translates to:
  /// **'调试'**
  String get debugTools;

  /// No description provided for @modelNotSelected.
  ///
  /// In zh, this message translates to:
  /// **'未选择模型'**
  String get modelNotSelected;

  /// No description provided for @closeComparison.
  ///
  /// In zh, this message translates to:
  /// **'关闭对照'**
  String get closeComparison;

  /// No description provided for @bilingualComparison.
  ///
  /// In zh, this message translates to:
  /// **'双语对照'**
  String get bilingualComparison;

  /// No description provided for @clear.
  ///
  /// In zh, this message translates to:
  /// **'清空'**
  String get clear;

  /// No description provided for @reset.
  ///
  /// In zh, this message translates to:
  /// **'重置'**
  String get reset;

  /// No description provided for @translating.
  ///
  /// In zh, this message translates to:
  /// **'翻译中...'**
  String get translating;

  /// No description provided for @translationResultPlaceholder.
  ///
  /// In zh, this message translates to:
  /// **'翻译结果将显示在这里'**
  String get translationResultPlaceholder;

  /// No description provided for @selectModel.
  ///
  /// In zh, this message translates to:
  /// **'选择模型'**
  String get selectModel;

  /// No description provided for @switchModel.
  ///
  /// In zh, this message translates to:
  /// **'切换模型'**
  String get switchModel;

  /// No description provided for @deepThinking.
  ///
  /// In zh, this message translates to:
  /// **'思考中...'**
  String get deepThinking;

  /// No description provided for @deepThoughtFinished.
  ///
  /// In zh, this message translates to:
  /// **'已思考 (用时 {duration} 秒)'**
  String deepThoughtFinished(String duration);

  /// No description provided for @thoughtChain.
  ///
  /// In zh, this message translates to:
  /// **'思维链'**
  String get thoughtChain;

  /// No description provided for @camera.
  ///
  /// In zh, this message translates to:
  /// **'相机'**
  String get camera;

  /// No description provided for @photos.
  ///
  /// In zh, this message translates to:
  /// **'相册'**
  String get photos;

  /// No description provided for @userSettings.
  ///
  /// In zh, this message translates to:
  /// **'用户设置'**
  String get userSettings;

  /// No description provided for @chatExperience.
  ///
  /// In zh, this message translates to:
  /// **'对话体验'**
  String get chatExperience;

  /// No description provided for @restoreLastChatOnLaunch.
  ///
  /// In zh, this message translates to:
  /// **'启动时恢复上次对话'**
  String get restoreLastChatOnLaunch;

  /// No description provided for @restoreLastChatOnLaunchHint.
  ///
  /// In zh, this message translates to:
  /// **'开启后，应用启动时会回到上次退出前使用的对话。'**
  String get restoreLastChatOnLaunchHint;

  /// No description provided for @keepChatScrollPositionOnResponse.
  ///
  /// In zh, this message translates to:
  /// **'回复时保持当前窗口位置'**
  String get keepChatScrollPositionOnResponse;

  /// No description provided for @keepChatScrollPositionOnResponseHint.
  ///
  /// In zh, this message translates to:
  /// **'开启后，模型在生成回复（流式输出等）时会保持你当前的滚动位置不变。'**
  String get keepChatScrollPositionOnResponseHint;

  /// No description provided for @llmRequestTimeoutSeconds.
  ///
  /// In zh, this message translates to:
  /// **'LLM 请求超时（秒）'**
  String get llmRequestTimeoutSeconds;

  /// No description provided for @llmRequestTimeoutSecondsHint.
  ///
  /// In zh, this message translates to:
  /// **'对所有对话 LLM 请求生效。增大该值可减少长回复或大图分析时的超时失败。'**
  String get llmRequestTimeoutSecondsHint;

  /// No description provided for @chatJumpToTop.
  ///
  /// In zh, this message translates to:
  /// **'跳至最顶端'**
  String get chatJumpToTop;

  /// No description provided for @chatJumpToPrevMessage.
  ///
  /// In zh, this message translates to:
  /// **'跳至上一条消息'**
  String get chatJumpToPrevMessage;

  /// No description provided for @chatJumpToNextMessage.
  ///
  /// In zh, this message translates to:
  /// **'跳至下一条消息'**
  String get chatJumpToNextMessage;

  /// No description provided for @chatJumpToBottom.
  ///
  /// In zh, this message translates to:
  /// **'跳至最底端'**
  String get chatJumpToBottom;

  /// No description provided for @smartTopicGeneration.
  ///
  /// In zh, this message translates to:
  /// **'智能话题生成'**
  String get smartTopicGeneration;

  /// No description provided for @smartTopicDescription.
  ///
  /// In zh, this message translates to:
  /// **'使用 LLM 自动总结作为话题标题'**
  String get smartTopicDescription;

  /// No description provided for @generationModel.
  ///
  /// In zh, this message translates to:
  /// **'生成模型'**
  String get generationModel;

  /// No description provided for @notSelectedFallback.
  ///
  /// In zh, this message translates to:
  /// **'未选择 (回退到截断)'**
  String get notSelectedFallback;

  /// No description provided for @userInfo.
  ///
  /// In zh, this message translates to:
  /// **'用户信息'**
  String get userInfo;

  /// No description provided for @userName.
  ///
  /// In zh, this message translates to:
  /// **'用户名称'**
  String get userName;

  /// No description provided for @userAvatar.
  ///
  /// In zh, this message translates to:
  /// **'用户头像'**
  String get userAvatar;

  /// No description provided for @assistantAvatar.
  ///
  /// In zh, this message translates to:
  /// **'助理头像'**
  String get assistantAvatar;

  /// No description provided for @globalConfig.
  ///
  /// In zh, this message translates to:
  /// **'全局配置'**
  String get globalConfig;

  /// No description provided for @excludedModels.
  ///
  /// In zh, this message translates to:
  /// **'排除模型'**
  String get excludedModels;

  /// No description provided for @excludedModelsHint.
  ///
  /// In zh, this message translates to:
  /// **'全局配置在这些模型上不生效'**
  String get excludedModelsHint;

  /// No description provided for @enterModelNameHint.
  ///
  /// In zh, this message translates to:
  /// **'输入模型名称并回车添加'**
  String get enterModelNameHint;

  /// No description provided for @clickToChangeAvatar.
  ///
  /// In zh, this message translates to:
  /// **'点击更换头像'**
  String get clickToChangeAvatar;

  /// No description provided for @aiInfo.
  ///
  /// In zh, this message translates to:
  /// **'AI 信息'**
  String get aiInfo;

  /// No description provided for @aiName.
  ///
  /// In zh, this message translates to:
  /// **'AI 名称'**
  String get aiName;

  /// No description provided for @aiNamePlaceholder.
  ///
  /// In zh, this message translates to:
  /// **'助手'**
  String get aiNamePlaceholder;

  /// No description provided for @aiAvatar.
  ///
  /// In zh, this message translates to:
  /// **'AI 头像'**
  String get aiAvatar;

  /// No description provided for @pleaseEnter.
  ///
  /// In zh, this message translates to:
  /// **'请输入'**
  String get pleaseEnter;

  /// No description provided for @changeAvatarTitle.
  ///
  /// In zh, this message translates to:
  /// **'更换{target}头像'**
  String changeAvatarTitle(String target);

  /// No description provided for @removeAvatar.
  ///
  /// In zh, this message translates to:
  /// **'移除头像'**
  String get removeAvatar;

  /// No description provided for @permissionRequired.
  ///
  /// In zh, this message translates to:
  /// **'需要{name}权限'**
  String permissionRequired(String name);

  /// No description provided for @permissionContent.
  ///
  /// In zh, this message translates to:
  /// **'请在设置中允许应用访问{name}，以便拍摄头像。'**
  String permissionContent(String name);

  /// No description provided for @goToSettings.
  ///
  /// In zh, this message translates to:
  /// **'去设置'**
  String get goToSettings;

  /// No description provided for @keyValuePerLineHint.
  ///
  /// In zh, this message translates to:
  /// **'每行一条：KEY=VALUE'**
  String get keyValuePerLineHint;

  /// No description provided for @pickImageFailed.
  ///
  /// In zh, this message translates to:
  /// **'选择图片失败'**
  String get pickImageFailed;

  /// No description provided for @textTranslation.
  ///
  /// In zh, this message translates to:
  /// **'翻译'**
  String get textTranslation;

  /// No description provided for @selectLanguage.
  ///
  /// In zh, this message translates to:
  /// **'选择语言'**
  String get selectLanguage;

  /// No description provided for @sourceText.
  ///
  /// In zh, this message translates to:
  /// **'原文'**
  String get sourceText;

  /// No description provided for @targetText.
  ///
  /// In zh, this message translates to:
  /// **'译文'**
  String get targetText;

  /// No description provided for @enterTextToTranslate.
  ///
  /// In zh, this message translates to:
  /// **'在此输入要翻译的文本...'**
  String get enterTextToTranslate;

  /// No description provided for @translateButton.
  ///
  /// In zh, this message translates to:
  /// **'翻译'**
  String get translateButton;

  /// No description provided for @compareMode.
  ///
  /// In zh, this message translates to:
  /// **'双语对照'**
  String get compareMode;

  /// No description provided for @enableCompare.
  ///
  /// In zh, this message translates to:
  /// **'开启双语对照'**
  String get enableCompare;

  /// No description provided for @disableCompare.
  ///
  /// In zh, this message translates to:
  /// **'关闭双语对照'**
  String get disableCompare;

  /// No description provided for @sessionDetails.
  ///
  /// In zh, this message translates to:
  /// **'会话详情'**
  String get sessionDetails;

  /// No description provided for @selectOrNewTopic.
  ///
  /// In zh, this message translates to:
  /// **'请选择或新建一个话题'**
  String get selectOrNewTopic;

  /// No description provided for @edit.
  ///
  /// In zh, this message translates to:
  /// **'编辑'**
  String get edit;

  /// No description provided for @add.
  ///
  /// In zh, this message translates to:
  /// **'添加'**
  String get add;

  /// No description provided for @create.
  ///
  /// In zh, this message translates to:
  /// **'创建'**
  String get create;

  /// No description provided for @enabled.
  ///
  /// In zh, this message translates to:
  /// **'已启用'**
  String get enabled;

  /// No description provided for @disabled.
  ///
  /// In zh, this message translates to:
  /// **'已禁用'**
  String get disabled;

  /// No description provided for @loading.
  ///
  /// In zh, this message translates to:
  /// **'加载中'**
  String get loading;

  /// No description provided for @loadingEllipsis.
  ///
  /// In zh, this message translates to:
  /// **'加载中...'**
  String get loadingEllipsis;

  /// No description provided for @logRecords.
  ///
  /// In zh, this message translates to:
  /// **'日志记录'**
  String get logRecords;

  /// No description provided for @logRecordsHint.
  ///
  /// In zh, this message translates to:
  /// **'查看最近 2000 条运行日志，按每页 100 条分页显示'**
  String get logRecordsHint;

  /// No description provided for @logFilterHint.
  ///
  /// In zh, this message translates to:
  /// **'显示最近 2000 条日志，每页 100 条，可按级别筛选。'**
  String get logFilterHint;

  /// No description provided for @noLogRecords.
  ///
  /// In zh, this message translates to:
  /// **'暂无日志记录'**
  String get noLogRecords;

  /// No description provided for @previousPage.
  ///
  /// In zh, this message translates to:
  /// **'上一页'**
  String get previousPage;

  /// No description provided for @nextPage.
  ///
  /// In zh, this message translates to:
  /// **'下一页'**
  String get nextPage;

  /// No description provided for @logPageSummary.
  ///
  /// In zh, this message translates to:
  /// **'第 {current} / {totalPages} 页 · {start}-{end} / {totalItems}'**
  String logPageSummary(
      int current, int totalPages, int start, int end, int totalItems);

  /// No description provided for @logLevelDebug.
  ///
  /// In zh, this message translates to:
  /// **'Debug'**
  String get logLevelDebug;

  /// No description provided for @logLevelInfo.
  ///
  /// In zh, this message translates to:
  /// **'Info'**
  String get logLevelInfo;

  /// No description provided for @logLevelWarning.
  ///
  /// In zh, this message translates to:
  /// **'Warning'**
  String get logLevelWarning;

  /// No description provided for @logLevelError.
  ///
  /// In zh, this message translates to:
  /// **'Error'**
  String get logLevelError;

  /// No description provided for @error.
  ///
  /// In zh, this message translates to:
  /// **'错误'**
  String get error;

  /// No description provided for @errorWithMessage.
  ///
  /// In zh, this message translates to:
  /// **'错误：{message}'**
  String errorWithMessage(String message);

  /// No description provided for @success.
  ///
  /// In zh, this message translates to:
  /// **'成功'**
  String get success;

  /// No description provided for @failed.
  ///
  /// In zh, this message translates to:
  /// **'失败'**
  String get failed;

  /// No description provided for @unknown.
  ///
  /// In zh, this message translates to:
  /// **'未知'**
  String get unknown;

  /// No description provided for @settings.
  ///
  /// In zh, this message translates to:
  /// **'设置'**
  String get settings;

  /// No description provided for @modelProvider.
  ///
  /// In zh, this message translates to:
  /// **'模型提供'**
  String get modelProvider;

  /// No description provided for @chatSettings.
  ///
  /// In zh, this message translates to:
  /// **'对话设置'**
  String get chatSettings;

  /// No description provided for @displaySettings.
  ///
  /// In zh, this message translates to:
  /// **'外观设置'**
  String get displaySettings;

  /// No description provided for @dataSettings.
  ///
  /// In zh, this message translates to:
  /// **'数据备份'**
  String get dataSettings;

  /// No description provided for @usageStats.
  ///
  /// In zh, this message translates to:
  /// **'数据统计'**
  String get usageStats;

  /// No description provided for @agentSkills.
  ///
  /// In zh, this message translates to:
  /// **'技能'**
  String get agentSkills;

  /// No description provided for @mcpLoadFailed.
  ///
  /// In zh, this message translates to:
  /// **'无法读取 MCP 设置，请检查配置文件后重试。'**
  String get mcpLoadFailed;

  /// No description provided for @mcpSaveFailed.
  ///
  /// In zh, this message translates to:
  /// **'MCP 设置保存失败，请重试。'**
  String get mcpSaveFailed;

  /// No description provided for @mcpTitle.
  ///
  /// In zh, this message translates to:
  /// **'MCP'**
  String get mcpTitle;

  /// No description provided for @mcpNoServers.
  ///
  /// In zh, this message translates to:
  /// **'未配置 MCP 服务器'**
  String get mcpNoServers;

  /// No description provided for @mcpAddServer.
  ///
  /// In zh, this message translates to:
  /// **'添加服务器'**
  String get mcpAddServer;

  /// No description provided for @mcpEditServer.
  ///
  /// In zh, this message translates to:
  /// **'编辑服务器'**
  String get mcpEditServer;

  /// No description provided for @mcpDeleteServerTitle.
  ///
  /// In zh, this message translates to:
  /// **'删除 MCP 服务器'**
  String get mcpDeleteServerTitle;

  /// No description provided for @mcpDeleteServerConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确定要删除该 MCP 服务器吗？此操作不可撤销。'**
  String get mcpDeleteServerConfirm;

  /// No description provided for @mcpTestConnection.
  ///
  /// In zh, this message translates to:
  /// **'测试连接'**
  String get mcpTestConnection;

  /// No description provided for @mcpTestResultTitle.
  ///
  /// In zh, this message translates to:
  /// **'测试结果'**
  String get mcpTestResultTitle;

  /// No description provided for @mcpToolsCount.
  ///
  /// In zh, this message translates to:
  /// **'工具数'**
  String get mcpToolsCount;

  /// No description provided for @mcpStderr.
  ///
  /// In zh, this message translates to:
  /// **'stderr'**
  String get mcpStderr;

  /// No description provided for @mcpServerName.
  ///
  /// In zh, this message translates to:
  /// **'服务器名称'**
  String get mcpServerName;

  /// No description provided for @mcpServerNameHint.
  ///
  /// In zh, this message translates to:
  /// **'输入名称（例如：Git MCP）'**
  String get mcpServerNameHint;

  /// No description provided for @mcpCommand.
  ///
  /// In zh, this message translates to:
  /// **'命令'**
  String get mcpCommand;

  /// No description provided for @mcpCommandHint.
  ///
  /// In zh, this message translates to:
  /// **'可执行文件（例如：npx）'**
  String get mcpCommandHint;

  /// No description provided for @mcpArgs.
  ///
  /// In zh, this message translates to:
  /// **'参数'**
  String get mcpArgs;

  /// No description provided for @mcpArgsHint.
  ///
  /// In zh, this message translates to:
  /// **'每行一个参数（例如：-y）'**
  String get mcpArgsHint;

  /// No description provided for @mcpCwd.
  ///
  /// In zh, this message translates to:
  /// **'工作目录'**
  String get mcpCwd;

  /// No description provided for @mcpEnv.
  ///
  /// In zh, this message translates to:
  /// **'环境变量'**
  String get mcpEnv;

  /// No description provided for @mcpRunInShell.
  ///
  /// In zh, this message translates to:
  /// **'通过 shell 运行'**
  String get mcpRunInShell;

  /// No description provided for @mcpTransport.
  ///
  /// In zh, this message translates to:
  /// **'传输方式'**
  String get mcpTransport;

  /// No description provided for @mcpTransportStdio.
  ///
  /// In zh, this message translates to:
  /// **'stdio'**
  String get mcpTransportStdio;

  /// No description provided for @mcpTransportHttp.
  ///
  /// In zh, this message translates to:
  /// **'HTTP（Streamable）'**
  String get mcpTransportHttp;

  /// No description provided for @mcpUrl.
  ///
  /// In zh, this message translates to:
  /// **'URL'**
  String get mcpUrl;

  /// No description provided for @mcpUrlHint.
  ///
  /// In zh, this message translates to:
  /// **'服务器 URL（例如 http://127.0.0.1:3000/mcp）'**
  String get mcpUrlHint;

  /// No description provided for @mcpHeaders.
  ///
  /// In zh, this message translates to:
  /// **'请求头'**
  String get mcpHeaders;

  /// No description provided for @mcpStatus.
  ///
  /// In zh, this message translates to:
  /// **'连接状态'**
  String get mcpStatus;

  /// No description provided for @mcpStatusConnected.
  ///
  /// In zh, this message translates to:
  /// **'已连接'**
  String get mcpStatusConnected;

  /// No description provided for @mcpStatusConnecting.
  ///
  /// In zh, this message translates to:
  /// **'连接中'**
  String get mcpStatusConnecting;

  /// No description provided for @mcpStatusDisconnected.
  ///
  /// In zh, this message translates to:
  /// **'未连接'**
  String get mcpStatusDisconnected;

  /// No description provided for @mcpLastError.
  ///
  /// In zh, this message translates to:
  /// **'最近错误'**
  String get mcpLastError;

  /// No description provided for @mcpLastConnectedAt.
  ///
  /// In zh, this message translates to:
  /// **'最近连接'**
  String get mcpLastConnectedAt;

  /// No description provided for @mcpLastPingAt.
  ///
  /// In zh, this message translates to:
  /// **'最近心跳'**
  String get mcpLastPingAt;

  /// No description provided for @mcpLastToolListAt.
  ///
  /// In zh, this message translates to:
  /// **'最近 tools/list'**
  String get mcpLastToolListAt;

  /// No description provided for @mcpLastCallAt.
  ///
  /// In zh, this message translates to:
  /// **'最近 tools/call'**
  String get mcpLastCallAt;

  /// No description provided for @mcpCachedToolsCount.
  ///
  /// In zh, this message translates to:
  /// **'缓存工具数'**
  String get mcpCachedToolsCount;

  /// No description provided for @mcpLastToolListDuration.
  ///
  /// In zh, this message translates to:
  /// **'tools/list 耗时'**
  String get mcpLastToolListDuration;

  /// No description provided for @mcpLastCallDuration.
  ///
  /// In zh, this message translates to:
  /// **'tools/call 耗时'**
  String get mcpLastCallDuration;

  /// No description provided for @mcpRefreshToolsCache.
  ///
  /// In zh, this message translates to:
  /// **'刷新工具缓存'**
  String get mcpRefreshToolsCache;

  /// No description provided for @mcpRefreshToolsCacheSuccess.
  ///
  /// In zh, this message translates to:
  /// **'工具已刷新'**
  String get mcpRefreshToolsCacheSuccess;

  /// No description provided for @mcpReconnect.
  ///
  /// In zh, this message translates to:
  /// **'重连'**
  String get mcpReconnect;

  /// No description provided for @mcpDisconnect.
  ///
  /// In zh, this message translates to:
  /// **'断开'**
  String get mcpDisconnect;

  /// No description provided for @mcpStderrTail.
  ///
  /// In zh, this message translates to:
  /// **'stderr 尾日志'**
  String get mcpStderrTail;

  /// No description provided for @mcpServersTitle.
  ///
  /// In zh, this message translates to:
  /// **'MCP 服务器'**
  String get mcpServersTitle;

  /// No description provided for @mcpSessionServersTitle.
  ///
  /// In zh, this message translates to:
  /// **'会话 MCP 服务器'**
  String get mcpSessionServersTitle;

  /// No description provided for @mcpNoEnabledServers.
  ///
  /// In zh, this message translates to:
  /// **'没有启用的 MCP 服务器'**
  String get mcpNoEnabledServers;

  /// No description provided for @mcpFollowAssistant.
  ///
  /// In zh, this message translates to:
  /// **'跟随助手/默认'**
  String get mcpFollowAssistant;

  /// No description provided for @mcpFollowAssistantHint.
  ///
  /// In zh, this message translates to:
  /// **'关闭后可为当前会话自定义服务器。'**
  String get mcpFollowAssistantHint;

  /// No description provided for @mcpFollowGlobal.
  ///
  /// In zh, this message translates to:
  /// **'跟随全局'**
  String get mcpFollowGlobal;

  /// No description provided for @mcpFollowGlobalHint.
  ///
  /// In zh, this message translates to:
  /// **'关闭后可为该助手自定义服务器。'**
  String get mcpFollowGlobalHint;

  /// No description provided for @mcpToggleTooltip.
  ///
  /// In zh, this message translates to:
  /// **'会话 MCP 服务器'**
  String get mcpToggleTooltip;

  /// No description provided for @mcpServersSelectedCount.
  ///
  /// In zh, this message translates to:
  /// **'已选择 {count} 个'**
  String mcpServersSelectedCount(int count);

  /// No description provided for @mcpValidationErrorName.
  ///
  /// In zh, this message translates to:
  /// **'服务器名称不能为空。'**
  String get mcpValidationErrorName;

  /// No description provided for @mcpValidationErrorCommand.
  ///
  /// In zh, this message translates to:
  /// **'stdio 传输需要填写命令。'**
  String get mcpValidationErrorCommand;

  /// No description provided for @mcpValidationErrorUrl.
  ///
  /// In zh, this message translates to:
  /// **'HTTP 传输需要填写 URL。'**
  String get mcpValidationErrorUrl;

  /// No description provided for @mcpValidationError.
  ///
  /// In zh, this message translates to:
  /// **'名称和命令不能为空。'**
  String get mcpValidationError;

  /// No description provided for @executionModel.
  ///
  /// In zh, this message translates to:
  /// **'执行模型'**
  String get executionModel;

  /// No description provided for @executionModelHint.
  ///
  /// In zh, this message translates to:
  /// **'用于 Worker Agent 执行技能的模型。'**
  String get executionModelHint;

  /// No description provided for @defaultModelSameAsChat.
  ///
  /// In zh, this message translates to:
  /// **'默认 (跟随主对话)'**
  String get defaultModelSameAsChat;

  /// No description provided for @agentSkillsDescription.
  ///
  /// In zh, this message translates to:
  /// **'插件从应用根目录下的 \'./skills\' 文件夹加载。创建一个包含 \'SKILL.md\' 文件的文件夹即可添加新插件。'**
  String get agentSkillsDescription;

  /// No description provided for @noSkillsFound.
  ///
  /// In zh, this message translates to:
  /// **'未在 ./skills 目录下发现插件'**
  String get noSkillsFound;

  /// No description provided for @openSkillsFolder.
  ///
  /// In zh, this message translates to:
  /// **'打开插件目录'**
  String get openSkillsFolder;

  /// No description provided for @instructions.
  ///
  /// In zh, this message translates to:
  /// **'指令/说明'**
  String get instructions;

  /// No description provided for @tools.
  ///
  /// In zh, this message translates to:
  /// **'工具定义'**
  String get tools;

  /// No description provided for @newSkill.
  ///
  /// In zh, this message translates to:
  /// **'新建插件'**
  String get newSkill;

  /// No description provided for @editSkill.
  ///
  /// In zh, this message translates to:
  /// **'编辑插件'**
  String get editSkill;

  /// No description provided for @deleteSkill.
  ///
  /// In zh, this message translates to:
  /// **'删除插件'**
  String get deleteSkill;

  /// No description provided for @deleteSkillTitle.
  ///
  /// In zh, this message translates to:
  /// **'确认删除'**
  String get deleteSkillTitle;

  /// No description provided for @deleteSkillConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确定要删除这个插件吗？此操作无法撤销。'**
  String get deleteSkillConfirm;

  /// No description provided for @updateSkill.
  ///
  /// In zh, this message translates to:
  /// **'更新插件'**
  String get updateSkill;

  /// No description provided for @saveSuccess.
  ///
  /// In zh, this message translates to:
  /// **'保存成功'**
  String get saveSuccess;

  /// No description provided for @skillName.
  ///
  /// In zh, this message translates to:
  /// **'插件文件夹名称'**
  String get skillName;

  /// No description provided for @skillNameHint.
  ///
  /// In zh, this message translates to:
  /// **'输入文件夹名称 (如 translation_helper)'**
  String get skillNameHint;

  /// No description provided for @skillMarkdownPlaceholder.
  ///
  /// In zh, this message translates to:
  /// **'SKILL.md 内容...'**
  String get skillMarkdownPlaceholder;

  /// No description provided for @providerName.
  ///
  /// In zh, this message translates to:
  /// **'供应商名称'**
  String get providerName;

  /// No description provided for @currentProvider.
  ///
  /// In zh, this message translates to:
  /// **'当前供应商'**
  String get currentProvider;

  /// No description provided for @selectProvider.
  ///
  /// In zh, this message translates to:
  /// **'选择供应商'**
  String get selectProvider;

  /// No description provided for @addProvider.
  ///
  /// In zh, this message translates to:
  /// **'添加供应商'**
  String get addProvider;

  /// No description provided for @deleteProvider.
  ///
  /// In zh, this message translates to:
  /// **'删除供应商'**
  String get deleteProvider;

  /// No description provided for @deleteProviderConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确定要删除此供应商配置吗？此操作无法撤销。'**
  String get deleteProviderConfirm;

  /// No description provided for @renameProvider.
  ///
  /// In zh, this message translates to:
  /// **'重命名供应商'**
  String get renameProvider;

  /// No description provided for @enterProviderName.
  ///
  /// In zh, this message translates to:
  /// **'请输入供应商名称'**
  String get enterProviderName;

  /// No description provided for @notConfigured.
  ///
  /// In zh, this message translates to:
  /// **'未配置'**
  String get notConfigured;

  /// No description provided for @noModelSelected.
  ///
  /// In zh, this message translates to:
  /// **'未选择模型'**
  String get noModelSelected;

  /// No description provided for @enabledStatus.
  ///
  /// In zh, this message translates to:
  /// **'启用状态'**
  String get enabledStatus;

  /// No description provided for @availableModels.
  ///
  /// In zh, this message translates to:
  /// **'可用模型'**
  String get availableModels;

  /// No description provided for @refreshList.
  ///
  /// In zh, this message translates to:
  /// **'刷新列表'**
  String get refreshList;

  /// No description provided for @fetchModelList.
  ///
  /// In zh, this message translates to:
  /// **'获取模型列表'**
  String get fetchModelList;

  /// No description provided for @noModelsData.
  ///
  /// In zh, this message translates to:
  /// **'暂无模型数据，请配置后点击获取'**
  String get noModelsData;

  /// No description provided for @noModelsFetch.
  ///
  /// In zh, this message translates to:
  /// **'暂无模型，请点击右上角获取'**
  String get noModelsFetch;

  /// No description provided for @enableAll.
  ///
  /// In zh, this message translates to:
  /// **'全部启用'**
  String get enableAll;

  /// No description provided for @disableAll.
  ///
  /// In zh, this message translates to:
  /// **'全部禁用'**
  String get disableAll;

  /// No description provided for @configureModelParams.
  ///
  /// In zh, this message translates to:
  /// **'为该模型配置专属参数'**
  String get configureModelParams;

  /// No description provided for @paramsHigherPriority.
  ///
  /// In zh, this message translates to:
  /// **'这些参数优先级高于全局设置'**
  String get paramsHigherPriority;

  /// No description provided for @noCustomParams.
  ///
  /// In zh, this message translates to:
  /// **'暂无自定义参数'**
  String get noCustomParams;

  /// No description provided for @addCustomParam.
  ///
  /// In zh, this message translates to:
  /// **'添加自定义参数'**
  String get addCustomParam;

  /// No description provided for @editParam.
  ///
  /// In zh, this message translates to:
  /// **'编辑参数'**
  String get editParam;

  /// No description provided for @paramKey.
  ///
  /// In zh, this message translates to:
  /// **'参数名 (Key)'**
  String get paramKey;

  /// No description provided for @paramKeyPlaceholder.
  ///
  /// In zh, this message translates to:
  /// **'例如 _aurora_image_config'**
  String get paramKeyPlaceholder;

  /// No description provided for @paramValue.
  ///
  /// In zh, this message translates to:
  /// **'值 (Value)'**
  String get paramValue;

  /// No description provided for @typeText.
  ///
  /// In zh, this message translates to:
  /// **'文本'**
  String get typeText;

  /// No description provided for @typeNumber.
  ///
  /// In zh, this message translates to:
  /// **'数字'**
  String get typeNumber;

  /// No description provided for @typeBoolean.
  ///
  /// In zh, this message translates to:
  /// **'布尔值'**
  String get typeBoolean;

  /// No description provided for @typeJson.
  ///
  /// In zh, this message translates to:
  /// **'JSON'**
  String get typeJson;

  /// No description provided for @formatError.
  ///
  /// In zh, this message translates to:
  /// **'格式错误'**
  String get formatError;

  /// No description provided for @selectTopicModel.
  ///
  /// In zh, this message translates to:
  /// **'选择话题生成模型'**
  String get selectTopicModel;

  /// No description provided for @noModelFallback.
  ///
  /// In zh, this message translates to:
  /// **'未选择模型将回退到默认截断逻辑'**
  String get noModelFallback;

  /// No description provided for @selectImage.
  ///
  /// In zh, this message translates to:
  /// **'选择图片'**
  String get selectImage;

  /// No description provided for @cropAvatar.
  ///
  /// In zh, this message translates to:
  /// **'裁剪头像'**
  String get cropAvatar;

  /// No description provided for @themeAndUiComingSoon.
  ///
  /// In zh, this message translates to:
  /// **'主题和 UI 样式设置 (即将推出)'**
  String get themeAndUiComingSoon;

  /// No description provided for @language.
  ///
  /// In zh, this message translates to:
  /// **'语言'**
  String get language;

  /// No description provided for @languageChinese.
  ///
  /// In zh, this message translates to:
  /// **'中文 (简体)'**
  String get languageChinese;

  /// No description provided for @languageEnglish.
  ///
  /// In zh, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @exportData.
  ///
  /// In zh, this message translates to:
  /// **'导出数据'**
  String get exportData;

  /// No description provided for @importData.
  ///
  /// In zh, this message translates to:
  /// **'导入数据'**
  String get importData;

  /// No description provided for @backup.
  ///
  /// In zh, this message translates to:
  /// **'备份'**
  String get backup;

  /// No description provided for @backupAndRestore.
  ///
  /// In zh, this message translates to:
  /// **'备份与恢复'**
  String get backupAndRestore;

  /// No description provided for @clearAllData.
  ///
  /// In zh, this message translates to:
  /// **'清除所有数据'**
  String get clearAllData;

  /// No description provided for @totalCalls.
  ///
  /// In zh, this message translates to:
  /// **'总调用'**
  String get totalCalls;

  /// No description provided for @modelCallDistribution.
  ///
  /// In zh, this message translates to:
  /// **'模型调用分布'**
  String get modelCallDistribution;

  /// No description provided for @clearStats.
  ///
  /// In zh, this message translates to:
  /// **'清除统计数据'**
  String get clearStats;

  /// No description provided for @clearStatsConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确定要清除所有使用统计吗？此操作无法撤销。'**
  String get clearStatsConfirm;

  /// No description provided for @clearData.
  ///
  /// In zh, this message translates to:
  /// **'清除数据'**
  String get clearData;

  /// No description provided for @clearDataConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确定要清除所有统计数据吗？'**
  String get clearDataConfirm;

  /// No description provided for @noUsageData.
  ///
  /// In zh, this message translates to:
  /// **'暂无使用数据'**
  String get noUsageData;

  /// No description provided for @callsCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 次调用'**
  String callsCount(int count);

  /// No description provided for @successCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 成功'**
  String successCount(int count);

  /// No description provided for @failureCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 失败'**
  String failureCount(int count);

  /// No description provided for @averageDuration.
  ///
  /// In zh, this message translates to:
  /// **'平均: {duration}s'**
  String averageDuration(String duration);

  /// No description provided for @averageFirstToken.
  ///
  /// In zh, this message translates to:
  /// **'TTFT: {duration}s'**
  String averageFirstToken(String duration);

  /// No description provided for @totalTokensCount.
  ///
  /// In zh, this message translates to:
  /// **'累计: {count} Tokens'**
  String totalTokensCount(int count);

  /// No description provided for @tokensPerSecond.
  ///
  /// In zh, this message translates to:
  /// **'Token/s: {tps}'**
  String tokensPerSecond(String tps);

  /// No description provided for @totalTokens.
  ///
  /// In zh, this message translates to:
  /// **'累计Token'**
  String get totalTokens;

  /// No description provided for @tokensPerSecondShort.
  ///
  /// In zh, this message translates to:
  /// **'Token/s'**
  String get tokensPerSecondShort;

  /// No description provided for @ttft.
  ///
  /// In zh, this message translates to:
  /// **'TTFT'**
  String get ttft;

  /// No description provided for @avgDuration.
  ///
  /// In zh, this message translates to:
  /// **'平均'**
  String get avgDuration;

  /// No description provided for @mobileSettings.
  ///
  /// In zh, this message translates to:
  /// **'移动端设置'**
  String get mobileSettings;

  /// No description provided for @mobileSettingsHint.
  ///
  /// In zh, this message translates to:
  /// **'请使用顶部导航栏的设置按钮访问完整设置页面'**
  String get mobileSettingsHint;

  /// No description provided for @user.
  ///
  /// In zh, this message translates to:
  /// **'用户'**
  String get user;

  /// No description provided for @translation.
  ///
  /// In zh, this message translates to:
  /// **'翻译'**
  String get translation;

  /// No description provided for @theme.
  ///
  /// In zh, this message translates to:
  /// **'主题'**
  String get theme;

  /// No description provided for @model.
  ///
  /// In zh, this message translates to:
  /// **'模型'**
  String get model;

  /// No description provided for @stats.
  ///
  /// In zh, this message translates to:
  /// **'统计'**
  String get stats;

  /// No description provided for @about.
  ///
  /// In zh, this message translates to:
  /// **'关于'**
  String get about;

  /// No description provided for @studio.
  ///
  /// In zh, this message translates to:
  /// **'工坊'**
  String get studio;

  /// No description provided for @novelWriting.
  ///
  /// In zh, this message translates to:
  /// **'小说写作'**
  String get novelWriting;

  /// No description provided for @taskOrchestration.
  ///
  /// In zh, this message translates to:
  /// **'任务编排'**
  String get taskOrchestration;

  /// No description provided for @createTask.
  ///
  /// In zh, this message translates to:
  /// **'创建任务'**
  String get createTask;

  /// No description provided for @pendingTasks.
  ///
  /// In zh, this message translates to:
  /// **'待完成任务'**
  String get pendingTasks;

  /// No description provided for @taskDescription.
  ///
  /// In zh, this message translates to:
  /// **'任务描述'**
  String get taskDescription;

  /// No description provided for @decompose.
  ///
  /// In zh, this message translates to:
  /// **'拆解任务'**
  String get decompose;

  /// No description provided for @pause.
  ///
  /// In zh, this message translates to:
  /// **'暂停'**
  String get pause;

  /// No description provided for @resume.
  ///
  /// In zh, this message translates to:
  /// **'继续'**
  String get resume;

  /// No description provided for @start.
  ///
  /// In zh, this message translates to:
  /// **'开始'**
  String get start;

  /// No description provided for @novelName.
  ///
  /// In zh, this message translates to:
  /// **'小说名称'**
  String get novelName;

  /// No description provided for @chapterTitle.
  ///
  /// In zh, this message translates to:
  /// **'章节标题'**
  String get chapterTitle;

  /// No description provided for @chapters.
  ///
  /// In zh, this message translates to:
  /// **'章节列表'**
  String get chapters;

  /// No description provided for @novelStructure.
  ///
  /// In zh, this message translates to:
  /// **'小说结构'**
  String get novelStructure;

  /// No description provided for @modelConfig.
  ///
  /// In zh, this message translates to:
  /// **'模型配置'**
  String get modelConfig;

  /// No description provided for @reviewModel.
  ///
  /// In zh, this message translates to:
  /// **'审查'**
  String get reviewModel;

  /// No description provided for @writerModel.
  ///
  /// In zh, this message translates to:
  /// **'写作模型'**
  String get writerModel;

  /// No description provided for @decomposeModel.
  ///
  /// In zh, this message translates to:
  /// **'拆解模型'**
  String get decomposeModel;

  /// No description provided for @project.
  ///
  /// In zh, this message translates to:
  /// **'项目'**
  String get project;

  /// No description provided for @selectProject.
  ///
  /// In zh, this message translates to:
  /// **'选择项目'**
  String get selectProject;

  /// No description provided for @createProject.
  ///
  /// In zh, this message translates to:
  /// **'新建项目'**
  String get createProject;

  /// No description provided for @deleteProject.
  ///
  /// In zh, this message translates to:
  /// **'删除项目'**
  String get deleteProject;

  /// No description provided for @deleteProjectConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确定要删除这个项目吗？'**
  String get deleteProjectConfirm;

  /// No description provided for @deleteChapter.
  ///
  /// In zh, this message translates to:
  /// **'删除章节'**
  String get deleteChapter;

  /// No description provided for @deleteChapterConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确定要删除这个章节吗？'**
  String get deleteChapterConfirm;

  /// No description provided for @writing.
  ///
  /// In zh, this message translates to:
  /// **'写作'**
  String get writing;

  /// No description provided for @context.
  ///
  /// In zh, this message translates to:
  /// **'设定'**
  String get context;

  /// No description provided for @preview.
  ///
  /// In zh, this message translates to:
  /// **'预览'**
  String get preview;

  /// No description provided for @startWriting.
  ///
  /// In zh, this message translates to:
  /// **'开始'**
  String get startWriting;

  /// No description provided for @outlineSettings.
  ///
  /// In zh, this message translates to:
  /// **'大纲与设定'**
  String get outlineSettings;

  /// No description provided for @clearOutline.
  ///
  /// In zh, this message translates to:
  /// **'清除大纲'**
  String get clearOutline;

  /// No description provided for @startConceiving.
  ///
  /// In zh, this message translates to:
  /// **'开始构思你的故事'**
  String get startConceiving;

  /// No description provided for @outlineHint.
  ///
  /// In zh, this message translates to:
  /// **'在下方输入你的故事构想，AI 将为你生成详细大纲。'**
  String get outlineHint;

  /// No description provided for @outlinePlaceholder.
  ///
  /// In zh, this message translates to:
  /// **'例如：写一本关于赛博朋克世界的侦探小说，主角是...'**
  String get outlinePlaceholder;

  /// No description provided for @generateOutline.
  ///
  /// In zh, this message translates to:
  /// **'生成大纲'**
  String get generateOutline;

  /// No description provided for @editOutlinePlaceholder.
  ///
  /// In zh, this message translates to:
  /// **'在此处编辑大纲...'**
  String get editOutlinePlaceholder;

  /// No description provided for @rerunOutline.
  ///
  /// In zh, this message translates to:
  /// **'重跑大纲'**
  String get rerunOutline;

  /// No description provided for @rerunOutlineFromLastPromptHint.
  ///
  /// In zh, this message translates to:
  /// **'基于上次需求词重新生成大纲'**
  String get rerunOutlineFromLastPromptHint;

  /// No description provided for @noRerunnableOutlinePrompt.
  ///
  /// In zh, this message translates to:
  /// **'暂无可重跑的大纲需求词'**
  String get noRerunnableOutlinePrompt;

  /// No description provided for @generateChapters.
  ///
  /// In zh, this message translates to:
  /// **'生成章节列表'**
  String get generateChapters;

  /// No description provided for @regenerateChapters.
  ///
  /// In zh, this message translates to:
  /// **'重新生成章节'**
  String get regenerateChapters;

  /// No description provided for @regenerateChapterOutlineTitle.
  ///
  /// In zh, this message translates to:
  /// **'重新生成细纲'**
  String get regenerateChapterOutlineTitle;

  /// No description provided for @regenerateChapterOutlineConfirm.
  ///
  /// In zh, this message translates to:
  /// **'将按最新大纲重新生成章节细纲。\n若中途出现异常，系统会自动回滚到当前章节内容。'**
  String get regenerateChapterOutlineConfirm;

  /// No description provided for @continueGenerate.
  ///
  /// In zh, this message translates to:
  /// **'继续生成'**
  String get continueGenerate;

  /// No description provided for @clearChaptersWarning.
  ///
  /// In zh, this message translates to:
  /// **'这将清除现有的所有章节和写作进度。\n建议在操作前备份重要内容。\n\n确定要继续吗？'**
  String get clearChaptersWarning;

  /// No description provided for @clearAndRegenerate.
  ///
  /// In zh, this message translates to:
  /// **'清除并重新生成'**
  String get clearAndRegenerate;

  /// No description provided for @chaptersAndTasks.
  ///
  /// In zh, this message translates to:
  /// **'章节与任务'**
  String get chaptersAndTasks;

  /// No description provided for @addChapter.
  ///
  /// In zh, this message translates to:
  /// **'添加自定义章节'**
  String get addChapter;

  /// No description provided for @noTasks.
  ///
  /// In zh, this message translates to:
  /// **'暂无任务'**
  String get noTasks;

  /// No description provided for @taskDetails.
  ///
  /// In zh, this message translates to:
  /// **'任务详情'**
  String get taskDetails;

  /// No description provided for @selectTaskToView.
  ///
  /// In zh, this message translates to:
  /// **'选择一个任务查看详情'**
  String get selectTaskToView;

  /// No description provided for @taskRequirement.
  ///
  /// In zh, this message translates to:
  /// **'任务要求'**
  String get taskRequirement;

  /// No description provided for @generatedContent.
  ///
  /// In zh, this message translates to:
  /// **'生成内容'**
  String get generatedContent;

  /// No description provided for @waitingForGeneration.
  ///
  /// In zh, this message translates to:
  /// **'等待生成...'**
  String get waitingForGeneration;

  /// No description provided for @worldSettings.
  ///
  /// In zh, this message translates to:
  /// **'世界设定'**
  String get worldSettings;

  /// No description provided for @autoIncludeHint.
  ///
  /// In zh, this message translates to:
  /// **'勾选的分类会在写作时自动携带'**
  String get autoIncludeHint;

  /// No description provided for @clearWorldSettingsTooltip.
  ///
  /// In zh, this message translates to:
  /// **'清空所有设定'**
  String get clearWorldSettingsTooltip;

  /// No description provided for @clearWorldSettingsTitle.
  ///
  /// In zh, this message translates to:
  /// **'清空世界设定'**
  String get clearWorldSettingsTitle;

  /// No description provided for @clearWorldSettingsConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确定要清空所有世界设定数据吗？\n（人物设定、人物关系、场景地点、伏笔/线索等）'**
  String get clearWorldSettingsConfirm;

  /// No description provided for @worldRules.
  ///
  /// In zh, this message translates to:
  /// **'世界规则'**
  String get worldRules;

  /// No description provided for @characterSettings.
  ///
  /// In zh, this message translates to:
  /// **'人物设定'**
  String get characterSettings;

  /// No description provided for @relationships.
  ///
  /// In zh, this message translates to:
  /// **'人物关系'**
  String get relationships;

  /// No description provided for @locations.
  ///
  /// In zh, this message translates to:
  /// **'场景地点'**
  String get locations;

  /// No description provided for @foreshadowing.
  ///
  /// In zh, this message translates to:
  /// **'伏笔/线索'**
  String get foreshadowing;

  /// No description provided for @noDataYet.
  ///
  /// In zh, this message translates to:
  /// **'暂无数据（写作后自动提取）'**
  String get noDataYet;

  /// No description provided for @pleaseSelectChapter.
  ///
  /// In zh, this message translates to:
  /// **'请先选择一个章节'**
  String get pleaseSelectChapter;

  /// No description provided for @copyFullText.
  ///
  /// In zh, this message translates to:
  /// **'复制全文'**
  String get copyFullText;

  /// No description provided for @unknownChapter.
  ///
  /// In zh, this message translates to:
  /// **'未知章节'**
  String get unknownChapter;

  /// No description provided for @noContentYet.
  ///
  /// In zh, this message translates to:
  /// **'暂无内容'**
  String get noContentYet;

  /// No description provided for @allTasksPending.
  ///
  /// In zh, this message translates to:
  /// **'按顺序执行所有待办任务'**
  String get allTasksPending;

  /// No description provided for @noPendingTasks.
  ///
  /// In zh, this message translates to:
  /// **'没有可执行的待办任务'**
  String get noPendingTasks;

  /// No description provided for @restartAllTasksTooltip.
  ///
  /// In zh, this message translates to:
  /// **'重置所有任务状态，从头开始重新生成'**
  String get restartAllTasksTooltip;

  /// No description provided for @restartAllTasksTitle.
  ///
  /// In zh, this message translates to:
  /// **'重新执行所有任务'**
  String get restartAllTasksTitle;

  /// No description provided for @restartAllTasksConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确定要重置所有任务吗？\n这将清空已生成的内容，所有章节需要重新生成。'**
  String get restartAllTasksConfirm;

  /// No description provided for @restartAllTasksAction.
  ///
  /// In zh, this message translates to:
  /// **'重新执行'**
  String get restartAllTasksAction;

  /// No description provided for @executeTask.
  ///
  /// In zh, this message translates to:
  /// **'执行任务'**
  String get executeTask;

  /// No description provided for @reviewFeedback.
  ///
  /// In zh, this message translates to:
  /// **'审查反馈'**
  String get reviewFeedback;

  /// No description provided for @reject.
  ///
  /// In zh, this message translates to:
  /// **'拒绝'**
  String get reject;

  /// No description provided for @approve.
  ///
  /// In zh, this message translates to:
  /// **'批准'**
  String get approve;

  /// No description provided for @rewrite.
  ///
  /// In zh, this message translates to:
  /// **'重写'**
  String get rewrite;

  /// No description provided for @pending.
  ///
  /// In zh, this message translates to:
  /// **'待处理'**
  String get pending;

  /// No description provided for @running.
  ///
  /// In zh, this message translates to:
  /// **'进行中'**
  String get running;

  /// No description provided for @completed.
  ///
  /// In zh, this message translates to:
  /// **'已完成'**
  String get completed;

  /// No description provided for @paused.
  ///
  /// In zh, this message translates to:
  /// **'已暂停'**
  String get paused;

  /// No description provided for @reviewing.
  ///
  /// In zh, this message translates to:
  /// **'审查中'**
  String get reviewing;

  /// No description provided for @decomposing.
  ///
  /// In zh, this message translates to:
  /// **'拆解中'**
  String get decomposing;

  /// No description provided for @needsRevision.
  ///
  /// In zh, this message translates to:
  /// **'待重试'**
  String get needsRevision;

  /// No description provided for @batchProgress.
  ///
  /// In zh, this message translates to:
  /// **'批次进度：{current}/{total}'**
  String batchProgress(int current, int total);

  /// No description provided for @projectOnlyKnowledgeBaseHint.
  ///
  /// In zh, this message translates to:
  /// **'该知识库仅用于当前项目写作，不会应用在对话中。'**
  String get projectOnlyKnowledgeBaseHint;

  /// No description provided for @importingEllipsis.
  ///
  /// In zh, this message translates to:
  /// **'导入中...'**
  String get importingEllipsis;

  /// No description provided for @chapterProgressSummary.
  ///
  /// In zh, this message translates to:
  /// **'{completed}/{total} 章完成 · {words} 字'**
  String chapterProgressSummary(int completed, int total, int words);

  /// No description provided for @noProjectSelected.
  ///
  /// In zh, this message translates to:
  /// **'未选择项目'**
  String get noProjectSelected;

  /// No description provided for @createYourFirstProject.
  ///
  /// In zh, this message translates to:
  /// **'开始你的创作吧'**
  String get createYourFirstProject;

  /// No description provided for @createProjectDescription.
  ///
  /// In zh, this message translates to:
  /// **'新建一个项目来开始编写你的故事大纲和章节。'**
  String get createProjectDescription;

  /// No description provided for @styleImitation.
  ///
  /// In zh, this message translates to:
  /// **'文风模仿'**
  String get styleImitation;

  /// No description provided for @styleSampleHint.
  ///
  /// In zh, this message translates to:
  /// **'粘贴一段例文，AI 将分析其文风特征供写作参考'**
  String get styleSampleHint;

  /// No description provided for @styleSamplePlaceholder.
  ///
  /// In zh, this message translates to:
  /// **'在此粘贴例文...'**
  String get styleSamplePlaceholder;

  /// No description provided for @analyzeStyle.
  ///
  /// In zh, this message translates to:
  /// **'分析文风'**
  String get analyzeStyle;

  /// No description provided for @analyzingStyle.
  ///
  /// In zh, this message translates to:
  /// **'分析中...'**
  String get analyzingStyle;

  /// No description provided for @styleAnalysisResult.
  ///
  /// In zh, this message translates to:
  /// **'文风分析结果'**
  String get styleAnalysisResult;

  /// No description provided for @clearStyle.
  ///
  /// In zh, this message translates to:
  /// **'清除文风'**
  String get clearStyle;

  /// No description provided for @styleAnalyzed.
  ///
  /// In zh, this message translates to:
  /// **'已分析'**
  String get styleAnalyzed;

  /// No description provided for @styleNotAnalyzed.
  ///
  /// In zh, this message translates to:
  /// **'未设置'**
  String get styleNotAnalyzed;

  /// No description provided for @clearStyleConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确定要清除文风设置吗？这将同时清除例文和分析结果。'**
  String get clearStyleConfirm;

  /// No description provided for @aboutAurora.
  ///
  /// In zh, this message translates to:
  /// **'关于 Aurora'**
  String get aboutAurora;

  /// No description provided for @crossPlatformLlmClient.
  ///
  /// In zh, this message translates to:
  /// **'一个跨平台 LLM 客户端'**
  String get crossPlatformLlmClient;

  /// No description provided for @githubProject.
  ///
  /// In zh, this message translates to:
  /// **'GitHub 项目'**
  String get githubProject;

  /// No description provided for @takePhoto.
  ///
  /// In zh, this message translates to:
  /// **'拍照'**
  String get takePhoto;

  /// No description provided for @selectFromGallery.
  ///
  /// In zh, this message translates to:
  /// **'从相册选择'**
  String get selectFromGallery;

  /// No description provided for @selectVideo.
  ///
  /// In zh, this message translates to:
  /// **'选择视频'**
  String get selectVideo;

  /// No description provided for @selectFile.
  ///
  /// In zh, this message translates to:
  /// **'选择文件'**
  String get selectFile;

  /// No description provided for @stopGenerating.
  ///
  /// In zh, this message translates to:
  /// **'停止生成'**
  String get stopGenerating;

  /// No description provided for @regenerate.
  ///
  /// In zh, this message translates to:
  /// **'重新生成'**
  String get regenerate;

  /// No description provided for @copyCode.
  ///
  /// In zh, this message translates to:
  /// **'复制代码'**
  String get copyCode;

  /// No description provided for @codeCopied.
  ///
  /// In zh, this message translates to:
  /// **'代码已复制'**
  String get codeCopied;

  /// No description provided for @contentCopied.
  ///
  /// In zh, this message translates to:
  /// **'内容已复制'**
  String get contentCopied;

  /// No description provided for @footnotes.
  ///
  /// In zh, this message translates to:
  /// **'脚注'**
  String get footnotes;

  /// No description provided for @undefinedFootnote.
  ///
  /// In zh, this message translates to:
  /// **'未定义脚注：{id}'**
  String undefinedFootnote(String id);

  /// No description provided for @thinking.
  ///
  /// In zh, this message translates to:
  /// **'思考中'**
  String get thinking;

  /// No description provided for @thinkingProcess.
  ///
  /// In zh, this message translates to:
  /// **'思考过程'**
  String get thinkingProcess;

  /// No description provided for @expandThinking.
  ///
  /// In zh, this message translates to:
  /// **'展开思考过程'**
  String get expandThinking;

  /// No description provided for @collapseThinking.
  ///
  /// In zh, this message translates to:
  /// **'收起思考过程'**
  String get collapseThinking;

  /// No description provided for @searchWeb.
  ///
  /// In zh, this message translates to:
  /// **'搜索网页'**
  String get searchWeb;

  /// No description provided for @searchResults.
  ///
  /// In zh, this message translates to:
  /// **'搜索结果'**
  String get searchResults;

  /// No description provided for @searchResultsWithEngine.
  ///
  /// In zh, this message translates to:
  /// **'{count} 个搜索结果 ({engine})'**
  String searchResultsWithEngine(int count, String engine);

  /// No description provided for @citationsCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 个引用内容'**
  String citationsCount(int count);

  /// No description provided for @agentResponse.
  ///
  /// In zh, this message translates to:
  /// **'智能助手响应'**
  String get agentResponse;

  /// No description provided for @agentOutput.
  ///
  /// In zh, this message translates to:
  /// **'智能助手输出'**
  String get agentOutput;

  /// No description provided for @terminalError.
  ///
  /// In zh, this message translates to:
  /// **'终端错误 (错误码 {code})'**
  String terminalError(int code);

  /// No description provided for @terminalOutput.
  ///
  /// In zh, this message translates to:
  /// **'终端输出'**
  String get terminalOutput;

  /// No description provided for @noOutput.
  ///
  /// In zh, this message translates to:
  /// **'[无输出]'**
  String get noOutput;

  /// No description provided for @images.
  ///
  /// In zh, this message translates to:
  /// **'图片'**
  String get images;

  /// No description provided for @imageGenerated.
  ///
  /// In zh, this message translates to:
  /// **'图片已生成'**
  String get imageGenerated;

  /// No description provided for @imageCopied.
  ///
  /// In zh, this message translates to:
  /// **'图片已复制'**
  String get imageCopied;

  /// No description provided for @imageCopiedToClipboard.
  ///
  /// In zh, this message translates to:
  /// **'图片已复制到剪贴板'**
  String get imageCopiedToClipboard;

  /// No description provided for @clipboardError.
  ///
  /// In zh, this message translates to:
  /// **'剪贴板错误'**
  String get clipboardError;

  /// No description provided for @clipboardAccessFailed.
  ///
  /// In zh, this message translates to:
  /// **'无法访问剪贴板，请完全重启应用。'**
  String get clipboardAccessFailed;

  /// No description provided for @copyImage.
  ///
  /// In zh, this message translates to:
  /// **'复制图片'**
  String get copyImage;

  /// No description provided for @saveImage.
  ///
  /// In zh, this message translates to:
  /// **'保存图片'**
  String get saveImage;

  /// No description provided for @saveImageAs.
  ///
  /// In zh, this message translates to:
  /// **'图片另存为...'**
  String get saveImageAs;

  /// No description provided for @imageSaved.
  ///
  /// In zh, this message translates to:
  /// **'图片已保存'**
  String get imageSaved;

  /// No description provided for @imageSavedToPath.
  ///
  /// In zh, this message translates to:
  /// **'图片已保存到 {path}'**
  String imageSavedToPath(String path);

  /// No description provided for @imageSaveFailed.
  ///
  /// In zh, this message translates to:
  /// **'图片保存失败'**
  String get imageSaveFailed;

  /// No description provided for @rotateLeft.
  ///
  /// In zh, this message translates to:
  /// **'向左旋转'**
  String get rotateLeft;

  /// No description provided for @rotateRight.
  ///
  /// In zh, this message translates to:
  /// **'向右旋转'**
  String get rotateRight;

  /// No description provided for @flipHorizontal.
  ///
  /// In zh, this message translates to:
  /// **'水平翻转'**
  String get flipHorizontal;

  /// No description provided for @flipVertical.
  ///
  /// In zh, this message translates to:
  /// **'垂直翻转'**
  String get flipVertical;

  /// No description provided for @zoomIn.
  ///
  /// In zh, this message translates to:
  /// **'放大'**
  String get zoomIn;

  /// No description provided for @zoomOut.
  ///
  /// In zh, this message translates to:
  /// **'缩小'**
  String get zoomOut;

  /// No description provided for @today.
  ///
  /// In zh, this message translates to:
  /// **'今天'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In zh, this message translates to:
  /// **'昨天'**
  String get yesterday;

  /// No description provided for @last7Days.
  ///
  /// In zh, this message translates to:
  /// **'最近 7 天'**
  String get last7Days;

  /// No description provided for @last30Days.
  ///
  /// In zh, this message translates to:
  /// **'最近 30 天'**
  String get last30Days;

  /// No description provided for @earlier.
  ///
  /// In zh, this message translates to:
  /// **'更早'**
  String get earlier;

  /// No description provided for @deleteChat.
  ///
  /// In zh, this message translates to:
  /// **'删除对话'**
  String get deleteChat;

  /// No description provided for @deleteChatConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确定要删除此对话吗？'**
  String get deleteChatConfirm;

  /// No description provided for @pinChat.
  ///
  /// In zh, this message translates to:
  /// **'置顶对话'**
  String get pinChat;

  /// No description provided for @unpinChat.
  ///
  /// In zh, this message translates to:
  /// **'取消置顶'**
  String get unpinChat;

  /// No description provided for @noMessages.
  ///
  /// In zh, this message translates to:
  /// **'暂无消息'**
  String get noMessages;

  /// No description provided for @typeMessage.
  ///
  /// In zh, this message translates to:
  /// **'输入消息...'**
  String get typeMessage;

  /// No description provided for @editMessagePlaceholder.
  ///
  /// In zh, this message translates to:
  /// **'编辑消息...'**
  String get editMessagePlaceholder;

  /// No description provided for @editBaseUrl.
  ///
  /// In zh, this message translates to:
  /// **'编辑 API Base URL'**
  String get editBaseUrl;

  /// No description provided for @sourceLanguage.
  ///
  /// In zh, this message translates to:
  /// **'源语言'**
  String get sourceLanguage;

  /// No description provided for @targetLanguage.
  ///
  /// In zh, this message translates to:
  /// **'目标语言'**
  String get targetLanguage;

  /// No description provided for @autoDetect.
  ///
  /// In zh, this message translates to:
  /// **'自动检测'**
  String get autoDetect;

  /// No description provided for @english.
  ///
  /// In zh, this message translates to:
  /// **'英语'**
  String get english;

  /// No description provided for @japanese.
  ///
  /// In zh, this message translates to:
  /// **'日语'**
  String get japanese;

  /// No description provided for @korean.
  ///
  /// In zh, this message translates to:
  /// **'韩语'**
  String get korean;

  /// No description provided for @simplifiedChinese.
  ///
  /// In zh, this message translates to:
  /// **'简体中文'**
  String get simplifiedChinese;

  /// No description provided for @traditionalChinese.
  ///
  /// In zh, this message translates to:
  /// **'繁体中文'**
  String get traditionalChinese;

  /// No description provided for @russian.
  ///
  /// In zh, this message translates to:
  /// **'俄语'**
  String get russian;

  /// No description provided for @french.
  ///
  /// In zh, this message translates to:
  /// **'法语'**
  String get french;

  /// No description provided for @german.
  ///
  /// In zh, this message translates to:
  /// **'德语'**
  String get german;

  /// No description provided for @streamOutput.
  ///
  /// In zh, this message translates to:
  /// **'流式输出'**
  String get streamOutput;

  /// No description provided for @enableSearch.
  ///
  /// In zh, this message translates to:
  /// **'启用搜索'**
  String get enableSearch;

  /// No description provided for @searchSettings.
  ///
  /// In zh, this message translates to:
  /// **'搜索设置'**
  String get searchSettings;

  /// No description provided for @searchEngine.
  ///
  /// In zh, this message translates to:
  /// **'搜索引擎'**
  String get searchEngine;

  /// No description provided for @searchRegion.
  ///
  /// In zh, this message translates to:
  /// **'搜索地区'**
  String get searchRegion;

  /// No description provided for @searchSafeSearch.
  ///
  /// In zh, this message translates to:
  /// **'安全搜索'**
  String get searchSafeSearch;

  /// No description provided for @searchSafeSearchOff.
  ///
  /// In zh, this message translates to:
  /// **'关闭过滤'**
  String get searchSafeSearchOff;

  /// No description provided for @searchSafeSearchModerate.
  ///
  /// In zh, this message translates to:
  /// **'适度过滤'**
  String get searchSafeSearchModerate;

  /// No description provided for @searchSafeSearchStrict.
  ///
  /// In zh, this message translates to:
  /// **'严格过滤'**
  String get searchSafeSearchStrict;

  /// No description provided for @searchMaxResults.
  ///
  /// In zh, this message translates to:
  /// **'最大结果数'**
  String get searchMaxResults;

  /// No description provided for @searchTimeoutSeconds.
  ///
  /// In zh, this message translates to:
  /// **'超时（秒）'**
  String get searchTimeoutSeconds;

  /// No description provided for @knowledgeBase.
  ///
  /// In zh, this message translates to:
  /// **'知识库'**
  String get knowledgeBase;

  /// No description provided for @knowledgeBases.
  ///
  /// In zh, this message translates to:
  /// **'知识库列表'**
  String get knowledgeBases;

  /// No description provided for @general.
  ///
  /// In zh, this message translates to:
  /// **'通用'**
  String get general;

  /// No description provided for @enableKnowledgeRetrieval.
  ///
  /// In zh, this message translates to:
  /// **'启用知识库检索'**
  String get enableKnowledgeRetrieval;

  /// No description provided for @knowledgeTopKChunks.
  ///
  /// In zh, this message translates to:
  /// **'Top K 片段数'**
  String get knowledgeTopKChunks;

  /// No description provided for @useEmbeddingRerank.
  ///
  /// In zh, this message translates to:
  /// **'启用 Embedding 重排'**
  String get useEmbeddingRerank;

  /// No description provided for @knowledgeLlmEnhancementMode.
  ///
  /// In zh, this message translates to:
  /// **'LLM 增强模式（可选）'**
  String get knowledgeLlmEnhancementMode;

  /// No description provided for @knowledgeModeOff.
  ///
  /// In zh, this message translates to:
  /// **'关闭'**
  String get knowledgeModeOff;

  /// No description provided for @knowledgeModeRewrite.
  ///
  /// In zh, this message translates to:
  /// **'查询改写'**
  String get knowledgeModeRewrite;

  /// No description provided for @embeddingProvider.
  ///
  /// In zh, this message translates to:
  /// **'Embedding 提供商'**
  String get embeddingProvider;

  /// No description provided for @embeddingModel.
  ///
  /// In zh, this message translates to:
  /// **'Embedding 模型'**
  String get embeddingModel;

  /// No description provided for @noEmbeddingModelsInProvider.
  ///
  /// In zh, this message translates to:
  /// **'该提供商下没有可用的 embedding 模型'**
  String get noEmbeddingModelsInProvider;

  /// No description provided for @embeddingModelAutoDetectHint.
  ///
  /// In zh, this message translates to:
  /// **'仅展示名称中包含 \"embedding\" 的模型。'**
  String get embeddingModelAutoDetectHint;

  /// No description provided for @createBase.
  ///
  /// In zh, this message translates to:
  /// **'新建知识库'**
  String get createBase;

  /// No description provided for @importFiles.
  ///
  /// In zh, this message translates to:
  /// **'导入文件'**
  String get importFiles;

  /// No description provided for @deleteBase.
  ///
  /// In zh, this message translates to:
  /// **'删除知识库'**
  String get deleteBase;

  /// No description provided for @noKnowledgeBaseYetCreateOne.
  ///
  /// In zh, this message translates to:
  /// **'暂无知识库，请先新建。'**
  String get noKnowledgeBaseYetCreateOne;

  /// No description provided for @knowledgeActive.
  ///
  /// In zh, this message translates to:
  /// **'启用'**
  String get knowledgeActive;

  /// No description provided for @knowledgeDocsAndChunks.
  ///
  /// In zh, this message translates to:
  /// **'文档: {docs}  片段: {chunks}'**
  String knowledgeDocsAndChunks(int docs, int chunks);

  /// No description provided for @createKnowledgeBase.
  ///
  /// In zh, this message translates to:
  /// **'新建知识库'**
  String get createKnowledgeBase;

  /// No description provided for @knowledgeBaseName.
  ///
  /// In zh, this message translates to:
  /// **'知识库名称'**
  String get knowledgeBaseName;

  /// No description provided for @descriptionOptional.
  ///
  /// In zh, this message translates to:
  /// **'描述（可选）'**
  String get descriptionOptional;

  /// No description provided for @deleteKnowledgeBase.
  ///
  /// In zh, this message translates to:
  /// **'删除知识库'**
  String get deleteKnowledgeBase;

  /// No description provided for @deleteKnowledgeBaseConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确定删除该知识库及其所有索引片段吗？此操作不可撤销。'**
  String get deleteKnowledgeBaseConfirm;

  /// No description provided for @knowledgeFiles.
  ///
  /// In zh, this message translates to:
  /// **'知识库文件'**
  String get knowledgeFiles;

  /// No description provided for @importFinished.
  ///
  /// In zh, this message translates to:
  /// **'导入完成'**
  String get importFinished;

  /// No description provided for @knowledgeImportSummary.
  ///
  /// In zh, this message translates to:
  /// **'成功: {success}\n失败: {failed}'**
  String knowledgeImportSummary(int success, int failed);

  /// No description provided for @knowledgeEnabledWithActiveCount.
  ///
  /// In zh, this message translates to:
  /// **'已启用 • {count} 个激活'**
  String knowledgeEnabledWithActiveCount(int count);

  /// No description provided for @knowledgeGlobalFallbackHint.
  ///
  /// In zh, this message translates to:
  /// **'全局知识库仅在未选择助理时生效。'**
  String get knowledgeGlobalFallbackHint;

  /// No description provided for @knowledgeGlobalSelectionLabel.
  ///
  /// In zh, this message translates to:
  /// **'全局模式使用'**
  String get knowledgeGlobalSelectionLabel;

  /// No description provided for @knowledgeGlobalSelectionHint.
  ///
  /// In zh, this message translates to:
  /// **'仅在未选择助理时生效。'**
  String get knowledgeGlobalSelectionHint;

  /// No description provided for @knowledgeBaseEnabledLabel.
  ///
  /// In zh, this message translates to:
  /// **'知识库可用'**
  String get knowledgeBaseEnabledLabel;

  /// No description provided for @knowledgeBaseEnabledHint.
  ///
  /// In zh, this message translates to:
  /// **'关闭后该知识库将不参与任何检索。'**
  String get knowledgeBaseEnabledHint;

  /// No description provided for @clearContext.
  ///
  /// In zh, this message translates to:
  /// **'清空上下文'**
  String get clearContext;

  /// No description provided for @clearContextConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确定要清空当前对话的历史记录吗？此操作不可撤销。'**
  String get clearContextConfirm;

  /// No description provided for @streamEnabled.
  ///
  /// In zh, this message translates to:
  /// **'已开启流式传输'**
  String get streamEnabled;

  /// No description provided for @streamDisabled.
  ///
  /// In zh, this message translates to:
  /// **'已关闭流式传输'**
  String get streamDisabled;

  /// No description provided for @searchEnabled.
  ///
  /// In zh, this message translates to:
  /// **'已开启联网搜索'**
  String get searchEnabled;

  /// No description provided for @searchDisabled.
  ///
  /// In zh, this message translates to:
  /// **'已关闭联网搜索'**
  String get searchDisabled;

  /// No description provided for @desktopInputHint.
  ///
  /// In zh, this message translates to:
  /// **'输入消息（Enter 换行，Ctrl+Enter 发送，@ 模型，/ 预设）'**
  String get desktopInputHint;

  /// No description provided for @mobileInputHint.
  ///
  /// In zh, this message translates to:
  /// **'随便输入点什么吧'**
  String get mobileInputHint;

  /// No description provided for @greetingMessage.
  ///
  /// In zh, this message translates to:
  /// **'有什么可以帮您？'**
  String get greetingMessage;

  /// No description provided for @topics.
  ///
  /// In zh, this message translates to:
  /// **'话题分组'**
  String get topics;

  /// No description provided for @createTopic.
  ///
  /// In zh, this message translates to:
  /// **'新建分组'**
  String get createTopic;

  /// No description provided for @editTopic.
  ///
  /// In zh, this message translates to:
  /// **'编辑分组'**
  String get editTopic;

  /// No description provided for @deleteTopic.
  ///
  /// In zh, this message translates to:
  /// **'删除分组'**
  String get deleteTopic;

  /// No description provided for @deleteTopicConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确定要删除此分组吗？该分组下的会话将移至默认分组。'**
  String get deleteTopicConfirm;

  /// No description provided for @topicNamePlaceholder.
  ///
  /// In zh, this message translates to:
  /// **'分组名称'**
  String get topicNamePlaceholder;

  /// No description provided for @errorLoadingTopics.
  ///
  /// In zh, this message translates to:
  /// **'加载话题失败'**
  String get errorLoadingTopics;

  /// No description provided for @noGroups.
  ///
  /// In zh, this message translates to:
  /// **'暂无分组'**
  String get noGroups;

  /// No description provided for @allChats.
  ///
  /// In zh, this message translates to:
  /// **'所有'**
  String get allChats;

  /// No description provided for @requestConfig.
  ///
  /// In zh, this message translates to:
  /// **'请求配置'**
  String get requestConfig;

  /// No description provided for @thinkingConfig.
  ///
  /// In zh, this message translates to:
  /// **'思考配置'**
  String get thinkingConfig;

  /// No description provided for @enableThinking.
  ///
  /// In zh, this message translates to:
  /// **'启用思考'**
  String get enableThinking;

  /// No description provided for @thinkingBudget.
  ///
  /// In zh, this message translates to:
  /// **'思考预算'**
  String get thinkingBudget;

  /// No description provided for @thinkingBudgetHint.
  ///
  /// In zh, this message translates to:
  /// **'输入数字 (如 1024) 或级别 (如 low, high)'**
  String get thinkingBudgetHint;

  /// No description provided for @transmissionMode.
  ///
  /// In zh, this message translates to:
  /// **'思考传输模式'**
  String get transmissionMode;

  /// No description provided for @modeAuto.
  ///
  /// In zh, this message translates to:
  /// **'自动（按模型族）'**
  String get modeAuto;

  /// No description provided for @modeExtraBody.
  ///
  /// In zh, this message translates to:
  /// **'Extra Body (Google)'**
  String get modeExtraBody;

  /// No description provided for @modeReasoningEffort.
  ///
  /// In zh, this message translates to:
  /// **'Reasoning Effort (OpenAI)'**
  String get modeReasoningEffort;

  /// No description provided for @imageTransmissionMode.
  ///
  /// In zh, this message translates to:
  /// **'图片参数传输模式'**
  String get imageTransmissionMode;

  /// No description provided for @imageModeAuto.
  ///
  /// In zh, this message translates to:
  /// **'自动（按路由）'**
  String get imageModeAuto;

  /// No description provided for @imageModeOpenaiImageConfig.
  ///
  /// In zh, this message translates to:
  /// **'image_config（OpenAI）'**
  String get imageModeOpenaiImageConfig;

  /// No description provided for @imageModeGoogleExtraBody.
  ///
  /// In zh, this message translates to:
  /// **'extra_body.google（Gemini）'**
  String get imageModeGoogleExtraBody;

  /// No description provided for @imageIncludeThoughts.
  ///
  /// In zh, this message translates to:
  /// **'包含 Thoughts'**
  String get imageIncludeThoughts;

  /// No description provided for @imageIncludeThoughtsHint.
  ///
  /// In zh, this message translates to:
  /// **'控制 Gemini 3 图片模型是否返回 thought summary 和相关 thought signature 元数据。'**
  String get imageIncludeThoughtsHint;

  /// No description provided for @transportMode.
  ///
  /// In zh, this message translates to:
  /// **'传输模式'**
  String get transportMode;

  /// No description provided for @transportModeSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'按模型选择请求协议'**
  String get transportModeSubtitle;

  /// No description provided for @transportModeType.
  ///
  /// In zh, this message translates to:
  /// **'模式'**
  String get transportModeType;

  /// No description provided for @transportModeAuto.
  ///
  /// In zh, this message translates to:
  /// **'自动（按模型与服务商）'**
  String get transportModeAuto;

  /// No description provided for @transportModeOpenaiCompat.
  ///
  /// In zh, this message translates to:
  /// **'OpenAI 兼容'**
  String get transportModeOpenaiCompat;

  /// No description provided for @transportModeGeminiNative.
  ///
  /// In zh, this message translates to:
  /// **'Gemini 原生'**
  String get transportModeGeminiNative;

  /// No description provided for @geminiNativeTools.
  ///
  /// In zh, this message translates to:
  /// **'Gemini 原生工具'**
  String get geminiNativeTools;

  /// No description provided for @geminiNativeToolsSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'官方内置工具'**
  String get geminiNativeToolsSubtitle;

  /// No description provided for @geminiNativeGoogleSearch.
  ///
  /// In zh, this message translates to:
  /// **'Google 搜索'**
  String get geminiNativeGoogleSearch;

  /// No description provided for @geminiNativeUrlContext.
  ///
  /// In zh, this message translates to:
  /// **'URL 上下文'**
  String get geminiNativeUrlContext;

  /// No description provided for @geminiNativeCodeExecution.
  ///
  /// In zh, this message translates to:
  /// **'代码执行'**
  String get geminiNativeCodeExecution;

  /// No description provided for @geminiNativeSearchDisablesLegacySearch.
  ///
  /// In zh, this message translates to:
  /// **'启用 Google 搜索后，该模型会禁用 Aurora 旧版联网搜索流程。'**
  String get geminiNativeSearchDisablesLegacySearch;

  /// No description provided for @providers.
  ///
  /// In zh, this message translates to:
  /// **'服务商'**
  String get providers;

  /// No description provided for @promptPresets.
  ///
  /// In zh, this message translates to:
  /// **'Prompt 预设'**
  String get promptPresets;

  /// No description provided for @defaultPreset.
  ///
  /// In zh, this message translates to:
  /// **'默认'**
  String get defaultPreset;

  /// No description provided for @newPreset.
  ///
  /// In zh, this message translates to:
  /// **'新建自定义预设'**
  String get newPreset;

  /// No description provided for @editPreset.
  ///
  /// In zh, this message translates to:
  /// **'编辑预设'**
  String get editPreset;

  /// No description provided for @managePresets.
  ///
  /// In zh, this message translates to:
  /// **'预设管理'**
  String get managePresets;

  /// No description provided for @presetName.
  ///
  /// In zh, this message translates to:
  /// **'预设名称'**
  String get presetName;

  /// No description provided for @presetDescription.
  ///
  /// In zh, this message translates to:
  /// **'描述 (可选)'**
  String get presetDescription;

  /// No description provided for @systemPrompt.
  ///
  /// In zh, this message translates to:
  /// **'系统提示词'**
  String get systemPrompt;

  /// No description provided for @savePreset.
  ///
  /// In zh, this message translates to:
  /// **'保存预设'**
  String get savePreset;

  /// No description provided for @selectPresetHint.
  ///
  /// In zh, this message translates to:
  /// **'选择左侧预设进行编辑，或新建预设。'**
  String get selectPresetHint;

  /// No description provided for @presetNamePlaceholder.
  ///
  /// In zh, this message translates to:
  /// **'例如：Python 专家'**
  String get presetNamePlaceholder;

  /// No description provided for @presetDescriptionPlaceholder.
  ///
  /// In zh, this message translates to:
  /// **'可选描述...'**
  String get presetDescriptionPlaceholder;

  /// No description provided for @systemPromptPlaceholder.
  ///
  /// In zh, this message translates to:
  /// **'在此输入系统提示词...'**
  String get systemPromptPlaceholder;

  /// No description provided for @noPresets.
  ///
  /// In zh, this message translates to:
  /// **'暂无预设'**
  String get noPresets;

  /// No description provided for @deletePreset.
  ///
  /// In zh, this message translates to:
  /// **'删除预设'**
  String get deletePreset;

  /// No description provided for @deletePresetConfirmation.
  ///
  /// In zh, this message translates to:
  /// **'确定要删除预设 \"{name}\" 吗？'**
  String deletePresetConfirmation(String name);

  /// No description provided for @fillRequiredFields.
  ///
  /// In zh, this message translates to:
  /// **'请填写所有必填字段'**
  String get fillRequiredFields;

  /// No description provided for @callTrend.
  ///
  /// In zh, this message translates to:
  /// **'调用趋势 (最近30天)'**
  String get callTrend;

  /// No description provided for @errorDistribution.
  ///
  /// In zh, this message translates to:
  /// **'错误分布'**
  String get errorDistribution;

  /// No description provided for @errorTimeout.
  ///
  /// In zh, this message translates to:
  /// **'超时'**
  String get errorTimeout;

  /// No description provided for @errorNetwork.
  ///
  /// In zh, this message translates to:
  /// **'网络错误'**
  String get errorNetwork;

  /// No description provided for @errorBadRequest.
  ///
  /// In zh, this message translates to:
  /// **'请求错误 (400)'**
  String get errorBadRequest;

  /// No description provided for @errorUnauthorized.
  ///
  /// In zh, this message translates to:
  /// **'鉴权失败 (401)'**
  String get errorUnauthorized;

  /// No description provided for @errorServerError.
  ///
  /// In zh, this message translates to:
  /// **'服务器错误 (5XX)'**
  String get errorServerError;

  /// No description provided for @errorRateLimit.
  ///
  /// In zh, this message translates to:
  /// **'限流 (429)'**
  String get errorRateLimit;

  /// No description provided for @errorUnknown.
  ///
  /// In zh, this message translates to:
  /// **'其他错误'**
  String get errorUnknown;

  /// No description provided for @bgDefault.
  ///
  /// In zh, this message translates to:
  /// **'默认'**
  String get bgDefault;

  /// No description provided for @bgPureBlack.
  ///
  /// In zh, this message translates to:
  /// **'纯黑'**
  String get bgPureBlack;

  /// No description provided for @bgWarm.
  ///
  /// In zh, this message translates to:
  /// **'暖色'**
  String get bgWarm;

  /// No description provided for @bgCool.
  ///
  /// In zh, this message translates to:
  /// **'冷色'**
  String get bgCool;

  /// No description provided for @bgRose.
  ///
  /// In zh, this message translates to:
  /// **'玫瑰'**
  String get bgRose;

  /// No description provided for @bgLavender.
  ///
  /// In zh, this message translates to:
  /// **'薰衣草'**
  String get bgLavender;

  /// No description provided for @bgMint.
  ///
  /// In zh, this message translates to:
  /// **'薄荷'**
  String get bgMint;

  /// No description provided for @bgSky.
  ///
  /// In zh, this message translates to:
  /// **'天空'**
  String get bgSky;

  /// No description provided for @bgGray.
  ///
  /// In zh, this message translates to:
  /// **'高级灰'**
  String get bgGray;

  /// No description provided for @bgSunset.
  ///
  /// In zh, this message translates to:
  /// **'日落'**
  String get bgSunset;

  /// No description provided for @bgOcean.
  ///
  /// In zh, this message translates to:
  /// **'海洋'**
  String get bgOcean;

  /// No description provided for @bgForest.
  ///
  /// In zh, this message translates to:
  /// **'森林'**
  String get bgForest;

  /// No description provided for @bgDream.
  ///
  /// In zh, this message translates to:
  /// **'梦境'**
  String get bgDream;

  /// No description provided for @bgAurora.
  ///
  /// In zh, this message translates to:
  /// **'极光'**
  String get bgAurora;

  /// No description provided for @bgVolcano.
  ///
  /// In zh, this message translates to:
  /// **'火山'**
  String get bgVolcano;

  /// No description provided for @bgMidnight.
  ///
  /// In zh, this message translates to:
  /// **'午夜'**
  String get bgMidnight;

  /// No description provided for @bgDawn.
  ///
  /// In zh, this message translates to:
  /// **'晨曦'**
  String get bgDawn;

  /// No description provided for @bgNeon.
  ///
  /// In zh, this message translates to:
  /// **'霓虹'**
  String get bgNeon;

  /// No description provided for @bgBlossom.
  ///
  /// In zh, this message translates to:
  /// **'樱花'**
  String get bgBlossom;

  /// No description provided for @themeMode.
  ///
  /// In zh, this message translates to:
  /// **'主题模式'**
  String get themeMode;

  /// No description provided for @themeLight.
  ///
  /// In zh, this message translates to:
  /// **'浅色'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In zh, this message translates to:
  /// **'深色'**
  String get themeDark;

  /// No description provided for @themeSystem.
  ///
  /// In zh, this message translates to:
  /// **'跟随系统'**
  String get themeSystem;

  /// No description provided for @accentColor.
  ///
  /// In zh, this message translates to:
  /// **'强调色'**
  String get accentColor;

  /// No description provided for @themeCustom.
  ///
  /// In zh, this message translates to:
  /// **'自定义'**
  String get themeCustom;

  /// No description provided for @customThemeDescription.
  ///
  /// In zh, this message translates to:
  /// **'允许设置自定义背景图片、亮度和模糊度'**
  String get customThemeDescription;

  /// No description provided for @backgroundStyle.
  ///
  /// In zh, this message translates to:
  /// **'背景风格'**
  String get backgroundStyle;

  /// No description provided for @renameSession.
  ///
  /// In zh, this message translates to:
  /// **'重命名'**
  String get renameSession;

  /// No description provided for @renameSessionHint.
  ///
  /// In zh, this message translates to:
  /// **'输入新名称'**
  String get renameSessionHint;

  /// No description provided for @providerColor.
  ///
  /// In zh, this message translates to:
  /// **'颜色 (Hex)'**
  String get providerColor;

  /// No description provided for @apiKeyPlaceholder.
  ///
  /// In zh, this message translates to:
  /// **'sk-xxxxxxxx'**
  String get apiKeyPlaceholder;

  /// No description provided for @baseUrlPlaceholder.
  ///
  /// In zh, this message translates to:
  /// **'https://api.openai.com/v1'**
  String get baseUrlPlaceholder;

  /// No description provided for @apiBaseUrl.
  ///
  /// In zh, this message translates to:
  /// **'API Base URL'**
  String get apiBaseUrl;

  /// No description provided for @providerProtocol.
  ///
  /// In zh, this message translates to:
  /// **'Provider 协议'**
  String get providerProtocol;

  /// No description provided for @providerProtocolOpenaiCompatible.
  ///
  /// In zh, this message translates to:
  /// **'OpenAI 兼容'**
  String get providerProtocolOpenaiCompatible;

  /// No description provided for @providerProtocolGemini.
  ///
  /// In zh, this message translates to:
  /// **'Gemini'**
  String get providerProtocolGemini;

  /// No description provided for @providerProtocolGeminiOpenai.
  ///
  /// In zh, this message translates to:
  /// **'Gemini OpenAI'**
  String get providerProtocolGeminiOpenai;

  /// No description provided for @providerProtocolGeminiNative.
  ///
  /// In zh, this message translates to:
  /// **'Gemini 原生'**
  String get providerProtocolGeminiNative;

  /// No description provided for @providerProtocolAnthropic.
  ///
  /// In zh, this message translates to:
  /// **'Anthropic'**
  String get providerProtocolAnthropic;

  /// No description provided for @apiKeys.
  ///
  /// In zh, this message translates to:
  /// **'API Keys'**
  String get apiKeys;

  /// No description provided for @apiKeysCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 个 Key'**
  String apiKeysCount(int count);

  /// No description provided for @addApiKey.
  ///
  /// In zh, this message translates to:
  /// **'添加 Key'**
  String get addApiKey;

  /// No description provided for @autoRotateKeys.
  ///
  /// In zh, this message translates to:
  /// **'自动轮询'**
  String get autoRotateKeys;

  /// No description provided for @editApiKey.
  ///
  /// In zh, this message translates to:
  /// **'编辑 API Key'**
  String get editApiKey;

  /// No description provided for @fontSize.
  ///
  /// In zh, this message translates to:
  /// **'字体大小'**
  String get fontSize;

  /// No description provided for @fontSizeHint.
  ///
  /// In zh, this message translates to:
  /// **'调整全局文字显示大小'**
  String get fontSizeHint;

  /// No description provided for @backgroundImage.
  ///
  /// In zh, this message translates to:
  /// **'背景图片'**
  String get backgroundImage;

  /// No description provided for @backgroundBlur.
  ///
  /// In zh, this message translates to:
  /// **'背景模糊'**
  String get backgroundBlur;

  /// No description provided for @backgroundBrightness.
  ///
  /// In zh, this message translates to:
  /// **'背景亮度'**
  String get backgroundBrightness;

  /// No description provided for @selectBackgroundImage.
  ///
  /// In zh, this message translates to:
  /// **'选择背景图片'**
  String get selectBackgroundImage;

  /// No description provided for @clearBackgroundImage.
  ///
  /// In zh, this message translates to:
  /// **'清除背景图片'**
  String get clearBackgroundImage;

  /// No description provided for @cropImage.
  ///
  /// In zh, this message translates to:
  /// **'裁剪图片'**
  String get cropImage;

  /// No description provided for @generationConfig.
  ///
  /// In zh, this message translates to:
  /// **'生成配置'**
  String get generationConfig;

  /// No description provided for @customParams.
  ///
  /// In zh, this message translates to:
  /// **'自定义参数'**
  String get customParams;

  /// No description provided for @temperature.
  ///
  /// In zh, this message translates to:
  /// **'温度'**
  String get temperature;

  /// No description provided for @temperatureHint.
  ///
  /// In zh, this message translates to:
  /// **'0.0 - 2.0，越低越聚焦'**
  String get temperatureHint;

  /// No description provided for @maxTokens.
  ///
  /// In zh, this message translates to:
  /// **'最大Token数'**
  String get maxTokens;

  /// No description provided for @maxTokensHint.
  ///
  /// In zh, this message translates to:
  /// **'最大输出 Token 数（如 4096）'**
  String get maxTokensHint;

  /// No description provided for @contextLength.
  ///
  /// In zh, this message translates to:
  /// **'上下文长度'**
  String get contextLength;

  /// No description provided for @contextLengthHint.
  ///
  /// In zh, this message translates to:
  /// **'上下文中包含的消息数量'**
  String get contextLengthHint;

  /// No description provided for @studioDescription.
  ///
  /// In zh, this message translates to:
  /// **'在这里配置和编排你的智能助手'**
  String get studioDescription;

  /// No description provided for @cloudSync.
  ///
  /// In zh, this message translates to:
  /// **'数据云同步'**
  String get cloudSync;

  /// No description provided for @webdavConfig.
  ///
  /// In zh, this message translates to:
  /// **'WebDAV 配置'**
  String get webdavConfig;

  /// No description provided for @webdavUrl.
  ///
  /// In zh, this message translates to:
  /// **'WebDAV 地址 (URL)'**
  String get webdavUrl;

  /// No description provided for @webdavUrlHint.
  ///
  /// In zh, this message translates to:
  /// **'https://dav.jianguoyun.com/dav/'**
  String get webdavUrlHint;

  /// No description provided for @username.
  ///
  /// In zh, this message translates to:
  /// **'用户名'**
  String get username;

  /// No description provided for @usernameHint.
  ///
  /// In zh, this message translates to:
  /// **'email@example.com'**
  String get usernameHint;

  /// No description provided for @passwordOrToken.
  ///
  /// In zh, this message translates to:
  /// **'密码 / 应用授权码'**
  String get passwordOrToken;

  /// No description provided for @testConnection.
  ///
  /// In zh, this message translates to:
  /// **'连接'**
  String get testConnection;

  /// No description provided for @backupNow.
  ///
  /// In zh, this message translates to:
  /// **'备份'**
  String get backupNow;

  /// No description provided for @cloudBackupList.
  ///
  /// In zh, this message translates to:
  /// **'云端备份列表'**
  String get cloudBackupList;

  /// No description provided for @noBackupsOrNotConnected.
  ///
  /// In zh, this message translates to:
  /// **'暂无备份或未连接'**
  String get noBackupsOrNotConnected;

  /// No description provided for @restore.
  ///
  /// In zh, this message translates to:
  /// **'恢复'**
  String get restore;

  /// No description provided for @confirmRestore.
  ///
  /// In zh, this message translates to:
  /// **'确认恢复?'**
  String get confirmRestore;

  /// No description provided for @restoreWarning.
  ///
  /// In zh, this message translates to:
  /// **'恢复操作将尝试合并云端数据到本地。如果存在冲突可能会更新本地数据。建议先备份当前数据。'**
  String get restoreWarning;

  /// No description provided for @confirmRestoreButton.
  ///
  /// In zh, this message translates to:
  /// **'确定恢复'**
  String get confirmRestoreButton;

  /// No description provided for @deleteBackup.
  ///
  /// In zh, this message translates to:
  /// **'删除备份'**
  String get deleteBackup;

  /// No description provided for @deleteBackupConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确定删除云端备份“{name}”吗？此操作无法撤销。'**
  String deleteBackupConfirm(Object name);

  /// No description provided for @connectionSuccess.
  ///
  /// In zh, this message translates to:
  /// **'连接成功'**
  String get connectionSuccess;

  /// No description provided for @connectionFailed.
  ///
  /// In zh, this message translates to:
  /// **'连接失败: 请检查配置'**
  String get connectionFailed;

  /// No description provided for @connectionError.
  ///
  /// In zh, this message translates to:
  /// **'连接异常'**
  String get connectionError;

  /// No description provided for @backupSuccess.
  ///
  /// In zh, this message translates to:
  /// **'备份上传成功'**
  String get backupSuccess;

  /// No description provided for @backupFailed.
  ///
  /// In zh, this message translates to:
  /// **'备份失败'**
  String get backupFailed;

  /// No description provided for @restoreSuccess.
  ///
  /// In zh, this message translates to:
  /// **'数据恢复成功'**
  String get restoreSuccess;

  /// No description provided for @restoreFailed.
  ///
  /// In zh, this message translates to:
  /// **'恢复失败'**
  String get restoreFailed;

  /// No description provided for @deleteBackupSuccess.
  ///
  /// In zh, this message translates to:
  /// **'云端备份删除成功'**
  String get deleteBackupSuccess;

  /// No description provided for @deleteBackupFailed.
  ///
  /// In zh, this message translates to:
  /// **'云端备份删除失败'**
  String get deleteBackupFailed;

  /// No description provided for @fetchBackupListFailed.
  ///
  /// In zh, this message translates to:
  /// **'获取备份列表失败'**
  String get fetchBackupListFailed;

  /// No description provided for @exportSuccess.
  ///
  /// In zh, this message translates to:
  /// **'导出成功'**
  String get exportSuccess;

  /// No description provided for @exportFailed.
  ///
  /// In zh, this message translates to:
  /// **'导出失败'**
  String get exportFailed;

  /// No description provided for @importSuccess.
  ///
  /// In zh, this message translates to:
  /// **'导入成功'**
  String get importSuccess;

  /// No description provided for @importFailed.
  ///
  /// In zh, this message translates to:
  /// **'导入失败'**
  String get importFailed;

  /// No description provided for @clearDataConfirmTitle.
  ///
  /// In zh, this message translates to:
  /// **'确认清空所有数据?'**
  String get clearDataConfirmTitle;

  /// No description provided for @clearDataConfirmContent.
  ///
  /// In zh, this message translates to:
  /// **'此操作将永久删除所有会话、消息和话题数据，且无法撤销。建议先导出备份。'**
  String get clearDataConfirmContent;

  /// No description provided for @clearDataSuccess.
  ///
  /// In zh, this message translates to:
  /// **'数据已清空'**
  String get clearDataSuccess;

  /// No description provided for @clearDataFailed.
  ///
  /// In zh, this message translates to:
  /// **'清空数据失败'**
  String get clearDataFailed;

  /// No description provided for @novelWritingDescription.
  ///
  /// In zh, this message translates to:
  /// **'配置写作、审查、大纲模型'**
  String get novelWritingDescription;

  /// No description provided for @schedulePlanning.
  ///
  /// In zh, this message translates to:
  /// **'日程规划'**
  String get schedulePlanning;

  /// No description provided for @schedulePlanningDescription.
  ///
  /// In zh, this message translates to:
  /// **'规划和管理你的创作日程'**
  String get schedulePlanningDescription;

  /// No description provided for @imageManagement.
  ///
  /// In zh, this message translates to:
  /// **'图片管理'**
  String get imageManagement;

  /// No description provided for @imageManagementDescription.
  ///
  /// In zh, this message translates to:
  /// **'整理和管理项目图片素材'**
  String get imageManagementDescription;

  /// No description provided for @comingSoon.
  ///
  /// In zh, this message translates to:
  /// **'即将推出'**
  String get comingSoon;

  /// No description provided for @generating.
  ///
  /// In zh, this message translates to:
  /// **'生成中...'**
  String get generating;

  /// No description provided for @branch.
  ///
  /// In zh, this message translates to:
  /// **'分支'**
  String get branch;

  /// No description provided for @trayShow.
  ///
  /// In zh, this message translates to:
  /// **'显示程序'**
  String get trayShow;

  /// No description provided for @trayExit.
  ///
  /// In zh, this message translates to:
  /// **'退出程序'**
  String get trayExit;

  /// No description provided for @confirmClose.
  ///
  /// In zh, this message translates to:
  /// **'确认关闭'**
  String get confirmClose;

  /// No description provided for @minimizeToTray.
  ///
  /// In zh, this message translates to:
  /// **'是否最小化到系统托盘？'**
  String get minimizeToTray;

  /// No description provided for @minimize.
  ///
  /// In zh, this message translates to:
  /// **'最小化'**
  String get minimize;

  /// No description provided for @exit.
  ///
  /// In zh, this message translates to:
  /// **'退出'**
  String get exit;

  /// No description provided for @rememberChoice.
  ///
  /// In zh, this message translates to:
  /// **'记住我的选择'**
  String get rememberChoice;

  /// No description provided for @closeBehavior.
  ///
  /// In zh, this message translates to:
  /// **'关闭行为'**
  String get closeBehavior;

  /// No description provided for @askEveryTime.
  ///
  /// In zh, this message translates to:
  /// **'每次询问'**
  String get askEveryTime;

  /// No description provided for @minimizeToTrayOption.
  ///
  /// In zh, this message translates to:
  /// **'最小化到托盘'**
  String get minimizeToTrayOption;

  /// No description provided for @exitApplicationOption.
  ///
  /// In zh, this message translates to:
  /// **'直接退出程序'**
  String get exitApplicationOption;

  /// No description provided for @novelPreset.
  ///
  /// In zh, this message translates to:
  /// **'预设'**
  String get novelPreset;

  /// No description provided for @selectPreset.
  ///
  /// In zh, this message translates to:
  /// **'选择预设'**
  String get selectPreset;

  /// No description provided for @noCustomPresets.
  ///
  /// In zh, this message translates to:
  /// **'暂无自定义预设'**
  String get noCustomPresets;

  /// No description provided for @systemDefault.
  ///
  /// In zh, this message translates to:
  /// **'系统默认'**
  String get systemDefault;

  /// No description provided for @systemDefaultRestored.
  ///
  /// In zh, this message translates to:
  /// **'已恢复系统默认预设'**
  String get systemDefaultRestored;

  /// No description provided for @restoreSystemDefaultPromptHint.
  ///
  /// In zh, this message translates to:
  /// **'将提示词恢复为系统默认预设'**
  String get restoreSystemDefaultPromptHint;

  /// No description provided for @presetLoaded.
  ///
  /// In zh, this message translates to:
  /// **'已加载预设: {name}'**
  String presetLoaded(String name);

  /// No description provided for @newNovelPreset.
  ///
  /// In zh, this message translates to:
  /// **'新建预设'**
  String get newNovelPreset;

  /// No description provided for @savePresetHint.
  ///
  /// In zh, this message translates to:
  /// **'将保存当前所有角色的提示词配置。'**
  String get savePresetHint;

  /// No description provided for @presetSaved.
  ///
  /// In zh, this message translates to:
  /// **'预设 \"{name}\" 已保存'**
  String presetSaved(String name);

  /// No description provided for @outline.
  ///
  /// In zh, this message translates to:
  /// **'大纲'**
  String get outline;

  /// No description provided for @outlineModel.
  ///
  /// In zh, this message translates to:
  /// **'大纲模型'**
  String get outlineModel;

  /// No description provided for @savePresetOverrideHint.
  ///
  /// In zh, this message translates to:
  /// **'保存当前配置覆盖选中的预设'**
  String get savePresetOverrideHint;

  /// No description provided for @selectiveBackup.
  ///
  /// In zh, this message translates to:
  /// **'可选备份'**
  String get selectiveBackup;

  /// No description provided for @backupChatHistory.
  ///
  /// In zh, this message translates to:
  /// **'聊天记录'**
  String get backupChatHistory;

  /// No description provided for @backupProviderConfigs.
  ///
  /// In zh, this message translates to:
  /// **'模型供应商配置'**
  String get backupProviderConfigs;

  /// No description provided for @backupStudioContent.
  ///
  /// In zh, this message translates to:
  /// **'Studio 内容'**
  String get backupStudioContent;

  /// No description provided for @backupAppSettings.
  ///
  /// In zh, this message translates to:
  /// **'应用设置'**
  String get backupAppSettings;

  /// No description provided for @backupAssistants.
  ///
  /// In zh, this message translates to:
  /// **'助手与记忆'**
  String get backupAssistants;

  /// No description provided for @backupKnowledgeBases.
  ///
  /// In zh, this message translates to:
  /// **'知识库'**
  String get backupKnowledgeBases;

  /// No description provided for @backupUsageStats.
  ///
  /// In zh, this message translates to:
  /// **'使用统计'**
  String get backupUsageStats;

  /// No description provided for @noOptionsSelected.
  ///
  /// In zh, this message translates to:
  /// **'请至少选择一项进行备份'**
  String get noOptionsSelected;

  /// No description provided for @pressAgainToExit.
  ///
  /// In zh, this message translates to:
  /// **'再按一次退出应用'**
  String get pressAgainToExit;

  /// No description provided for @pleaseConfigureModel.
  ///
  /// In zh, this message translates to:
  /// **'请先在设置中配置模型'**
  String get pleaseConfigureModel;

  /// No description provided for @version.
  ///
  /// In zh, this message translates to:
  /// **'版本'**
  String get version;

  /// No description provided for @assistantSystem.
  ///
  /// In zh, this message translates to:
  /// **'助理'**
  String get assistantSystem;

  /// No description provided for @imagePayload.
  ///
  /// In zh, this message translates to:
  /// **'图片参数'**
  String get imagePayload;

  /// No description provided for @aspectRatio.
  ///
  /// In zh, this message translates to:
  /// **'宽高比'**
  String get aspectRatio;

  /// No description provided for @imageSize.
  ///
  /// In zh, this message translates to:
  /// **'图片分辨率'**
  String get imageSize;

  /// No description provided for @auto.
  ///
  /// In zh, this message translates to:
  /// **'自动'**
  String get auto;

  /// No description provided for @assistantBasicConfig.
  ///
  /// In zh, this message translates to:
  /// **'基本配置'**
  String get assistantBasicConfig;

  /// No description provided for @assistantName.
  ///
  /// In zh, this message translates to:
  /// **'名称'**
  String get assistantName;

  /// No description provided for @assistantDescription.
  ///
  /// In zh, this message translates to:
  /// **'描述'**
  String get assistantDescription;

  /// No description provided for @assistantCoreSettings.
  ///
  /// In zh, this message translates to:
  /// **'核心设定'**
  String get assistantCoreSettings;

  /// No description provided for @assistantCapabilities.
  ///
  /// In zh, this message translates to:
  /// **'能力配置'**
  String get assistantCapabilities;

  /// No description provided for @assistantSkillManagement.
  ///
  /// In zh, this message translates to:
  /// **'技能管理'**
  String get assistantSkillManagement;

  /// No description provided for @assistantSkillEnabledCount.
  ///
  /// In zh, this message translates to:
  /// **'已启用 {count} 个技能'**
  String assistantSkillEnabledCount(int count);

  /// No description provided for @assistantLongTermMemory.
  ///
  /// In zh, this message translates to:
  /// **'长期记忆'**
  String get assistantLongTermMemory;

  /// No description provided for @assistantMemoryConsolidationModel.
  ///
  /// In zh, this message translates to:
  /// **'记忆整理模型'**
  String get assistantMemoryConsolidationModel;

  /// No description provided for @assistantMemoryFollowCurrentChatModel.
  ///
  /// In zh, this message translates to:
  /// **'跟随当前对话模型'**
  String get assistantMemoryFollowCurrentChatModel;

  /// No description provided for @assistantMemoryGlobalDefaults.
  ///
  /// In zh, this message translates to:
  /// **'记忆配置'**
  String get assistantMemoryGlobalDefaults;

  /// No description provided for @assistantMemoryMinNewUserTurns.
  ///
  /// In zh, this message translates to:
  /// **'触发整理前最少新增用户轮次'**
  String get assistantMemoryMinNewUserTurns;

  /// No description provided for @assistantMemoryIdleSecondsBeforeConsolidation.
  ///
  /// In zh, this message translates to:
  /// **'触发整理前空闲秒数'**
  String get assistantMemoryIdleSecondsBeforeConsolidation;

  /// No description provided for @assistantMemoryMaxBufferedMessages.
  ///
  /// In zh, this message translates to:
  /// **'触发整理前最大缓冲消息数'**
  String get assistantMemoryMaxBufferedMessages;

  /// No description provided for @assistantMemoryMaxRunsPerDay.
  ///
  /// In zh, this message translates to:
  /// **'每日最多整理次数'**
  String get assistantMemoryMaxRunsPerDay;

  /// No description provided for @assistantMemoryContextWindowSize.
  ///
  /// In zh, this message translates to:
  /// **'上下文窗口大小（K 条消息）'**
  String get assistantMemoryContextWindowSize;

  /// No description provided for @assistantAdvancedSettings.
  ///
  /// In zh, this message translates to:
  /// **'高级设置'**
  String get assistantAdvancedSettings;

  /// No description provided for @assistantSelectOrCreateHint.
  ///
  /// In zh, this message translates to:
  /// **'选择或创建一个助理开始配置'**
  String get assistantSelectOrCreateHint;

  /// No description provided for @assistantKnowledgeBindingHint.
  ///
  /// In zh, this message translates to:
  /// **'选择此助理时，仅使用这里勾选的知识库。'**
  String get assistantKnowledgeBindingHint;

  /// No description provided for @assistantAvailableSkillsTitle.
  ///
  /// In zh, this message translates to:
  /// **'可用技能'**
  String get assistantAvailableSkillsTitle;

  /// No description provided for @assistantNoSkillsAvailable.
  ///
  /// In zh, this message translates to:
  /// **'暂无可用技能'**
  String get assistantNoSkillsAvailable;

  /// No description provided for @assistantDeleteTitle.
  ///
  /// In zh, this message translates to:
  /// **'确认删除助理'**
  String get assistantDeleteTitle;

  /// No description provided for @assistantDeleteConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确认要删除助理 \"{name}\" 吗？此操作无法撤销。'**
  String assistantDeleteConfirm(String name);

  /// No description provided for @defaultAssistant.
  ///
  /// In zh, this message translates to:
  /// **'默认'**
  String get defaultAssistant;

  /// No description provided for @noSpecificAssistant.
  ///
  /// In zh, this message translates to:
  /// **'不使用特定助理'**
  String get noSpecificAssistant;

  /// No description provided for @noAssistantDescription.
  ///
  /// In zh, this message translates to:
  /// **'没有描述'**
  String get noAssistantDescription;

  /// No description provided for @newAssistant.
  ///
  /// In zh, this message translates to:
  /// **'新助理'**
  String get newAssistant;

  /// No description provided for @lightMode.
  ///
  /// In zh, this message translates to:
  /// **'浅色模式'**
  String get lightMode;

  /// No description provided for @darkMode.
  ///
  /// In zh, this message translates to:
  /// **'深色模式'**
  String get darkMode;

  /// No description provided for @followSystem.
  ///
  /// In zh, this message translates to:
  /// **'跟随系统'**
  String get followSystem;

  /// No description provided for @switchedToTheme.
  ///
  /// In zh, this message translates to:
  /// **'已切换到{label}'**
  String switchedToTheme(String label);

  /// No description provided for @appTagline.
  ///
  /// In zh, this message translates to:
  /// **'一款优雅的跨平台 AI 对话助手'**
  String get appTagline;

  /// No description provided for @back.
  ///
  /// In zh, this message translates to:
  /// **'返回'**
  String get back;

  /// No description provided for @rotate.
  ///
  /// In zh, this message translates to:
  /// **'旋转'**
  String get rotate;

  /// No description provided for @translationPromptIntro.
  ///
  /// In zh, this message translates to:
  /// **'你是一位精通多国语言的专业翻译专家。请将以下{sourceLanguage}文本翻译成{targetLanguage}。'**
  String translationPromptIntro(String sourceLanguage, String targetLanguage);

  /// No description provided for @translationPromptIntroAuto.
  ///
  /// In zh, this message translates to:
  /// **'你是一位精通多国语言的专业翻译专家。请将以下文本翻译成{targetLanguage}。'**
  String translationPromptIntroAuto(String targetLanguage);

  /// No description provided for @translationPromptRequirements.
  ///
  /// In zh, this message translates to:
  /// **'要求：'**
  String get translationPromptRequirements;

  /// No description provided for @translationPromptRequirement1.
  ///
  /// In zh, this message translates to:
  /// **'1. 翻译准确、地道，符合目标语言的表达习惯。'**
  String get translationPromptRequirement1;

  /// No description provided for @translationPromptRequirement2.
  ///
  /// In zh, this message translates to:
  /// **'2. 严格保留原文的换行格式和段落结构，不要合并段落。'**
  String get translationPromptRequirement2;

  /// No description provided for @translationPromptRequirement3.
  ///
  /// In zh, this message translates to:
  /// **'3. 只输出翻译后的内容，不要包含任何解释、前言或后缀。'**
  String get translationPromptRequirement3;

  /// No description provided for @translationPromptSourceText.
  ///
  /// In zh, this message translates to:
  /// **'原文内容：'**
  String get translationPromptSourceText;

  /// No description provided for @cleanerStatusAnalyzing.
  ///
  /// In zh, this message translates to:
  /// **'分析中'**
  String get cleanerStatusAnalyzing;

  /// No description provided for @cleanerStatusReady.
  ///
  /// In zh, this message translates to:
  /// **'待命'**
  String get cleanerStatusReady;

  /// No description provided for @cleanerTitle.
  ///
  /// In zh, this message translates to:
  /// **'智能清理'**
  String get cleanerTitle;

  /// No description provided for @cleanerHeaderSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'规则扫描 + AI 建议 + 策略护栏（全程可中止与继续）'**
  String get cleanerHeaderSubtitle;

  /// No description provided for @cleanerRuleAiPolicyTitle.
  ///
  /// In zh, this message translates to:
  /// **'规则扫描 + AI 建议 + 策略护栏'**
  String get cleanerRuleAiPolicyTitle;

  /// No description provided for @cleanerRuleAiPolicySubtitle.
  ///
  /// In zh, this message translates to:
  /// **'先做目录画像，再由 AI 选择需要深度扫描的目录；可额外添加目录。'**
  String get cleanerRuleAiPolicySubtitle;

  /// No description provided for @cleanerScanSetupTitle.
  ///
  /// In zh, this message translates to:
  /// **'扫描配置'**
  String get cleanerScanSetupTitle;

  /// No description provided for @cleanerExecutionModelDefaultChat.
  ///
  /// In zh, this message translates to:
  /// **'默认（跟随聊天模型）'**
  String get cleanerExecutionModelDefaultChat;

  /// No description provided for @cleanerDefaultUseChatModel.
  ///
  /// In zh, this message translates to:
  /// **'默认会使用聊天当前模型。'**
  String get cleanerDefaultUseChatModel;

  /// No description provided for @cleanerAddExtraFolder.
  ///
  /// In zh, this message translates to:
  /// **'添加额外目录'**
  String get cleanerAddExtraFolder;

  /// No description provided for @cleanerClearFolders.
  ///
  /// In zh, this message translates to:
  /// **'清空目录'**
  String get cleanerClearFolders;

  /// No description provided for @cleanerDetectDuplicates.
  ///
  /// In zh, this message translates to:
  /// **'启用重复文件检测'**
  String get cleanerDetectDuplicates;

  /// No description provided for @cleanerIncludeReviewOnDelete.
  ///
  /// In zh, this message translates to:
  /// **'按建议删除时包含“需复核”'**
  String get cleanerIncludeReviewOnDelete;

  /// No description provided for @cleanerActionsTitle.
  ///
  /// In zh, this message translates to:
  /// **'执行操作'**
  String get cleanerActionsTitle;

  /// No description provided for @cleanerActionsSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'分析支持中止与继续；删除需手动触发。'**
  String get cleanerActionsSubtitle;

  /// No description provided for @cleanerStartAnalyze.
  ///
  /// In zh, this message translates to:
  /// **'开始分析'**
  String get cleanerStartAnalyze;

  /// No description provided for @cleanerStopping.
  ///
  /// In zh, this message translates to:
  /// **'中止中…'**
  String get cleanerStopping;

  /// No description provided for @cleanerStop.
  ///
  /// In zh, this message translates to:
  /// **'中止'**
  String get cleanerStop;

  /// No description provided for @cleanerContinue.
  ///
  /// In zh, this message translates to:
  /// **'继续'**
  String get cleanerContinue;

  /// No description provided for @cleanerDeleteSelectedCount.
  ///
  /// In zh, this message translates to:
  /// **'删除已选({count})'**
  String cleanerDeleteSelectedCount(int count);

  /// No description provided for @cleanerDeleteRecommended.
  ///
  /// In zh, this message translates to:
  /// **'按建议删除'**
  String get cleanerDeleteRecommended;

  /// No description provided for @cleanerProgressLine.
  ///
  /// In zh, this message translates to:
  /// **'进度 {processed}/{total} · 批次 {batchesProcessed}/{batchesTotal}'**
  String cleanerProgressLine(
      int processed, int total, int batchesProcessed, String batchesTotal);

  /// No description provided for @cleanerDeleteResultTitle.
  ///
  /// In zh, this message translates to:
  /// **'删除结果'**
  String get cleanerDeleteResultTitle;

  /// No description provided for @cleanerDeleteResultSummary.
  ///
  /// In zh, this message translates to:
  /// **'释放 {freed} · 成功 {success}/{total}'**
  String cleanerDeleteResultSummary(String freed, int success, int total);

  /// No description provided for @cleanerNoAnalysisYetStartScan.
  ///
  /// In zh, this message translates to:
  /// **'尚未分析，先开始扫描。'**
  String get cleanerNoAnalysisYetStartScan;

  /// No description provided for @cleanerAnalysisOverviewTitle.
  ///
  /// In zh, this message translates to:
  /// **'分析总览'**
  String get cleanerAnalysisOverviewTitle;

  /// No description provided for @cleanerAnalysisOverviewSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'按结果、体积、风险三组汇总。'**
  String get cleanerAnalysisOverviewSubtitle;

  /// No description provided for @cleanerCandidates.
  ///
  /// In zh, this message translates to:
  /// **'候选'**
  String get cleanerCandidates;

  /// No description provided for @cleanerDelete.
  ///
  /// In zh, this message translates to:
  /// **'建议删除'**
  String get cleanerDelete;

  /// No description provided for @cleanerReview.
  ///
  /// In zh, this message translates to:
  /// **'需复核'**
  String get cleanerReview;

  /// No description provided for @cleanerKeep.
  ///
  /// In zh, this message translates to:
  /// **'保留'**
  String get cleanerKeep;

  /// No description provided for @cleanerEstimatedReclaim.
  ///
  /// In zh, this message translates to:
  /// **'预计释放'**
  String get cleanerEstimatedReclaim;

  /// No description provided for @cleanerRiskLow.
  ///
  /// In zh, this message translates to:
  /// **'低风险'**
  String get cleanerRiskLow;

  /// No description provided for @cleanerRiskMedium.
  ///
  /// In zh, this message translates to:
  /// **'中风险'**
  String get cleanerRiskMedium;

  /// No description provided for @cleanerRiskHigh.
  ///
  /// In zh, this message translates to:
  /// **'高风险'**
  String get cleanerRiskHigh;

  /// No description provided for @cleanerSizeFilter.
  ///
  /// In zh, this message translates to:
  /// **'大小筛选'**
  String get cleanerSizeFilter;

  /// No description provided for @cleanerRiskFilter.
  ///
  /// In zh, this message translates to:
  /// **'风险筛选'**
  String get cleanerRiskFilter;

  /// No description provided for @cleanerAllRisk.
  ///
  /// In zh, this message translates to:
  /// **'全部风险'**
  String get cleanerAllRisk;

  /// No description provided for @cleanerShowingCount.
  ///
  /// In zh, this message translates to:
  /// **'当前显示 {shown}/{total}'**
  String cleanerShowingCount(int shown, int total);

  /// No description provided for @cleanerSelectDeletable.
  ///
  /// In zh, this message translates to:
  /// **'选中可删项'**
  String get cleanerSelectDeletable;

  /// No description provided for @cleanerClearSelection.
  ///
  /// In zh, this message translates to:
  /// **'清空选择'**
  String get cleanerClearSelection;

  /// No description provided for @cleanerScanningAndAnalyzing.
  ///
  /// In zh, this message translates to:
  /// **'正在扫描与分析'**
  String get cleanerScanningAndAnalyzing;

  /// No description provided for @cleanerScanningHint.
  ///
  /// In zh, this message translates to:
  /// **'稍候，候选项会实时出现。'**
  String get cleanerScanningHint;

  /// No description provided for @cleanerReadyTitle.
  ///
  /// In zh, this message translates to:
  /// **'准备就绪'**
  String get cleanerReadyTitle;

  /// No description provided for @cleanerReadyHint.
  ///
  /// In zh, this message translates to:
  /// **'点击“开始分析”启动扫描'**
  String get cleanerReadyHint;

  /// No description provided for @cleanerNoResultsTitle.
  ///
  /// In zh, this message translates to:
  /// **'筛选后无结果'**
  String get cleanerNoResultsTitle;

  /// No description provided for @cleanerNoResultsHint.
  ///
  /// In zh, this message translates to:
  /// **'调整大小或风险筛选条件。'**
  String get cleanerNoResultsHint;

  /// No description provided for @cleanerConfidence.
  ///
  /// In zh, this message translates to:
  /// **'置信度'**
  String get cleanerConfidence;

  /// No description provided for @cleanerRuleTag.
  ///
  /// In zh, this message translates to:
  /// **'规则:{group}'**
  String cleanerRuleTag(String group);

  /// No description provided for @cleanerPolicyGuard.
  ///
  /// In zh, this message translates to:
  /// **'策略护栏'**
  String get cleanerPolicyGuard;

  /// No description provided for @cleanerAutoModeHint.
  ///
  /// In zh, this message translates to:
  /// **'当前自动模式：先做目录画像，再由 AI 筛选目录进行深度扫描。'**
  String get cleanerAutoModeHint;

  /// No description provided for @cleanerAllSize.
  ///
  /// In zh, this message translates to:
  /// **'全部大小'**
  String get cleanerAllSize;

  /// No description provided for @cleanerClassificationFilter.
  ///
  /// In zh, this message translates to:
  /// **'分类筛选'**
  String get cleanerClassificationFilter;

  /// No description provided for @cleanerNoCandidatesYet.
  ///
  /// In zh, this message translates to:
  /// **'暂无候选项'**
  String get cleanerNoCandidatesYet;

  /// No description provided for @cleanerNoItemsUnderFilters.
  ///
  /// In zh, this message translates to:
  /// **'当前筛选下无结果'**
  String get cleanerNoItemsUnderFilters;

  /// No description provided for @cleanerAndroidStorageRestriction.
  ///
  /// In zh, this message translates to:
  /// **'Android 受系统存储策略限制，部分目录（如 Android/data）可能无法选择或访问。'**
  String get cleanerAndroidStorageRestriction;

  /// No description provided for @cleanerIncludeReviewRequiredItems.
  ///
  /// In zh, this message translates to:
  /// **'包含“需复核”项'**
  String get cleanerIncludeReviewRequiredItems;

  /// No description provided for @cleanerFreedBytesOnly.
  ///
  /// In zh, this message translates to:
  /// **'已释放 {freed}'**
  String cleanerFreedBytesOnly(String freed);

  /// No description provided for @cleanerErrorAnalyzeFailed.
  ///
  /// In zh, this message translates to:
  /// **'清理分析失败: {message}'**
  String cleanerErrorAnalyzeFailed(String message);

  /// No description provided for @cleanerErrorContinueFailed.
  ///
  /// In zh, this message translates to:
  /// **'清理继续分析失败: {message}'**
  String cleanerErrorContinueFailed(String message);

  /// No description provided for @cleanerErrorDeleteFailed.
  ///
  /// In zh, this message translates to:
  /// **'清理删除失败: {message}'**
  String cleanerErrorDeleteFailed(String message);

  /// No description provided for @cleanerPolicyDefaultAiUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'AI 建议不可用。'**
  String get cleanerPolicyDefaultAiUnavailable;

  /// No description provided for @cleanerHeuristicNoExtension.
  ///
  /// In zh, this message translates to:
  /// **'无扩展名'**
  String get cleanerHeuristicNoExtension;

  /// No description provided for @cleanerHeuristicProtected.
  ///
  /// In zh, this message translates to:
  /// **'命中保护规则，默认保留。'**
  String get cleanerHeuristicProtected;

  /// No description provided for @cleanerHeuristicExecutableReview.
  ///
  /// In zh, this message translates to:
  /// **'检测到可执行/脚本文件（{extLabel}），不自动建议删除。'**
  String cleanerHeuristicExecutableReview(String extLabel);

  /// No description provided for @cleanerHeuristicValuableKeep.
  ///
  /// In zh, this message translates to:
  /// **'文件类型看起来是内容型数据（{extLabel}），默认保留。'**
  String cleanerHeuristicValuableKeep(String extLabel);

  /// No description provided for @cleanerHeuristicDisposableDelete.
  ///
  /// In zh, this message translates to:
  /// **'文件名/后缀显示为临时或日志产物（{extLabel}），通常可清理。'**
  String cleanerHeuristicDisposableDelete(String extLabel);

  /// No description provided for @cleanerHeuristicCachePathDelete.
  ///
  /// In zh, this message translates to:
  /// **'该文件位于缓存/临时路径（{extLabel}），通常可清理。'**
  String cleanerHeuristicCachePathDelete(String extLabel);

  /// No description provided for @cleanerHeuristicDuplicateReview.
  ///
  /// In zh, this message translates to:
  /// **'疑似重复文件（{extLabel}），建议先确认保留哪一份。'**
  String cleanerHeuristicDuplicateReview(String extLabel);

  /// No description provided for @cleanerHeuristicLargeFileReview.
  ///
  /// In zh, this message translates to:
  /// **'大文件（{extLabel}），价值未知，建议先人工复核。'**
  String cleanerHeuristicLargeFileReview(String extLabel);

  /// No description provided for @cleanerHeuristicStaleFileReview.
  ///
  /// In zh, this message translates to:
  /// **'长期未修改（{extLabel}），可能可清理，建议确认后执行。'**
  String cleanerHeuristicStaleFileReview(String extLabel);

  /// No description provided for @cleanerHeuristicInsufficientSignal.
  ///
  /// In zh, this message translates to:
  /// **'信号不足（{extLabel}），默认保留。'**
  String cleanerHeuristicInsufficientSignal(String extLabel);

  /// No description provided for @cleanerLlmSuggestionFallback.
  ///
  /// In zh, this message translates to:
  /// **'LLM 建议'**
  String get cleanerLlmSuggestionFallback;

  /// No description provided for @novelUnlimitedMode.
  ///
  /// In zh, this message translates to:
  /// **'破限'**
  String get novelUnlimitedMode;

  /// No description provided for @novelUnlimitedModeHint.
  ///
  /// In zh, this message translates to:
  /// **'启用不受限制的创作模式，注入角色扮演指令'**
  String get novelUnlimitedModeHint;

  /// No description provided for @templates.
  ///
  /// In zh, this message translates to:
  /// **'模板'**
  String get templates;

  /// No description provided for @newTemplate.
  ///
  /// In zh, this message translates to:
  /// **'新建模板'**
  String get newTemplate;

  /// No description provided for @templateNameHint.
  ///
  /// In zh, this message translates to:
  /// **'模板名称'**
  String get templateNameHint;

  /// No description provided for @renameTemplate.
  ///
  /// In zh, this message translates to:
  /// **'重命名模板'**
  String get renameTemplate;

  /// No description provided for @deleteTemplateConfirm.
  ///
  /// In zh, this message translates to:
  /// **'删除模板“{name}”？'**
  String deleteTemplateConfirm(String name);

  /// No description provided for @deleteNodeConfirm.
  ///
  /// In zh, this message translates to:
  /// **'删除节点“{name}”？'**
  String deleteNodeConfirm(String name);

  /// No description provided for @noTemplate.
  ///
  /// In zh, this message translates to:
  /// **'暂无模板'**
  String get noTemplate;

  /// No description provided for @createTemplateHint.
  ///
  /// In zh, this message translates to:
  /// **'先创建一个模板开始搭建工作流。'**
  String get createTemplateHint;

  /// No description provided for @startInput.
  ///
  /// In zh, this message translates to:
  /// **'Start 输入'**
  String get startInput;

  /// No description provided for @startInputHint.
  ///
  /// In zh, this message translates to:
  /// **'作为 Start 节点输出传入工作流'**
  String get startInputHint;

  /// No description provided for @run.
  ///
  /// In zh, this message translates to:
  /// **'运行'**
  String get run;

  /// No description provided for @stop.
  ///
  /// In zh, this message translates to:
  /// **'停止'**
  String get stop;

  /// No description provided for @addNode.
  ///
  /// In zh, this message translates to:
  /// **'添加节点'**
  String get addNode;

  /// No description provided for @addLlmNode.
  ///
  /// In zh, this message translates to:
  /// **'添加 LLM 节点'**
  String get addLlmNode;

  /// No description provided for @addSkillNode.
  ///
  /// In zh, this message translates to:
  /// **'添加 Skill 节点'**
  String get addSkillNode;

  /// No description provided for @addMcpNode.
  ///
  /// In zh, this message translates to:
  /// **'添加 MCP 节点'**
  String get addMcpNode;

  /// No description provided for @addUserInputNode.
  ///
  /// In zh, this message translates to:
  /// **'添加 User Input 节点'**
  String get addUserInputNode;

  /// No description provided for @saved.
  ///
  /// In zh, this message translates to:
  /// **'已保存'**
  String get saved;

  /// No description provided for @inspector.
  ///
  /// In zh, this message translates to:
  /// **'检查器'**
  String get inspector;

  /// No description provided for @selectNodeToEdit.
  ///
  /// In zh, this message translates to:
  /// **'选择一个节点以编辑其配置。'**
  String get selectNodeToEdit;

  /// No description provided for @typeLabel.
  ///
  /// In zh, this message translates to:
  /// **'类型'**
  String get typeLabel;

  /// No description provided for @titleLabel.
  ///
  /// In zh, this message translates to:
  /// **'标题'**
  String get titleLabel;

  /// No description provided for @bodyTemplate.
  ///
  /// In zh, this message translates to:
  /// **'内容模板'**
  String get bodyTemplate;

  /// No description provided for @bodyTemplateHint.
  ///
  /// In zh, this message translates to:
  /// **'使用占位符（双大括号）引用输入。'**
  String get bodyTemplateHint;

  /// No description provided for @toolName.
  ///
  /// In zh, this message translates to:
  /// **'工具名'**
  String get toolName;

  /// No description provided for @toolNameHint.
  ///
  /// In zh, this message translates to:
  /// **'请输入 MCP 工具名'**
  String get toolNameHint;

  /// No description provided for @selectMcpToolHint.
  ///
  /// In zh, this message translates to:
  /// **'选择工具'**
  String get selectMcpToolHint;

  /// No description provided for @mcpToolInputSchema.
  ///
  /// In zh, this message translates to:
  /// **'工具输入 Schema'**
  String get mcpToolInputSchema;

  /// No description provided for @warnings.
  ///
  /// In zh, this message translates to:
  /// **'警告'**
  String get warnings;

  /// No description provided for @warning.
  ///
  /// In zh, this message translates to:
  /// **'警告'**
  String get warning;

  /// No description provided for @rawOutput.
  ///
  /// In zh, this message translates to:
  /// **'原始输出'**
  String get rawOutput;

  /// No description provided for @outputJsonPretty.
  ///
  /// In zh, this message translates to:
  /// **'输出（JSON）'**
  String get outputJsonPretty;

  /// No description provided for @validation.
  ///
  /// In zh, this message translates to:
  /// **'校验'**
  String get validation;

  /// No description provided for @inputValidation.
  ///
  /// In zh, this message translates to:
  /// **'输入校验'**
  String get inputValidation;

  /// No description provided for @outputValidation.
  ///
  /// In zh, this message translates to:
  /// **'输出校验'**
  String get outputValidation;

  /// No description provided for @validationOff.
  ///
  /// In zh, this message translates to:
  /// **'关闭'**
  String get validationOff;

  /// No description provided for @validationWarn.
  ///
  /// In zh, this message translates to:
  /// **'告警'**
  String get validationWarn;

  /// No description provided for @validationStrict.
  ///
  /// In zh, this message translates to:
  /// **'严格'**
  String get validationStrict;

  /// No description provided for @structuredOutput.
  ///
  /// In zh, this message translates to:
  /// **'结构化输出'**
  String get structuredOutput;

  /// No description provided for @structuredOutputHint.
  ///
  /// In zh, this message translates to:
  /// **'需要主输出端口为 JSON 且 Schema 顶层为 object。'**
  String get structuredOutputHint;

  /// No description provided for @autoRepairAttempts.
  ///
  /// In zh, this message translates to:
  /// **'自动修复次数'**
  String get autoRepairAttempts;

  /// No description provided for @structuredOutputMissingPrimaryPort.
  ///
  /// In zh, this message translates to:
  /// **'缺少主输出端口。'**
  String get structuredOutputMissingPrimaryPort;

  /// No description provided for @structuredOutputRequiresJsonPort.
  ///
  /// In zh, this message translates to:
  /// **'主输出端口“{port}”必须为 JSON。'**
  String structuredOutputRequiresJsonPort(String port);

  /// No description provided for @structuredOutputRequiresSchema.
  ///
  /// In zh, this message translates to:
  /// **'主输出端口“{port}”必须配置 JSON Schema。'**
  String structuredOutputRequiresSchema(String port);

  /// No description provided for @structuredOutputRequiresObjectSchema.
  ///
  /// In zh, this message translates to:
  /// **'主输出端口“{port}”的 Schema 顶层 type 必须为“object”。'**
  String structuredOutputRequiresObjectSchema(String port);

  /// No description provided for @portConfig.
  ///
  /// In zh, this message translates to:
  /// **'端口配置'**
  String get portConfig;

  /// No description provided for @name.
  ///
  /// In zh, this message translates to:
  /// **'名称'**
  String get name;

  /// No description provided for @valueType.
  ///
  /// In zh, this message translates to:
  /// **'类型'**
  String get valueType;

  /// No description provided for @schemaJson.
  ///
  /// In zh, this message translates to:
  /// **'Schema JSON'**
  String get schemaJson;

  /// No description provided for @schemaJsonHint.
  ///
  /// In zh, this message translates to:
  /// **'在此粘贴 JSON Schema（Draft-7）'**
  String get schemaJsonHint;

  /// No description provided for @invalidJson.
  ///
  /// In zh, this message translates to:
  /// **'JSON 不合法'**
  String get invalidJson;

  /// No description provided for @invalidSchema.
  ///
  /// In zh, this message translates to:
  /// **'JSON Schema 不合法'**
  String get invalidSchema;

  /// No description provided for @schemaMustBeObject.
  ///
  /// In zh, this message translates to:
  /// **'Schema 必须是 JSON 对象。'**
  String get schemaMustBeObject;

  /// No description provided for @debug.
  ///
  /// In zh, this message translates to:
  /// **'调试'**
  String get debug;

  /// No description provided for @status.
  ///
  /// In zh, this message translates to:
  /// **'状态'**
  String get status;

  /// No description provided for @durationMs.
  ///
  /// In zh, this message translates to:
  /// **'耗时（ms）'**
  String get durationMs;

  /// No description provided for @output.
  ///
  /// In zh, this message translates to:
  /// **'输出'**
  String get output;

  /// No description provided for @finalOutput.
  ///
  /// In zh, this message translates to:
  /// **'最终结果'**
  String get finalOutput;

  /// No description provided for @noOutputYet.
  ///
  /// In zh, this message translates to:
  /// **'暂无输出。'**
  String get noOutputYet;

  /// No description provided for @skill.
  ///
  /// In zh, this message translates to:
  /// **'技能'**
  String get skill;

  /// No description provided for @selectSkillHint.
  ///
  /// In zh, this message translates to:
  /// **'选择一个技能'**
  String get selectSkillHint;

  /// No description provided for @mcpServer.
  ///
  /// In zh, this message translates to:
  /// **'MCP 服务器'**
  String get mcpServer;

  /// No description provided for @selectMcpServerHint.
  ///
  /// In zh, this message translates to:
  /// **'选择一个 MCP 服务器'**
  String get selectMcpServerHint;

  /// No description provided for @renamePort.
  ///
  /// In zh, this message translates to:
  /// **'重命名端口'**
  String get renamePort;

  /// No description provided for @inputs.
  ///
  /// In zh, this message translates to:
  /// **'输入'**
  String get inputs;

  /// No description provided for @outputs.
  ///
  /// In zh, this message translates to:
  /// **'输出'**
  String get outputs;

  /// No description provided for @connections.
  ///
  /// In zh, this message translates to:
  /// **'连接'**
  String get connections;

  /// No description provided for @inbound.
  ///
  /// In zh, this message translates to:
  /// **'入边'**
  String get inbound;

  /// No description provided for @outbound.
  ///
  /// In zh, this message translates to:
  /// **'出边'**
  String get outbound;

  /// No description provided for @noConnectionsYet.
  ///
  /// In zh, this message translates to:
  /// **'暂无连接。'**
  String get noConnectionsYet;

  /// No description provided for @providerLabel.
  ///
  /// In zh, this message translates to:
  /// **'提供商'**
  String get providerLabel;

  /// No description provided for @capabilityRoutesTitle.
  ///
  /// In zh, this message translates to:
  /// **'高级选项'**
  String get capabilityRoutesTitle;

  /// No description provided for @capabilityRoutesSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'为聊天、模型列表、Embedding、图片和音频能力分别配置协议预设与接口覆盖。'**
  String get capabilityRoutesSubtitle;

  /// No description provided for @modelCapabilityRoutesTitle.
  ///
  /// In zh, this message translates to:
  /// **'模型能力路由'**
  String get modelCapabilityRoutesTitle;

  /// No description provided for @modelCapabilityRoutesSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'仅覆盖当前模型；留空时继承 Provider 路由。'**
  String get modelCapabilityRoutesSubtitle;

  /// No description provided for @capabilityChatLabel.
  ///
  /// In zh, this message translates to:
  /// **'聊天'**
  String get capabilityChatLabel;

  /// No description provided for @capabilityModelsLabel.
  ///
  /// In zh, this message translates to:
  /// **'模型列表'**
  String get capabilityModelsLabel;

  /// No description provided for @capabilityEmbeddingsLabel.
  ///
  /// In zh, this message translates to:
  /// **'向量嵌入'**
  String get capabilityEmbeddingsLabel;

  /// No description provided for @capabilityImagesLabel.
  ///
  /// In zh, this message translates to:
  /// **'图片生成'**
  String get capabilityImagesLabel;

  /// No description provided for @capabilitySpeechLabel.
  ///
  /// In zh, this message translates to:
  /// **'语音合成'**
  String get capabilitySpeechLabel;

  /// No description provided for @capabilityTranscriptionsLabel.
  ///
  /// In zh, this message translates to:
  /// **'音频转录'**
  String get capabilityTranscriptionsLabel;

  /// No description provided for @capabilityTranslationsLabel.
  ///
  /// In zh, this message translates to:
  /// **'音频翻译'**
  String get capabilityTranslationsLabel;

  /// No description provided for @capabilityChatDescription.
  ///
  /// In zh, this message translates to:
  /// **'聊天补全与流式响应'**
  String get capabilityChatDescription;

  /// No description provided for @capabilityModelsDescription.
  ///
  /// In zh, this message translates to:
  /// **'拉取可用模型列表'**
  String get capabilityModelsDescription;

  /// No description provided for @capabilityEmbeddingsDescription.
  ///
  /// In zh, this message translates to:
  /// **'向量生成与检索'**
  String get capabilityEmbeddingsDescription;

  /// No description provided for @capabilityImagesDescription.
  ///
  /// In zh, this message translates to:
  /// **'图片生成能力'**
  String get capabilityImagesDescription;

  /// No description provided for @capabilitySpeechDescription.
  ///
  /// In zh, this message translates to:
  /// **'文本转语音'**
  String get capabilitySpeechDescription;

  /// No description provided for @capabilityTranscriptionsDescription.
  ///
  /// In zh, this message translates to:
  /// **'语音转文字'**
  String get capabilityTranscriptionsDescription;

  /// No description provided for @capabilityTranslationsDescription.
  ///
  /// In zh, this message translates to:
  /// **'音频翻译为文本'**
  String get capabilityTranslationsDescription;

  /// No description provided for @protocolPresetOpenaiResponses.
  ///
  /// In zh, this message translates to:
  /// **'OpenAI Responses'**
  String get protocolPresetOpenaiResponses;

  /// No description provided for @protocolPresetOpenaiChatCompletions.
  ///
  /// In zh, this message translates to:
  /// **'OpenAI Chat Completions'**
  String get protocolPresetOpenaiChatCompletions;

  /// No description provided for @protocolPresetAnthropicMessages.
  ///
  /// In zh, this message translates to:
  /// **'Anthropic Messages'**
  String get protocolPresetAnthropicMessages;

  /// No description provided for @protocolPresetGeminiNativeGenerateContent.
  ///
  /// In zh, this message translates to:
  /// **'Gemini Native GenerateContent'**
  String get protocolPresetGeminiNativeGenerateContent;

  /// No description provided for @protocolPresetGeminiOpenaiChatCompletions.
  ///
  /// In zh, this message translates to:
  /// **'Gemini OpenAI Chat Completions'**
  String get protocolPresetGeminiOpenaiChatCompletions;

  /// No description provided for @protocolPresetOpenaiModels.
  ///
  /// In zh, this message translates to:
  /// **'OpenAI Models'**
  String get protocolPresetOpenaiModels;

  /// No description provided for @protocolPresetAnthropicModels.
  ///
  /// In zh, this message translates to:
  /// **'Anthropic Models'**
  String get protocolPresetAnthropicModels;

  /// No description provided for @protocolPresetGeminiModels.
  ///
  /// In zh, this message translates to:
  /// **'Gemini Models'**
  String get protocolPresetGeminiModels;

  /// No description provided for @protocolPresetOpenaiEmbeddings.
  ///
  /// In zh, this message translates to:
  /// **'OpenAI Embeddings'**
  String get protocolPresetOpenaiEmbeddings;

  /// No description provided for @protocolPresetGeminiEmbedContent.
  ///
  /// In zh, this message translates to:
  /// **'Gemini EmbedContent'**
  String get protocolPresetGeminiEmbedContent;

  /// No description provided for @protocolPresetOpenaiImages.
  ///
  /// In zh, this message translates to:
  /// **'OpenAI Images'**
  String get protocolPresetOpenaiImages;

  /// No description provided for @protocolPresetOpenaiAudioSpeech.
  ///
  /// In zh, this message translates to:
  /// **'OpenAI Audio Speech'**
  String get protocolPresetOpenaiAudioSpeech;

  /// No description provided for @protocolPresetOpenaiAudioTranscriptions.
  ///
  /// In zh, this message translates to:
  /// **'OpenAI Audio Transcriptions'**
  String get protocolPresetOpenaiAudioTranscriptions;

  /// No description provided for @protocolPresetOpenaiAudioTranslations.
  ///
  /// In zh, this message translates to:
  /// **'OpenAI Audio Translations'**
  String get protocolPresetOpenaiAudioTranslations;

  /// No description provided for @protocolPresetCustomJson.
  ///
  /// In zh, this message translates to:
  /// **'自定义 JSON'**
  String get protocolPresetCustomJson;

  /// No description provided for @protocolPresetCustomMultipart.
  ///
  /// In zh, this message translates to:
  /// **'自定义 Multipart'**
  String get protocolPresetCustomMultipart;

  /// No description provided for @authModeBearerHeader.
  ///
  /// In zh, this message translates to:
  /// **'Bearer Header'**
  String get authModeBearerHeader;

  /// No description provided for @authModeXApiKeyHeader.
  ///
  /// In zh, this message translates to:
  /// **'X-API-Key Header'**
  String get authModeXApiKeyHeader;

  /// No description provided for @authModeCustomHeader.
  ///
  /// In zh, this message translates to:
  /// **'自定义 Header'**
  String get authModeCustomHeader;

  /// No description provided for @authModeQueryParameter.
  ///
  /// In zh, this message translates to:
  /// **'Query 参数'**
  String get authModeQueryParameter;

  /// No description provided for @authModeNoAuth.
  ///
  /// In zh, this message translates to:
  /// **'无认证'**
  String get authModeNoAuth;

  /// No description provided for @streamModeAutoLabel.
  ///
  /// In zh, this message translates to:
  /// **'自动'**
  String get streamModeAutoLabel;

  /// No description provided for @streamModeSseLabel.
  ///
  /// In zh, this message translates to:
  /// **'SSE'**
  String get streamModeSseLabel;

  /// No description provided for @streamModeNonStreamingLabel.
  ///
  /// In zh, this message translates to:
  /// **'非流式'**
  String get streamModeNonStreamingLabel;

  /// No description provided for @inheritProviderRoute.
  ///
  /// In zh, this message translates to:
  /// **'继承 Provider 路由'**
  String get inheritProviderRoute;

  /// No description provided for @routeNoFallback.
  ///
  /// In zh, this message translates to:
  /// **'不使用回退'**
  String get routeNoFallback;

  /// No description provided for @routeBaseUrlOverride.
  ///
  /// In zh, this message translates to:
  /// **'基础 URL 覆盖'**
  String get routeBaseUrlOverride;

  /// No description provided for @routePathOverride.
  ///
  /// In zh, this message translates to:
  /// **'接口路径覆盖'**
  String get routePathOverride;

  /// No description provided for @routeAdvancedOptions.
  ///
  /// In zh, this message translates to:
  /// **'高级选项'**
  String get routeAdvancedOptions;

  /// No description provided for @routeMethodOverride.
  ///
  /// In zh, this message translates to:
  /// **'请求方法覆盖'**
  String get routeMethodOverride;

  /// No description provided for @routeAuthMode.
  ///
  /// In zh, this message translates to:
  /// **'认证模式'**
  String get routeAuthMode;

  /// No description provided for @routeAuthHeaderName.
  ///
  /// In zh, this message translates to:
  /// **'认证 Header 名称'**
  String get routeAuthHeaderName;

  /// No description provided for @routeAuthQueryKey.
  ///
  /// In zh, this message translates to:
  /// **'认证 Query Key'**
  String get routeAuthQueryKey;

  /// No description provided for @routeApiKeyOverride.
  ///
  /// In zh, this message translates to:
  /// **'API Key 覆盖'**
  String get routeApiKeyOverride;

  /// No description provided for @routeUseProviderApiKeyWhenEmpty.
  ///
  /// In zh, this message translates to:
  /// **'留空则使用 Provider API Key'**
  String get routeUseProviderApiKeyWhenEmpty;

  /// No description provided for @routePresetDefault.
  ///
  /// In zh, this message translates to:
  /// **'跟随预设'**
  String get routePresetDefault;

  /// No description provided for @routeUseDefaultWhenEmpty.
  ///
  /// In zh, this message translates to:
  /// **'留空使用默认值'**
  String get routeUseDefaultWhenEmpty;

  /// No description provided for @routeStreamMode.
  ///
  /// In zh, this message translates to:
  /// **'流式模式'**
  String get routeStreamMode;

  /// No description provided for @routeTimeoutMs.
  ///
  /// In zh, this message translates to:
  /// **'超时(ms)'**
  String get routeTimeoutMs;

  /// No description provided for @routeFallbackPreset.
  ///
  /// In zh, this message translates to:
  /// **'回退预设'**
  String get routeFallbackPreset;

  /// No description provided for @routeStaticHeadersJson.
  ///
  /// In zh, this message translates to:
  /// **'静态 Headers(JSON)'**
  String get routeStaticHeadersJson;

  /// No description provided for @routeStaticQueryJson.
  ///
  /// In zh, this message translates to:
  /// **'静态 Query(JSON)'**
  String get routeStaticQueryJson;

  /// No description provided for @routeTestButton.
  ///
  /// In zh, this message translates to:
  /// **'测试'**
  String get routeTestButton;

  /// No description provided for @routeSelectModelFirst.
  ///
  /// In zh, this message translates to:
  /// **'请先选择模型。'**
  String get routeSelectModelFirst;

  /// No description provided for @routeReplyWithOk.
  ///
  /// In zh, this message translates to:
  /// **'请回复 ok'**
  String get routeReplyWithOk;

  /// No description provided for @routeChatTestCompleted.
  ///
  /// In zh, this message translates to:
  /// **'聊天测试已完成。'**
  String get routeChatTestCompleted;

  /// No description provided for @routeChatTestSucceeded.
  ///
  /// In zh, this message translates to:
  /// **'聊天测试成功: {content}'**
  String routeChatTestSucceeded(String content);

  /// No description provided for @routeModelListTestSucceeded.
  ///
  /// In zh, this message translates to:
  /// **'模型列表测试成功，共 {count} 个模型'**
  String routeModelListTestSucceeded(int count);

  /// No description provided for @routeEmbeddingTestSucceeded.
  ///
  /// In zh, this message translates to:
  /// **'Embedding 测试成功，维度 {dimension}'**
  String routeEmbeddingTestSucceeded(int dimension);

  /// No description provided for @routeImageTestSucceeded.
  ///
  /// In zh, this message translates to:
  /// **'图片测试成功，返回 {count} 张图片'**
  String routeImageTestSucceeded(int count);

  /// No description provided for @routeSpeechTestSucceeded.
  ///
  /// In zh, this message translates to:
  /// **'语音测试成功（{bytes} bytes，{contentType}）'**
  String routeSpeechTestSucceeded(int bytes, String contentType);

  /// No description provided for @routeAudioTestSucceeded.
  ///
  /// In zh, this message translates to:
  /// **'音频测试成功: {text}'**
  String routeAudioTestSucceeded(String text);

  /// No description provided for @routeTestFailed.
  ///
  /// In zh, this message translates to:
  /// **'测试失败: {error}'**
  String routeTestFailed(String error);

  /// No description provided for @capabilityLabTitle.
  ///
  /// In zh, this message translates to:
  /// **'能力实验台'**
  String get capabilityLabTitle;

  /// No description provided for @capabilityLabDescription.
  ///
  /// In zh, this message translates to:
  /// **'图片、语音、转录和翻译能力的正式调试入口'**
  String get capabilityLabDescription;

  /// No description provided for @capabilityLabPromptLabel.
  ///
  /// In zh, this message translates to:
  /// **'提示词'**
  String get capabilityLabPromptLabel;

  /// No description provided for @capabilityLabInputTextLabel.
  ///
  /// In zh, this message translates to:
  /// **'朗读内容'**
  String get capabilityLabInputTextLabel;

  /// No description provided for @capabilityLabOutputTextLabel.
  ///
  /// In zh, this message translates to:
  /// **'输出文本'**
  String get capabilityLabOutputTextLabel;

  /// No description provided for @capabilityLabNoAudioFile.
  ///
  /// In zh, this message translates to:
  /// **'未选择音频文件'**
  String get capabilityLabNoAudioFile;

  /// No description provided for @capabilityLabSelectAudio.
  ///
  /// In zh, this message translates to:
  /// **'选择音频'**
  String get capabilityLabSelectAudio;

  /// No description provided for @capabilityLabGenerateImage.
  ///
  /// In zh, this message translates to:
  /// **'生成图片'**
  String get capabilityLabGenerateImage;

  /// No description provided for @capabilityLabSynthesizeSpeech.
  ///
  /// In zh, this message translates to:
  /// **'生成语音'**
  String get capabilityLabSynthesizeSpeech;

  /// No description provided for @capabilityLabTranscribeAudio.
  ///
  /// In zh, this message translates to:
  /// **'开始转录'**
  String get capabilityLabTranscribeAudio;

  /// No description provided for @capabilityLabTranslateAudio.
  ///
  /// In zh, this message translates to:
  /// **'开始翻译'**
  String get capabilityLabTranslateAudio;

  /// No description provided for @capabilityLabImageGenerated.
  ///
  /// In zh, this message translates to:
  /// **'图片生成成功，返回 {count} 张图片'**
  String capabilityLabImageGenerated(int count);

  /// No description provided for @capabilityLabSpeechGenerated.
  ///
  /// In zh, this message translates to:
  /// **'语音合成成功（{bytes} bytes，{contentType}）'**
  String capabilityLabSpeechGenerated(int bytes, String contentType);

  /// No description provided for @capabilityLabAudioProcessed.
  ///
  /// In zh, this message translates to:
  /// **'音频处理成功'**
  String get capabilityLabAudioProcessed;

  /// No description provided for @capabilityLabRequestFailed.
  ///
  /// In zh, this message translates to:
  /// **'执行失败: {error}'**
  String capabilityLabRequestFailed(String error);

  /// No description provided for @capabilityLabDefaultImagePrompt.
  ///
  /// In zh, this message translates to:
  /// **'清晨日出的电影感城市天际线，画面简洁。'**
  String get capabilityLabDefaultImagePrompt;

  /// No description provided for @capabilityLabDefaultSpeechText.
  ///
  /// In zh, this message translates to:
  /// **'你好，这里是 Aurora 能力实验台。'**
  String get capabilityLabDefaultSpeechText;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
