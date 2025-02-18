import 'dart:async';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:retailopedia/configure/colors.dart';
import 'package:retailopedia/views/screens/notifications_screen.dart';
import 'package:retailopedia/views/tabs/category_tab.dart';
import 'package:retailopedia/views/tabs/setting_tab.dart';
import 'package:retailopedia/views/widgets/custom_app_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with AutomaticKeepAliveClientMixin {
  final PageController _pageController = PageController(initialPage: 0);
  final StreamController<int> _navigationIndexController = StreamController<int>.broadcast();

  @override
  void dispose() {
    _pageController.dispose();
    _navigationIndexController.close();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      backgroundColor: CustomColors.backgroundColor,
      appBar: CustomAppBar(
        height: 90,
        onNotificationTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const NotificationScreen(),
            ),
          );
        },
      ),
      body: PageView(
        physics: const NeverScrollableScrollPhysics(),
        controller: _pageController,
        onPageChanged: (value) {
          _navigationIndexController.add(value);
        },
        children: const [
          CategoryTab(),
          SettingTab(),
        ],
      ),
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        child: StreamBuilder<int>(
          stream: _navigationIndexController.stream,
          initialData: 0,
          builder: (context, snapshot) {
            int navigationIndex = snapshot.data ?? 0;

            return BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              currentIndex: navigationIndex,
              onTap: (value) {
                _pageController.jumpToPage(value);
                _navigationIndexController.add(value); // Stream emits new value
              },
              selectedItemColor: CustomColors.black,
              unselectedItemColor: CustomColors.grey,
              backgroundColor: CustomColors.backgroundColor,
              showSelectedLabels: true,
              showUnselectedLabels: true,
              iconSize: 32,
              selectedFontSize: 11,
              unselectedFontSize: 11,
              selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
              items: [
                BottomNavigationBarItem(
                  icon: _buildIcon(
                    index: 0,
                    icon: Icons.home_outlined,
                    filledIcon: Icons.home_sharp,
                    selected: navigationIndex == 0,
                  ),
                  label: "Home",
                ),
                // BottomNavigationBarItem(
                //   icon: _buildIcon(
                //     index: 1,
                //     icon: Icons.search_outlined,
                //     filledIcon: Icons.search,
                //     selected: navigationIndex == 1,
                //   ),
                //   label: "Search",
                // ),

                // BottomNavigationBarItem(
                //   icon: _buildIcon(
                //     index: 3,
                //     icon: Icons.person_outline,
                //     filledIcon: Icons.person,
                //     selected: navigationIndex == 1,
                //   ),
                //   label: "Profile",
                // ),
                BottomNavigationBarItem(
                  icon: _buildIcon(
                    index: 2,
                    icon: Icons.person_rounded,
                    filledIcon: Icons.settings,
                    selected: navigationIndex == 2,
                  ),
                  label: "Setting",
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildIcon({
    required int index,
    required IconData icon,
    required IconData filledIcon,
    required bool selected,
  }) {
    return FaIcon(
      selected ? filledIcon : icon,
      color: selected ? CustomColors.black : CustomColors.grey,
      size: 28,
    );
  }
}
