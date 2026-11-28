import 'dart:io' show Platform;

import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_email_sender/flutter_email_sender.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../l10n/app_localizations.dart';
import 'privacy_policy_screen.dart';

/// Developer contact email for all support rows.
const String kSupportEmail = 'mukashi.dev@gmail.com';

/// Hosted privacy policy (GitHub Pages).
const String kPrivacyPolicyUrl = 'https://hadicuet.github.io/Muhasaba/privacy/';

// Email subjects are hardcoded English — they're sent to the developer,
// not shown translated to users.
const String _subjectContact = 'Muhasaba — Contact';
const String _subjectBug = 'Muhasaba — Bug Report';
const String _subjectFeature = 'Muhasaba — Feature Request';
const String _subjectSupport = 'Muhasaba — Support';

/// Asks for an in-app review using the native iOS dialog. Falls back to the
/// App Store listing, and finally a SnackBar with the support email if
/// neither is available (e.g. simulator, or app not yet published).
Future<void> requestAppReview(BuildContext context) async {
  FirebaseAnalytics.instance.logEvent(name: 'rate_app_tapped');
  final review = InAppReview.instance;
  try {
    if (await review.isAvailable()) {
      await review.requestReview();
      return;
    }
    await review.openStoreListing();
  } catch (_) {
    if (context.mounted) {
      _showFallbackSnackBar(context);
    }
  }
}

/// Opens the native mail compose sheet (iOS `MFMailComposeViewController`)
/// with a blank contact email. The sheet sits as a modal over the current
/// screen — the user stays in the app.
Future<void> sendContactEmail(BuildContext context) async {
  FirebaseAnalytics.instance.logEvent(
    name: 'support_email_opened',
    parameters: {'topic': 'contact'},
  );
  await _sendEmail(context, subject: _subjectContact);
}

/// Opens the native mail compose sheet pre-filled with app version and
/// device info for a bug report.
Future<void> sendBugReportEmail(BuildContext context) async {
  FirebaseAnalytics.instance.logEvent(
    name: 'support_email_opened',
    parameters: {'topic': 'bug'},
  );
  final body = await _buildDeviceInfoBody();
  if (!context.mounted) return;
  await _sendEmail(context, subject: _subjectBug, body: body);
}

/// Opens the native mail compose sheet with a blank feature request email.
Future<void> sendFeatureRequestEmail(BuildContext context) async {
  FirebaseAnalytics.instance.logEvent(
    name: 'support_email_opened',
    parameters: {'topic': 'feature'},
  );
  await _sendEmail(context, subject: _subjectFeature);
}

/// Opens the mail compose sheet for someone the four tip amounts do not suit.
/// Prefilled with the blanks needed to answer in one reply — an empty compose
/// window mostly gets closed again.
Future<void> sendSupportEmail(BuildContext context) async {
  FirebaseAnalytics.instance.logEvent(name: 'support_contact_tapped');
  final prose = AppLocalizations.of(context).supportEmailBody;
  final locale = Localizations.localeOf(context).toString();
  final body = await _buildSupportBody(prose, locale);
  if (!context.mounted) return;
  await _sendEmail(context, subject: _subjectSupport, body: body);
}

/// Pushes a full-screen in-app WebView that renders the hosted privacy
/// policy. The user stays inside the Flutter app — no system browser sheet,
/// no task switch. Load failures render an error message inside the screen
/// via `settingsPrivacyOpenFailed`.
Future<void> openPrivacyPolicy(BuildContext context) async {
  await Navigator.of(
    context,
  ).push<void>(MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen()));
}

// ---------------------------------------------------------------------------
// Internals
// ---------------------------------------------------------------------------

/// A mailto link carrying the prefilled subject and body. Built by hand because
/// `Uri.queryParameters` encodes spaces as "+", which mail apps show as-is.
Uri supportMailtoUri({required String subject, String body = ''}) => Uri(
  scheme: 'mailto',
  path: kSupportEmail,
  query: [
    'subject=${Uri.encodeComponent(subject)}',
    if (body.isNotEmpty) 'body=${Uri.encodeComponent(body)}',
  ].join('&'),
);

/// Opens the native mail composer, or, when there is none (no account in
/// Apple Mail, no mail app on Android), the address in a dialog. Not a
/// SnackBar: that would sit under the tip sheet, out of sight.
Future<void> _sendEmail(
  BuildContext context, {
  required String subject,
  String body = '',
}) async {
  try {
    await FlutterEmailSender.send(
      Email(subject: subject, body: body, recipients: [kSupportEmail]),
    );
    return;
  } catch (_) {}
  final mailto = supportMailtoUri(subject: subject, body: body);
  var hasMailApp = false;
  try {
    hasMailApp = await canLaunchUrl(mailto);
  } catch (_) {}
  if (!context.mounted) return;
  await showDialog<void>(
    context: context,
    builder: (_) => _MailFallbackDialog(mailto: hasMailApp ? mailto : null),
  );
}

class _MailFallbackDialog extends StatefulWidget {
  const _MailFallbackDialog({required this.mailto});

  /// Null when no app on the device opens mailto links.
  final Uri? mailto;

  @override
  State<_MailFallbackDialog> createState() => _MailFallbackDialogState();
}

class _MailFallbackDialogState extends State<_MailFallbackDialog> {
  bool _copied = false;

  Future<void> _copy() async {
    await Clipboard.setData(const ClipboardData(text: kSupportEmail));
    if (mounted) setState(() => _copied = true);
  }

  Future<void> _openMailApp(Uri mailto) async {
    final navigator = Navigator.of(context);
    var opened = false;
    try {
      opened = await launchUrl(mailto);
    } catch (_) {}
    if (opened && mounted) navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final mailto = widget.mailto;
    return AlertDialog(
      content: Text(l.mailFallbackBody(kSupportEmail)),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.close),
        ),
        TextButton(
          onPressed: _copy,
          child: Text(_copied ? l.mailFallbackCopied : l.mailFallbackCopy),
        ),
        if (mailto != null)
          TextButton(
            onPressed: () => _openMailApp(mailto),
            child: Text(l.mailFallbackOpenApp),
          ),
      ],
    );
  }
}

/// The translated ask, then an untranslated footer so the version and the
/// writer's locale stay readable whatever language the message is written in.
Future<String> _buildSupportBody(String prose, String locale) async {
  var appVersion = 'unknown';
  try {
    final info = await PackageInfo.fromPlatform();
    appVersion = info.version;
  } catch (_) {}
  return '$prose\n\n---\nMuhasaba $appVersion \u00b7 $locale\n';
}

Future<String> _buildDeviceInfoBody() async {
  String appVersion = 'unknown';
  String platform = 'unknown';
  String device = 'unknown';

  try {
    final info = await PackageInfo.fromPlatform();
    appVersion = '${info.version} (${info.buildNumber})';
  } catch (_) {}

  try {
    final plugin = DeviceInfoPlugin();
    if (Platform.isIOS) {
      final ios = await plugin.iosInfo;
      platform = 'iOS ${ios.systemVersion}';
      device = ios.utsname.machine;
    } else if (Platform.isAndroid) {
      final android = await plugin.androidInfo;
      platform =
          'Android ${android.version.release} (SDK ${android.version.sdkInt})';
      device = '${android.manufacturer} ${android.model}';
    }
  } catch (_) {}

  return '''
---
App version: $appVersion
Platform: $platform
Device: $device
---

(Please describe the bug above this line.)
''';
}

void _showFallbackSnackBar(BuildContext context) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  if (messenger == null) return;
  final l = AppLocalizations.of(context);
  messenger.showSnackBar(
    SnackBar(
      content: Text(l.settingsSupportFallback(kSupportEmail)),
      behavior: SnackBarBehavior.floating,
    ),
  );
}
