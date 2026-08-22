import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gms_app/presentation/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';

class AppAvatar extends StatelessWidget {
  final String initials;
  final Color color;
  final double size;
  final String? imageUrl;
  final bool? online;
  final bool live;

  const AppAvatar({
    super.key,
    required this.initials,
    required this.color,
    this.size = 44,
    this.imageUrl,
    this.online,
    this.live = false,
  });

  @override
  Widget build(BuildContext context) {
    final ring = live ? AppColors.live : (online == true ? AppColors.online : AppColors.slate300);
    final showRing = online != null || live;
    final url = imageUrl?.trim();
    final hasImage = url != null && url.isNotEmpty;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              boxShadow: [
                if (showRing && (online == true || live))
                  BoxShadow(color: ring.withValues(alpha: 0.45), blurRadius: 0, spreadRadius: 3)
                else
                  BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 4, offset: const Offset(0, 1)),
              ],
            ),
            clipBehavior: Clip.hardEdge,
            alignment: Alignment.center,
            child: hasImage
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(size / 2),
                    child: CachedNetworkImage(
                      imageUrl: url,
                      width: size,
                      height: size,
                      fit: BoxFit.cover,
                      errorWidget: (_, _, _) => _Initials(initials: initials, size: size),
                    ),
                  )
                : _Initials(initials: initials, size: size),
          ),
          if (live)
            Positioned(
              right: -1,
              bottom: -1,
              child: Container(
                width: size * 0.28,
                height: size * 0.28,
                decoration: BoxDecoration(
                  color: AppColors.live,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Center(
                  child: Container(
                    width: 4,
                    height: 4,
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  ),
                ),
              ),
            )
          else if (online == true)
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: size * 0.26,
                height: size * 0.26,
                decoration: BoxDecoration(
                  color: AppColors.online,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Initials extends StatelessWidget {
  final String initials;
  final double size;

  const _Initials({required this.initials, required this.size});

  @override
  Widget build(BuildContext context) {
    return Text(
      initials,
      style: GoogleFonts.dmSans(
        fontSize: size * 0.36,
        fontWeight: FontWeight.w700,
        color: Colors.white,
        letterSpacing: 0.5,
      ),
    );
  }
}
