import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constants/app_constants.dart';
import 'resume_download_stub.dart'
    if (dart.library.js_interop) 'resume_download_web.dart';

/// Utilities for launching external URLs, copying contact details, and
/// downloading the configured resume PDF asset.
class UrlLauncherUtils {
  UrlLauncherUtils._();

  static Future<void> openExternalUrl(
    BuildContext context,
    String url,
  ) async {
    final uri = Uri.tryParse(url);
    if (uri == null) {
      _showFeedback(context, 'Invalid URL configured.');
      return;
    }

    final launched = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
      webOnlyWindowName: '_blank',
    );
    if (!launched && context.mounted) {
      _showFeedback(context, 'Unable to open link: $url');
    }
  }

  static Future<void> openEmail(BuildContext context, String email) async {
    final uri = Uri(
      scheme: 'mailto',
      path: email,
      queryParameters: const <String, String>{
        'subject': 'Connecting via your portfolio',
      },
    );
    final launched = await launchUrl(uri);
    if (!launched && context.mounted) {
      await copyToClipboard(
        context,
        email,
        feedbackMessage: 'Email copied to clipboard: $email',
      );
    }
  }

  static Future<void> copyToClipboard(
    BuildContext context,
    String value, {
    String? feedbackMessage,
  }) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (context.mounted) {
      _showFeedback(context, feedbackMessage ?? 'Copied to clipboard: $value');
    }
  }

  static Future<void> downloadResume(BuildContext context) async {
    const externalUrl = AppConstants.resumeExternalUrl;
    if (externalUrl.isNotEmpty) {
      await openExternalUrl(context, externalUrl);
      return;
    }

    try {
      final data = await rootBundle.load(AppConstants.resumeAssetPath);
      final bytes = data.buffer.asUint8List();
      final downloaded = await triggerPdfDownload(
        bytes: bytes,
        fileName: AppConstants.resumeDownloadFileName,
      );
      if (!downloaded && context.mounted) {
        _showFeedback(
          context,
          'Resume asset loaded (${(bytes.lengthInBytes / 1024).toStringAsFixed(0)} KB).',
        );
      }
    } catch (_) {
      if (context.mounted) {
        _showFeedback(
          context,
          'Resume PDF not attached yet. Place ${AppConstants.resumeDownloadFileName} '
          'in assets/resume/ or email ${AppConstants.email}.',
        );
      }
    }
  }

  static void _showFeedback(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 3),
        ),
      );
  }
}
