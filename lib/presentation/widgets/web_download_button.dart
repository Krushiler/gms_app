import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:gms_app/config.dart' as app_config;
import 'package:gms_app/generated/l10n.dart';
import 'package:gms_app/presentation/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> launchAppDownload() => launchUrl(
  Uri.parse(app_config.Config.downloadUrl),
  mode: LaunchMode.externalApplication,
);

class WebDownloadOutlineButton extends StatelessWidget {
  const WebDownloadOutlineButton({super.key});

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) return const SizedBox.shrink();

    final s = S.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Material(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: AppColors.border, width: 1.5),
        ),
        child: InkWell(
          onTap: launchAppDownload,
          borderRadius: BorderRadius.circular(14),
          child: SizedBox(
            height: 50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.download_rounded, size: 22, color: AppColors.text),
                const SizedBox(width: 8),
                Text(
                  s.downloadApp,
                  style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.text),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
