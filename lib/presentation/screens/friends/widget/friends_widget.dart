import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/generated/l10n.dart';
import 'package:gms_app/presentation/screens/chat/chat_screen.dart';
import 'package:gms_app/presentation/screens/friends/bloc/friends_bloc.dart';
import 'package:gms_app/presentation/screens/location_history/location_history_screen.dart';
import 'package:gms_app/presentation/theme/app_colors.dart';
import 'package:gms_app/presentation/util/user_style.dart';
import 'package:gms_app/presentation/widgets/app_avatar.dart';
import 'package:gms_app/presentation/widgets/gradient_button.dart';
import 'package:gms_app/presentation/widgets/section_card.dart';
import 'package:google_fonts/google_fonts.dart';

class FriendsWidget extends StatefulWidget {
  const FriendsWidget({super.key});

  @override
  State<FriendsWidget> createState() => _FriendsWidgetState();
}

class _FriendsWidgetState extends State<FriendsWidget> {
  final searchController = TextEditingController();
  String query = '';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<User> _filter(List<User> users) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return users;
    return users
        .where((user) => user.displayName.toLowerCase().contains(q) || user.login.toLowerCase().contains(q))
        .toList();
  }

  void _showAddFriendSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (sheetContext) => BlocProvider.value(value: context.read<FriendsBloc>(), child: const _AddFriendSheet()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.paddingOf(context).bottom + 72;
    final s = S.of(context);

    return BlocListener<FriendsBloc, FriendsState>(
      listenWhen: (previous, current) => previous.feedback != current.feedback && current.feedback != null,
      listener: (context, state) {
        if (state.feedback != null) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.feedback!)));
          context.read<FriendsBloc>().add(FriendsEvent.feedbackCleared());
        }
      },
      child: BlocBuilder<FriendsBloc, FriendsState>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: AppColors.canvas,
            body: Column(
              children: [
                _FriendsHeader(
                  controller: searchController,
                  onSearch: (value) => setState(() => query = value),
                  onAddFriend: _showAddFriendSheet,
                ),
                Expanded(
                  child: RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () async {
                      context.read<FriendsBloc>().add(FriendsEvent.started());
                    },
                    child: CustomScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        ..._section(
                          title: s.friends,
                          state: state.friends,
                          emptyLabel: query.isEmpty ? s.noFriendsYet : s.noFriendsFound(query),
                          filter: _filter,
                          tileBuilder: (user) => _FriendTile(
                            friend: user,
                            isLoading: state.actingOnUserId == user.id,
                          ),
                        ),
                        ..._section(
                          title: s.incoming,
                          state: state.incomingFriends,
                          emptyLabel: s.noIncomingRequests,
                          filter: _filter,
                          tileBuilder: (user) => _IncomingTile(user: user, isLoading: state.actingOnUserId == user.id),
                        ),
                        ..._section(
                          title: s.outgoing,
                          state: state.outgoingFriends,
                          emptyLabel: s.noOutgoingRequests,
                          filter: _filter,
                          tileBuilder: (user) => _OutgoingTile(user: user, isLoading: state.actingOnUserId == user.id),
                        ),
                        SliverToBoxAdapter(child: SizedBox(height: bottom)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  List<Widget> _section({
    required String title,
    required DataState<List<User>> state,
    required String emptyLabel,
    required List<User> Function(List<User>) filter,
    required Widget Function(User user) tileBuilder,
  }) {
    return [
      SliverToBoxAdapter(
        child: SectionHeader(
          title: title,
          count: switch (state) {
            SuccessDataState(:final data) => filter(data).length,
            _ => null,
          },
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.only(bottom: 8),
        sliver: state.when(
          loading: () => const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Center(child: CircularProgressIndicator()),
            ),
          ),
          success: (data) {
            final friends = filter(data);
            if (friends.isEmpty) {
              return SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                  child: _EmptyHint(label: emptyLabel),
                ),
              );
            }
            return SliverToBoxAdapter(
              child: SectionCard(
                child: Column(
                  children: [
                    for (var i = 0; i < friends.length; i++) ...[
                      tileBuilder(friends[i]),
                      if (i < friends.length - 1) const HairlineDivider(indent: 80),
                    ],
                  ],
                ),
              ),
            );
          },
          error: (error) => SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Text(error, style: GoogleFonts.inter(color: AppColors.danger, fontSize: 13)),
            ),
          ),
        ),
      ),
    ];
  }
}

class _FriendsHeader extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onSearch;
  final VoidCallback onAddFriend;

  const _FriendsHeader({required this.controller, required this.onSearch, required this.onAddFriend});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Container(
      padding: EdgeInsets.fromLTRB(20, MediaQuery.paddingOf(context).top + 16, 20, 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: AppColors.hairline)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: Text(s.friends, style: Theme.of(context).textTheme.displaySmall)),
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(12)),
                child: IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: onAddFriend,
                  icon: const Icon(Icons.person_add_alt_1_rounded, color: Colors.white, size: 18),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 40,
            child: TextField(
              controller: controller,
              onChanged: onSearch,
              style: GoogleFonts.inter(fontSize: 14, color: AppColors.text),
              decoration: InputDecoration(
                hintText: s.searchFriends,
                prefixIcon: const Icon(Icons.search_rounded, color: AppColors.slate400, size: 20),
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AddFriendSheet extends StatefulWidget {
  const _AddFriendSheet();

  @override
  State<_AddFriendSheet> createState() => _AddFriendSheetState();
}

class _AddFriendSheetState extends State<_AddFriendSheet> {
  final loginController = TextEditingController();

  @override
  void dispose() {
    loginController.dispose();
    super.dispose();
  }

  void _sendRequest() {
    final login = loginController.text.trim();
    if (login.isEmpty) return;
    context.read<FriendsBloc>().add(FriendsEvent.friendRequestSent(login));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final s = S.of(context);

    return BlocBuilder<FriendsBloc, FriendsState>(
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
                s.addFriend,
                style: GoogleFonts.dmSans(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.text),
              ),
              const SizedBox(height: 8),
              Text(
                s.addFriendHint,
                style: GoogleFonts.inter(fontSize: 14, color: AppColors.muted),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: loginController,
                autofocus: true,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _sendRequest(),
                style: GoogleFonts.inter(fontSize: 14, color: AppColors.text),
                decoration: InputDecoration(
                  hintText: s.friendLogin,
                  prefixIcon: const Icon(Icons.alternate_email_rounded, color: AppColors.slate400, size: 20),
                ),
              ),
              const SizedBox(height: 20),
              GradientButton(
                label: s.sendRequest,
                loading: state.isSendingInvite,
                onPressed: _sendRequest,
                icon: Icons.send_rounded,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _UserInfoRow extends StatelessWidget {
  final User user;
  final String? subtitle;

  const _UserInfoRow({required this.user, this.subtitle});

  @override
  Widget build(BuildContext context) {
    final detail = subtitle ??
        (user.login.isNotEmpty && user.login != user.displayName ? '@${user.login}' : null);

    return Row(
      children: [
        AppAvatar(initials: user.initials, color: user.avatarColor, imageUrl: user.avatarUrl, size: 48),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                user.displayName,
                style: GoogleFonts.dmSans(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.text),
              ),
              if (detail != null) Text(detail, style: GoogleFonts.inter(fontSize: 12, color: AppColors.muted)),
            ],
          ),
        ),
      ],
    );
  }
}

class _FriendTile extends StatelessWidget {
  final User friend;
  final bool isLoading;

  const _FriendTile({required this.friend, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => LocationHistoryScreen(friend: friend)),
              ),
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: _UserInfoRow(user: friend),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => ChatScreen(friend: friend)),
              ),
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                child: Row(
                  children: [
                    const Icon(Icons.chat_bubble_outline_rounded, color: AppColors.primary, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        s.message,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.text,
                        ),
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded, color: AppColors.slate400, size: 20),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
            child: Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  color: friend.locationShared ? AppColors.primary : AppColors.slate400,
                  size: 20,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    friend.locationShared ? s.canSeeYourLocation : s.locationHiddenFromThem,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.text,
                    ),
                  ),
                ),
                if (isLoading)
                  const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2))
                else
                  Switch(
                    value: friend.locationShared,
                    onChanged: (share) => context.read<FriendsBloc>().add(
                      FriendsEvent.locationSharingToggled(userId: friend.id, share: share),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _IncomingTile extends StatelessWidget {
  final User user;
  final bool isLoading;

  const _IncomingTile({required this.user, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _UserInfoRow(user: user),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: isLoading
                      ? null
                      : () => context.read<FriendsBloc>().add(FriendsEvent.friendRequestRejected(user.id)),
                  child: Text(s.decline, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600)),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: FilledButton(
                  onPressed: isLoading
                      ? null
                      : () => context.read<FriendsBloc>().add(FriendsEvent.friendRequestAccepted(user.id)),
                  child: isLoading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                        )
                      : Text(s.accept, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _OutgoingTile extends StatelessWidget {
  final User user;
  final bool isLoading;

  const _OutgoingTile({required this.user, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 16, 12),
      child: Row(
        children: [
          Expanded(child: _UserInfoRow(user: user)),
          TextButton(
            onPressed: isLoading
                ? null
                : () => context.read<FriendsBloc>().add(FriendsEvent.friendRequestCancelled(user.id)),
            child: isLoading
                ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : Text(
                    s.cancel,
                    style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.danger),
                  ),
          ),
        ],
      ),
    );
  }
}

class _EmptyHint extends StatelessWidget {
  final String label;

  const _EmptyHint({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: GoogleFonts.inter(fontSize: 13, color: AppColors.muted),
      ),
    );
  }
}
