import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:gms_app/config.dart' as app_config;
import 'package:gms_app/generated/l10n.dart';
import 'package:gms_app/presentation/theme/app_colors.dart';
import 'package:gms_app/presentation/widgets/gradient_button.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

@RoutePage()
class AppOutdatedScreen extends StatelessWidget {
  const AppOutdatedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: AppColors.loginGradient,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.15),
                        blurRadius: 24,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.system_update_rounded, size: 40, color: AppColors.primary),
                ),
                const SizedBox(height: 32),
                Text(
                  s.appOutdatedTitle,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.dmSans(fontSize: 28, fontWeight: FontWeight.w700, color: AppColors.text),
                ),
                const SizedBox(height: 12),
                Text(
                  s.appOutdatedBody,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.dmSans(fontSize: 16, height: 1.5, color: AppColors.muted),
                ),
                const SizedBox(height: 40),
                GradientButton(
                  label: s.downloadUpdate,
                  icon: Icons.download_rounded,
                  onPressed: () => launchUrl(Uri.parse(app_config.Config.downloadUrl), mode: LaunchMode.externalApplication),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
