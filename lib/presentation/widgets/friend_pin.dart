import 'package:flutter/material.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/presentation/util/user_style.dart';
import 'package:gms_app/presentation/widgets/app_avatar.dart';

class FriendPin extends StatelessWidget {
  final FriendLocation friend;
  final bool selected;

  const FriendPin({super.key, required this.friend, required this.selected});

  @override
  Widget build(BuildContext context) {
    final user = friend.user;
    return AnimatedScale(
      scale: selected ? 1.12 : 1,
      duration: const Duration(milliseconds: 150),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 3),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: selected ? 0.3 : 0.22),
              blurRadius: selected ? 16 : 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        alignment: Alignment.center,
        child: AppAvatar(initials: user.initials, color: user.avatarColor, imageUrl: user.avatarUrl, size: 44),
      ),
    );
  }
}
