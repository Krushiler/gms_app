import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gms_app/presentation/navigation/app_router.gr.dart';
import 'package:gms_app/presentation/widgets/app_bottom_nav.dart';

@RoutePage()
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: const [MapRoute(), FriendsRoute(), ProfileRoute()],
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);
        return Scaffold(
          extendBody: true,
          body: child,
          bottomNavigationBar: AppBottomNav(currentIndex: tabsRouter.activeIndex, onTap: tabsRouter.setActiveIndex),
        );
      },
    );
  }
}
