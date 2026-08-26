import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gms_app/di/di.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/domain/use_cases/logout_use_case.dart';
import 'package:gms_app/presentation/screens/profile/bloc/profile_bloc.dart';
import 'package:gms_app/presentation/screens/profile/privacy_screen.dart';
import 'package:gms_app/presentation/screens/profile/settings_screen.dart';
import 'package:gms_app/presentation/screens/root/bloc/location_sync/location_sync_bloc.dart';
import 'package:gms_app/presentation/theme/app_colors.dart';
import 'package:gms_app/presentation/util/user_style.dart';
import 'package:gms_app/presentation/widgets/app_avatar.dart';
import 'package:gms_app/presentation/widgets/gradient_button.dart';
import 'package:gms_app/presentation/widgets/section_card.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

@RoutePage()
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => ProfileBloc()..add(const ProfileStarted()), child: const _ProfileView());
  }
}

class _ProfileView extends StatelessWidget {
  const _ProfileView();

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.paddingOf(context).bottom + 88;
    final sharing = context.watch<LocationSyncBloc>().state.isSyncing;

    return MultiBlocListener(
      listeners: [
        BlocListener<ProfileBloc, ProfileState>(
          listenWhen: (previous, current) => previous.feedback != current.feedback && current.feedback != null,
          listener: (context, state) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.feedback!)));
            context.read<ProfileBloc>().add(const ProfileFeedbackCleared());
          },
        ),
      ],
      child: Scaffold(
        backgroundColor: AppColors.canvas,
        body: ListView(
          padding: EdgeInsets.only(bottom: bottom),
          children: [
            Container(
              padding: EdgeInsets.fromLTRB(20, MediaQuery.paddingOf(context).top + 16, 20, 20),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(bottom: BorderSide(color: AppColors.hairline)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('My Profile', style: Theme.of(context).textTheme.displaySmall),
                  const SizedBox(height: 20),
                  BlocBuilder<ProfileBloc, ProfileState>(
                    builder: (context, state) {
                      final user = switch (state.user) {
                        SuccessDataState<User>(:final data) => data,
                        _ => null,
                      };
                      final isLoading = state.user is LoadingDataState<User>;
                      final isUploading = state.isUploadingAvatar;

                      return Row(
                        children: [
                          GestureDetector(
                            onTap: isUploading ? null : () => _pickAndUploadAvatar(context),
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                if (isLoading || user == null)
                                  Container(
                                    width: 72,
                                    height: 72,
                                    decoration: const BoxDecoration(color: AppColors.slate300, shape: BoxShape.circle),
                                    child: isUploading || isLoading
                                        ? const Padding(
                                            padding: EdgeInsets.all(20),
                                            child: CircularProgressIndicator(strokeWidth: 2),
                                          )
                                        : null,
                                  )
                                else
                                  Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      AppAvatar(
                                        initials: user.initials,
                                        color: user.avatarColor,
                                        imageUrl: user.avatarUrl,
                                        size: 72,
                                        live: true,
                                      ),
                                      if (isUploading)
                                        Container(
                                          width: 72,
                                          height: 72,
                                          decoration: BoxDecoration(
                                            color: Colors.black.withValues(alpha: 0.35),
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Padding(
                                            padding: EdgeInsets.all(22),
                                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                          ),
                                        ),
                                    ],
                                  ),
                                Positioned(
                                  right: -2,
                                  bottom: -2,
                                  child: Container(
                                    width: 24,
                                    height: 24,
                                    decoration: BoxDecoration(
                                      color: AppColors.primary,
                                      shape: BoxShape.circle,
                                      border: Border.all(color: Colors.white, width: 2),
                                    ),
                                    child: const Icon(Icons.edit_rounded, size: 11, color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: GestureDetector(
                              onTap: user == null || state.isUpdatingUsername
                                  ? null
                                  : () => _showChangeUsernameSheet(context, user),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Flexible(
                                        child: Text(
                                          user?.displayName ?? 'Loading…',
                                          style: GoogleFonts.dmSans(
                                            fontSize: 20,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.text,
                                          ),
                                        ),
                                      ),
                                      if (user != null) ...[
                                        const SizedBox(width: 6),
                                        const Icon(Icons.edit_rounded, size: 16, color: AppColors.muted),
                                      ],
                                    ],
                                  ),
                                  Text(
                                    user != null ? '@${user.login.isNotEmpty ? user.login : user.username}' : '',
                                    style: GoogleFonts.inter(fontSize: 13, color: AppColors.muted),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: sharing ? AppColors.primarySoft : AppColors.canvas,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: sharing ? AppColors.primaryRing : AppColors.border),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: sharing ? AppColors.live : AppColors.offline,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                sharing ? 'Sharing Live Location' : 'Location Sharing Off',
                                style: GoogleFonts.dmSans(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.text,
                                ),
                              ),
                              Text(
                                sharing ? 'Friends can see your location' : 'Your location is hidden',
                                style: GoogleFonts.inter(fontSize: 12, color: AppColors.muted),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SectionCard(
              child: Column(
                children: [
                  MenuRow(
                    icon: Icons.badge_outlined,
                    label: 'Change username',
                    onTap: () {
                      final user = switch (context.read<ProfileBloc>().state.user) {
                        SuccessDataState<User>(:final data) => data,
                        _ => null,
                      };
                      if (user == null) return;
                      _showChangeUsernameSheet(context, user);
                    },
                  ),
                  const HairlineDivider(),
                  MenuRow(
                    icon: Icons.notifications_none_rounded,
                    label: 'Notifications',
                    onTap: () => _comingSoon(context),
                  ),
                  const HairlineDivider(),
                  MenuRow(
                    icon: Icons.shield_outlined,
                    label: 'Privacy',
                    onTap: () =>
                        Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const PrivacyScreen())),
                  ),
                  const HairlineDivider(),
                  MenuRow(
                    icon: Icons.map_outlined,
                    label: 'Map Preferences',
                    onTap: () =>
                        Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const SettingsScreen())),
                  ),
                  const HairlineDivider(),
                  MenuRow(icon: Icons.help_outline_rounded, label: 'Help & Support', onTap: () => _comingSoon(context)),
                  const HairlineDivider(),
                  MenuRow(
                    icon: Icons.logout_rounded,
                    label: 'Log Out',
                    danger: true,
                    onTap: () => getIt<LogoutUseCase>().call(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showChangeUsernameSheet(BuildContext context, User user) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (sheetContext) => BlocProvider.value(
        value: context.read<ProfileBloc>(),
        child: _ChangeUsernameSheet(initialUsername: user.username.isNotEmpty ? user.username : user.displayName),
      ),
    );
  }

  Future<void> _pickAndUploadAvatar(BuildContext context) async {
    final source = kIsWeb ? ImageSource.gallery : await _chooseImageSource(context);
    if (source == null || !context.mounted) return;

    final picker = ImagePicker();
    final file = await picker.pickImage(source: source, maxWidth: 2048, maxHeight: 2048, imageQuality: 90);
    if (file == null || !context.mounted) return;

    final mimeType = file.mimeType ?? _mimeFromPath(file.path);
    context.read<ProfileBloc>().add(ProfileAvatarUpdateRequested(await file.readAsBytes(), mimeType: mimeType));
  }

  Future<ImageSource?> _chooseImageSource(BuildContext context) {
    return showModalBottomSheet<ImageSource>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo_camera_outlined),
                title: const Text('Camera'),
                onTap: () => Navigator.of(context).pop(ImageSource.camera),
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: const Text('Gallery'),
                onTap: () => Navigator.of(context).pop(ImageSource.gallery),
              ),
            ],
          ),
        );
      },
    );
  }

  String? _mimeFromPath(String path) {
    final lower = path.toLowerCase();
    if (lower.endsWith('.jpg') || lower.endsWith('.jpeg')) return 'image/jpeg';
    if (lower.endsWith('.png')) return 'image/png';
    if (lower.endsWith('.webp')) return 'image/webp';
    if (lower.endsWith('.gif')) return 'image/gif';
    return null;
  }

  void _comingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Coming soon')));
  }
}

class _ChangeUsernameSheet extends StatefulWidget {
  final String initialUsername;

  const _ChangeUsernameSheet({required this.initialUsername});

  @override
  State<_ChangeUsernameSheet> createState() => _ChangeUsernameSheetState();
}

class _ChangeUsernameSheetState extends State<_ChangeUsernameSheet> {
  late final TextEditingController _controller = TextEditingController(text: widget.initialUsername);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    final username = _controller.text.trim();
    if (username.isEmpty) return;
    if (username == widget.initialUsername.trim()) {
      Navigator.of(context).pop();
      return;
    }
    context.read<ProfileBloc>().add(ProfileUsernameUpdateRequested(username));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.fromLTRB(24, 12, 24, bottomInset + 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(color: AppColors.slate300, borderRadius: BorderRadius.circular(999)),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Change username',
                style: GoogleFonts.dmSans(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.text),
              ),
              const SizedBox(height: 8),
              Text(
                'This is the name friends see on the map.',
                style: GoogleFonts.inter(fontSize: 14, color: AppColors.muted),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _controller,
                autofocus: true,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _save(),
                style: GoogleFonts.inter(fontSize: 14, color: AppColors.text),
                decoration: const InputDecoration(
                  hintText: 'Username',
                  prefixIcon: Icon(Icons.person_outline_rounded, color: AppColors.slate400, size: 20),
                ),
              ),
              const SizedBox(height: 20),
              GradientButton(
                label: 'Save',
                loading: state.isUpdatingUsername,
                onPressed: _save,
                icon: Icons.check_rounded,
              ),
            ],
          ),
        );
      },
    );
  }
}
