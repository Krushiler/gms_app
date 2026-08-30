import 'package:flutter/material.dart';
import 'package:gms_app/generated/l10n.dart';
import 'package:gms_app/presentation/theme/app_colors.dart';
import 'package:gms_app/presentation/widgets/section_card.dart';
import 'package:google_fonts/google_fonts.dart';

class PrivacyScreen extends StatefulWidget {
  const PrivacyScreen({super.key});

  @override
  State<PrivacyScreen> createState() => _PrivacyScreenState();
}

class _PrivacyScreenState extends State<PrivacyScreen> {
  String shareMode = 'friends';
  bool ghostMode = false;
  bool precise = true;
  bool temporary = false;
  String tempDuration = '1h';

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final durations = {
      '30m': s.duration30m,
      '1h': s.duration1h,
      '2h': s.duration2h,
      '8h': s.duration8h,
    };

    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: Column(
        children: [
          _SubpageHeader(title: s.privacy, onBack: () => Navigator.of(context).pop()),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: ghostMode ? AppColors.text : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: ghostMode ? Colors.white.withValues(alpha: 0.1) : AppColors.hairline,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(Icons.visibility_off_outlined, color: ghostMode ? Colors.white : AppColors.muted),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              s.ghostMode,
                              style: GoogleFonts.dmSans(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: ghostMode ? Colors.white : AppColors.text,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              ghostMode ? s.ghostModeOn : s.friendsCanSeeYourLocation,
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                color: ghostMode ? Colors.white.withValues(alpha: 0.6) : AppColors.muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Switch(value: ghostMode, onChanged: (value) => setState(() => ghostMode = value)),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                SectionCard(
                  margin: EdgeInsets.zero,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SectionHeader(title: s.shareLocationWith),
                      _ShareOption(
                        icon: Icons.visibility_outlined,
                        label: s.everyone,
                        desc: s.everyoneDesc,
                        selected: shareMode == 'everyone',
                        onTap: () => setState(() => shareMode = 'everyone'),
                      ),
                      const HairlineDivider(),
                      _ShareOption(
                        icon: Icons.people_outline_rounded,
                        label: s.friendsOnly,
                        desc: s.friendsOnlyDesc,
                        selected: shareMode == 'friends',
                        onTap: () => setState(() => shareMode = 'friends'),
                      ),
                      const HairlineDivider(),
                      _ShareOption(
                        icon: Icons.visibility_off_outlined,
                        label: s.selectedFriends,
                        desc: s.selectedFriendsDesc,
                        selected: shareMode == 'selected',
                        onTap: () => setState(() => shareMode = 'selected'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                SectionCard(
                  margin: EdgeInsets.zero,
                  child: Column(
                    children: [
                      MenuRow(
                        icon: Icons.location_on_outlined,
                        label: s.preciseLocation,
                        trailing: Switch(value: precise, onChanged: (value) => setState(() => precise = value)),
                      ),
                      const HairlineDivider(),
                      MenuRow(
                        icon: Icons.schedule_rounded,
                        label: s.temporarySharing,
                        trailing: Switch(value: temporary, onChanged: (value) => setState(() => temporary = value)),
                      ),
                      if (temporary)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                s.stopSharingAfter,
                                style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.slate400),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  for (final entry in durations.entries) ...[
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () => setState(() => tempDuration = entry.key),
                                        child: Container(
                                          height: 36,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: tempDuration == entry.key ? AppColors.primary : AppColors.hairline,
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                          child: Text(
                                            entry.value,
                                            style: GoogleFonts.dmSans(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
                                              color: tempDuration == entry.key ? Colors.white : AppColors.muted,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    if (entry.key != '8h') const SizedBox(width: 8),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                SectionCard(
                  margin: EdgeInsets.zero,
                  child: MenuRow(icon: Icons.block_rounded, label: s.blockedUsers, danger: true, value: '0'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ShareOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final String desc;
  final bool selected;
  final VoidCallback onTap;

  const _ShareOption({
    required this.icon,
    required this.label,
    required this.desc,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: selected ? AppColors.primarySoft : AppColors.hairline,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 18, color: selected ? AppColors.primary : AppColors.slate400),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: GoogleFonts.dmSans(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.text),
                  ),
                  Text(desc, style: GoogleFonts.inter(fontSize: 12, color: AppColors.slate400)),
                ],
              ),
            ),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: selected ? AppColors.primary : AppColors.slate300, width: 2),
              ),
              child: selected
                  ? Center(
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

class _SubpageHeader extends StatelessWidget {
  final String title;
  final VoidCallback onBack;

  const _SubpageHeader({required this.title, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(8, MediaQuery.paddingOf(context).top + 12, 20, 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: AppColors.hairline)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: onBack,
            icon: const Icon(Icons.chevron_left_rounded, size: 28, color: AppColors.primary),
          ),
          Text(title, style: Theme.of(context).textTheme.headlineMedium),
        ],
      ),
    );
  }
}
