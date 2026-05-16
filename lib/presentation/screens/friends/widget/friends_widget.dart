import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/presentation/screens/friends/bloc/friends_bloc.dart';

class FriendsWidget extends StatefulWidget {
  const FriendsWidget({super.key});

  @override
  State<FriendsWidget> createState() => _FriendsWidgetState();
}

class _FriendsWidgetState extends State<FriendsWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FriendsBloc, FriendsState>(
      builder: (context, state) {
        return Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverSafeArea(
                sliver: SliverMainAxisGroup(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text('Friends', style: Theme.of(context).textTheme.titleLarge),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.only(top: 16),
                      sliver: state.friends.when(
                        loading: () => const SliverToBoxAdapter(child: Center(child: CircularProgressIndicator())),
                        success: (data) => data.isEmpty
                            ? const SliverToBoxAdapter(child: Center(child: Text('No friends found')))
                            : _FriendsList(title: 'Friends', friends: data),
                        error: (error) => SliverToBoxAdapter(child: Center(child: Text(error))),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.only(top: 16),
                      sliver: state.incomingFriends.when(
                        loading: () => const SliverToBoxAdapter(child: Center(child: CircularProgressIndicator())),
                        success: (data) => data.isEmpty
                            ? const SliverToBoxAdapter(child: Center(child: Text('No incoming friends found')))
                            : _FriendsList(title: 'Incoming Friends', friends: data),
                        error: (error) => SliverToBoxAdapter(child: Center(child: Text(error))),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.only(top: 16),
                      sliver: state.outgoingFriends.when(
                        loading: () => const SliverToBoxAdapter(child: Center(child: CircularProgressIndicator())),
                        success: (data) => data.isEmpty
                            ? const SliverToBoxAdapter(child: Center(child: Text('No outgoing friends found')))
                            : _FriendsList(title: 'Outgoing Friends', friends: data),
                        error: (error) => SliverToBoxAdapter(child: Center(child: Text(error))),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _FriendsList extends StatelessWidget {
  final String title;
  final List<User> friends;

  const _FriendsList({required this.title, required this.friends});

  @override
  Widget build(BuildContext context) {
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(child: Text(title, style: Theme.of(context).textTheme.titleLarge)),
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverList.separated(
            itemBuilder: (context, index) => Row(
              spacing: 16,
              children: [
                CircleAvatar(child: Icon(Icons.person)),
                Text(friends[index].username),
              ],
            ),
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemCount: friends.length,
          ),
        ),
      ],
    );
  }
}
