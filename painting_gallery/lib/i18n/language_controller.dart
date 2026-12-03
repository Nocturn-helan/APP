import 'package:flutter/widgets.dart';

import 'translations.dart';
export 'translations.dart';

/// 全局语言控制器。
///
/// 通过 [LanguageController.instance] 获取单例。
/// 语言切换后，所有通过 [tr] 获取文案的 Widget 会自动重建。
class LanguageController extends ChangeNotifier {
  LanguageController._();

  static final LanguageController instance = LanguageController._();

  AppLocale _locale = AppLocale.zh;

  AppLocale get locale => _locale;

  Translations get translations => Translations(_locale);

  /// 切到新的语言。
  void setLocale(AppLocale newLocale) {
    if (_locale == newLocale) return;
    _locale = newLocale;
    notifyListeners();
  }

  /// 从 code 恢复（未知 code 或 null 时回退到中文）。
  void restoreFromCode(String? code) {
    if (code == null) return;
    switch (code) {
      case 'en':
        _locale = AppLocale.en;
        break;
      case 'ja':
        _locale = AppLocale.ja;
        break;
      case 'th':
        _locale = AppLocale.th;
        break;
      case 'zh':
      default:
        _locale = AppLocale.zh;
    }
  }
}

/// 把 [LanguageController] 注入 Widget 树（放在 MaterialApp 之上）。
///
/// 依赖它的 Widget 会在语言切换时自动重建，包括已经 push 进 Navigator 的页面。
class LanguageScope extends InheritedNotifier<LanguageController> {
  const LanguageScope({
    super.key,
    required LanguageController controller,
    required super.child,
  }) : super(notifier: controller);

  static Translations of(BuildContext context) {
    final LanguageScope? scope =
        context.dependOnInheritedWidgetOfExactType<LanguageScope>();
    return (scope?.notifier ?? LanguageController.instance).translations;
  }
}

/// 快速拿到当前语言的翻译对象（会自动注册依赖，语言切换时重建）。
Translations tr(BuildContext context) => LanguageScope.of(context);
