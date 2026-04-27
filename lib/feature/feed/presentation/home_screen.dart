import 'package:example_solier/feature/feed/widgets/bottom_nav.dart';
import 'package:flutter/material.dart';

import '../widgets/app_drawer.dart';
import '../widgets/custom_app_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isDrawerOpen = false;

  void toggleDrawer() {
    setState(() {
      isDrawerOpen = !isDrawerOpen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      extendBody: true,
      extendBodyBehindAppBar: true,

      body: Builder(
        builder: (context) => Stack(
          children: [
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: CustomAppBar(
                  appDrawed: () {
                    Scaffold.of(context).openDrawer();
                  },
                ),
              ),
            ),
            Container(),
            const Positioned(left: 16, right: 16, bottom: 20, child: BottomNav()),
          ],
        ),
      ),
    );
  }
}
