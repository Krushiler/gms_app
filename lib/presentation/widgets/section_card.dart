import 'package:flutter/material.dart';
import 'package:gms_app/presentation/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';

class SectionCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry margin;

  const SectionCard({super.key, required this.child, this.margin = const EdgeInsets.symmetric(horizontal: 16)});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: margin,
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.antiAlias,
        child: child,
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final int? count;

  const SectionHeader({super.key, required this.title, this.count});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title.toUpperCase(),
              style: GoogleFonts.dmSans(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.slate400,
                letterSpacing: 0.8,
              ),
            ),
          ),
          if (count != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(color: AppColors.hairline, borderRadius: BorderRadius.circular(10)),
              child: Text(
                '$count',
                style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.muted),
              ),
            ),
        ],
      ),
    );
  }
}

class MenuRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final bool danger;
  final Widget? trailing;
  final String? value;

  const MenuRow({
    super.key,
    required this.icon,
    required this.label,
    this.onTap,
    this.danger = false,
    this.trailing,
    this.value,
  });

  @override
  Widget build(BuildContext context) {
    final iconColor = danger ? AppColors.danger : AppColors.muted;
    final labelColor = danger ? AppColors.danger : AppColors.text;

    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: danger ? AppColors.dangerSoft : AppColors.hairline,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 18, color: iconColor),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.dmSans(fontSize: 15, fontWeight: FontWeight.w500, color: labelColor),
              ),
            ),
            if (trailing != null)
              trailing!
            else if (value != null) ...[
              Text(value!, style: GoogleFonts.inter(fontSize: 14, color: AppColors.slate400)),
              const SizedBox(width: 6),
              const Icon(Icons.chevron_right_rounded, size: 18, color: AppColors.slate300),
            ] else if (!danger)
              const Icon(Icons.chevron_right_rounded, size: 18, color: AppColors.slate300),
          ],
        ),
      ),
    );
  }
}

class HairlineDivider extends StatelessWidget {
  final double indent;

  const HairlineDivider({super.key, this.indent = 70});

  @override
  Widget build(BuildContext context) {
    return Divider(height: 1, thickness: 1, color: AppColors.hairline, indent: indent);
  }
}
