import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nimbus/values/values.dart';
import 'package:url_launcher/url_launcher.dart';

const kDuration = Duration(milliseconds: 600);

/// Opens [url]. Web links open in a new tab; mailto: and tel: links stay on
/// the page and hand over to the mail or phone app.
Future<bool> openUrlLink(String url) async {
  final uri = Uri.tryParse(url);
  if (uri == null) return false;
  final isWebLink = uri.scheme == 'http' || uri.scheme == 'https';
  try {
    return await launchUrl(
      uri,
      webOnlyWindowName: isWebLink ? '_blank' : '_self',
    );
  } catch (_) {
    return false;
  }
}

/// mailto: link with a subject. Spaces are encoded as %20, which every mail
/// app reads correctly (Uri.queryParameters would turn them into "+").
String mailtoLink({String subject = StringConst.EMAIL_SUBJECT}) {
  return 'mailto:${StringConst.DEV_EMAIL}?subject=${Uri.encodeComponent(subject)}';
}

/// Gmail compose window in the browser, for visitors without a mail app.
String gmailComposeLink({String subject = StringConst.EMAIL_SUBJECT}) {
  return '${StringConst.GMAIL_URL}&su=${Uri.encodeComponent(subject)}';
}

/// WhatsApp chat link with a ready-made first message.
String whatsAppLink() {
  final phone = StringConst.WHATSAPP_NUMBER.replaceAll(RegExp(r'[^\d]'), '');
  return 'https://wa.me/$phone?text=${Uri.encodeComponent(StringConst.WHATSAPP_MESSAGE)}';
}

/// Copies [text] and confirms with a short snack bar.
Future<void> copyToClipboard(
  BuildContext context,
  String text, {
  String message = 'Copied to clipboard',
}) async {
  await Clipboard.setData(ClipboardData(text: text));
  if (!context.mounted) return;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
}

scrollToSection(BuildContext context) {
  Scrollable.ensureVisible(
    context,
    duration: const Duration(milliseconds: 700),
    curve: Curves.easeInOutCubic,
  );
}
