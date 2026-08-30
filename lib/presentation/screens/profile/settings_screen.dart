import 'package:flutter/material.dart';
import 'package:gms_app/di/di.dart';
import 'package:gms_app/domain/use_cases/logout_use_case.dart';
import 'package:gms_app/generated/l10n.dart';
import 'package:gms_app/presentation/screens/profile/privacy_screen.dart';
import 'package:gms_app/presentation/theme/app_colors.dart';
import 'package:gms_app/presentation/widgets/section_card.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notifFriends = true;
  bool notifLocation = true;
  bool notifMessages = true;
  bool darkMode = false;
  String mapDefault = 'standard';

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.fromLTRB(8, MediaQuery.paddingOf(context).top + 12, 20, 16),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: AppColors.hairline)),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.chevron_left_rounded, size: 28, color: AppColors.primary),
                ),
                Text(s.settings, style: Theme.of(context).textTheme.headlineMedium),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 40),
              children: [
                SectionHeader(title: s.account),
                SectionCard(
                  child: Column(
                    children: [
                      MenuRow(icon: Icons.person_outline_rounded, label: s.editProfile, onTap: _comingSoon),
                      const HairlineDivider(),
                      MenuRow(icon: Icons.mail_outline_rounded, label: s.email, value: s.emailPlaceholder),
                      const HairlineDivider(),
                      MenuRow(icon: Icons.smartphone_rounded, label: s.phoneNumber, value: s.phonePlaceholder),
                    ],
                  ),
                ),
                SectionHeader(title: s.notifications),
                SectionCard(
                  child: Column(
                    children: [
                      MenuRow(
                        icon: Icons.notifications_none_rounded,
                        label: s.friendRequests,
                        trailing: Switch(value: notifFriends, onChanged: (v) => setState(() => notifFriends = v)),
                      ),
                      const HairlineDivider(),
                      MenuRow(
                        icon: Icons.map_outlined,
                        label: s.locationShares,
                        trailing: Switch(value: notifLocation, onChanged: (v) => setState(() => notifLocation = v)),
                      ),
                      const HairlineDivider(),
                      MenuRow(
                        icon: Icons.mail_outline_rounded,
                        label: s.messages,
                        trailing: Switch(value: notifMessages, onChanged: (v) => setState(() => notifMessages = v)),
                      ),
                    ],
                  ),
                ),
                SectionHeader(title: s.privacy),
                SectionCard(
                  child: MenuRow(
                    icon: Icons.shield_outlined,
                    label: s.privacySettings,
                    onTap: () =>
                        Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const PrivacyScreen())),
                  ),
                ),
                SectionHeader(title: s.navMap),
                SectionCard(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 13, 20, 12),
                        child: Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: AppColors.hairline,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(Icons.map_outlined, size: 18, color: AppColors.muted),
                            ),
                            const SizedBox(width: 14),
                            Text(
                              s.defaultMapStyle,
                              style: GoogleFonts.dmSans(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                color: AppColors.text,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(70, 0, 20, 14),
                        child: Row(
                          children: [
                            for (final style in ['standard', 'satellite']) ...[
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => setState(() => mapDefault = style),
                                  child: Container(
                                    height: 36,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: mapDefault == style ? AppColors.primary : AppColors.hairline,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Text(
                                      style == 'standard' ? s.mapStyleStandard : s.mapStyleSatellite,
                                      style: GoogleFonts.dmSans(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: mapDefault == style ? Colors.white : AppColors.muted,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              if (style == 'standard') const SizedBox(width: 10),
                            ],
                          ],
                        ),
                      ),
                      const HairlineDivider(),
                      MenuRow(
                        icon: Icons.dark_mode_outlined,
                        label: s.darkMode,
                        trailing: Switch(value: darkMode, onChanged: (v) => setState(() => darkMode = v)),
                      ),
                    ],
                  ),
                ),
                SectionHeader(title: s.support),
                SectionCard(
                  child: Column(
                    children: [
                      MenuRow(icon: Icons.help_outline_rounded, label: s.helpAndSupport, onTap: _comingSoon),
                      const HairlineDivider(),
                      MenuRow(icon: Icons.mail_outline_rounded, label: s.sendFeedback, onTap: _comingSoon),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                SectionCard(
                  child: MenuRow(
                    icon: Icons.logout_rounded,
                    label: s.logOut,
                    danger: true,
                    onTap: () => getIt<LogoutUseCase>().call(),
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: Text(s.appVersion('1.0.0'), style: GoogleFonts.dmMono(fontSize: 12, color: AppColors.slate300)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _comingSoon() {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(S.of(context).comingSoon)));
  }
}
