import 'package:flutter/material.dart';
import 'package:gms_app/di/di.dart';
import 'package:gms_app/domain/use_cases/logout_use_case.dart';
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
                Text('Settings', style: Theme.of(context).textTheme.headlineMedium),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 40),
              children: [
                const SectionHeader(title: 'Account'),
                SectionCard(
                  child: Column(
                    children: [
                      MenuRow(icon: Icons.person_outline_rounded, label: 'Edit Profile', onTap: _comingSoon),
                      const HairlineDivider(),
                      const MenuRow(icon: Icons.mail_outline_rounded, label: 'Email', value: 'you@example.com'),
                      const HairlineDivider(),
                      const MenuRow(icon: Icons.smartphone_rounded, label: 'Phone Number', value: '+1 (555) 000'),
                    ],
                  ),
                ),
                const SectionHeader(title: 'Notifications'),
                SectionCard(
                  child: Column(
                    children: [
                      MenuRow(
                        icon: Icons.notifications_none_rounded,
                        label: 'Friend requests',
                        trailing: Switch(value: notifFriends, onChanged: (v) => setState(() => notifFriends = v)),
                      ),
                      const HairlineDivider(),
                      MenuRow(
                        icon: Icons.map_outlined,
                        label: 'Location shares',
                        trailing: Switch(value: notifLocation, onChanged: (v) => setState(() => notifLocation = v)),
                      ),
                      const HairlineDivider(),
                      MenuRow(
                        icon: Icons.mail_outline_rounded,
                        label: 'Messages',
                        trailing: Switch(value: notifMessages, onChanged: (v) => setState(() => notifMessages = v)),
                      ),
                    ],
                  ),
                ),
                const SectionHeader(title: 'Privacy'),
                SectionCard(
                  child: MenuRow(
                    icon: Icons.shield_outlined,
                    label: 'Privacy Settings',
                    onTap: () =>
                        Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const PrivacyScreen())),
                  ),
                ),
                const SectionHeader(title: 'Map'),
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
                              'Default map style',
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
                                      style[0].toUpperCase() + style.substring(1),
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
                        label: 'Dark mode',
                        trailing: Switch(value: darkMode, onChanged: (v) => setState(() => darkMode = v)),
                      ),
                    ],
                  ),
                ),
                const SectionHeader(title: 'Support'),
                SectionCard(
                  child: Column(
                    children: [
                      MenuRow(icon: Icons.help_outline_rounded, label: 'Help & Support', onTap: _comingSoon),
                      const HairlineDivider(),
                      MenuRow(icon: Icons.mail_outline_rounded, label: 'Send Feedback', onTap: _comingSoon),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                SectionCard(
                  child: MenuRow(
                    icon: Icons.logout_rounded,
                    label: 'Log Out',
                    danger: true,
                    onTap: () => getIt<LogoutUseCase>().call(),
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: Text('GMS v1.0.0', style: GoogleFonts.dmMono(fontSize: 12, color: AppColors.slate300)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _comingSoon() {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Coming soon')));
  }
}
