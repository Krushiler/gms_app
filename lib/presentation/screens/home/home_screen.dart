import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gms_app/presentation/navigation/app_router.gr.dart';

@RoutePage()
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: const [MapRoute(), FriendsRoute(), ProfileRoute()],
      builder: (context, child) => Scaffold(
        body: child,
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: AutoTabsRouter.of(context).activeIndex,
          onTap: (index) => AutoTabsRouter.of(context).setActiveIndex(index),
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.map_rounded), label: 'Карта'),
            BottomNavigationBarItem(icon: Icon(Icons.people_rounded), label: 'Друзья'),
            BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Профиль'),
          ],
        ),
      ),
    );
  }
}
