import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/core/widgets/no_network_widget.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/driver-home/driver_home_screen.dart';
import 'package:transplusconnect/screens/driver-orders/driver_orders_screen.dart';
import 'package:transplusconnect/screens/home/home_screen.dart';
import 'package:transplusconnect/screens/orders/orders_page.dart';
import 'package:transplusconnect/screens/profile/profile_page.dart';
import 'package:transplusconnect/screens/role-choosing/choose_role.dart';

class StartUpView extends ConsumerStatefulWidget {
  const StartUpView({super.key});

  @override
  ConsumerState<StartUpView> createState() => _StartUpViewState();
}

class _StartUpViewState extends ConsumerState<StartUpView> {
  final pages = [
    isDriver ? DriverHomeScreen() : HomeScreen(),
    isDriver ? DriverOrdersPage() : OrdersPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    int selectedPage = ref.watch(pageStateProvider);
    checkInternetConnection(ref: ref, context: context);
    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          IndexedStack(index: selectedPage, children: pages),
          Align(
            alignment: Alignment.bottomCenter,
            child: ClipRRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                child: Container(
                  height: 77,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    // ignore: deprecated_member_use
                    color: AppColors.white50.withOpacity(.2),
                    // boxShadow: [BoxShadow(blurRadius: 8)],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildBottomNavigationItem(
                        icon: Assets.svgs.home,
                        label: appLocalizations.home,
                        index: 0,
                        selectedPage: selectedPage,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        child: _buildBottomNavigationItem(
                          icon: Assets.svgs.packBlack,
                          label: appLocalizations.orders,
                          index: 1,
                          selectedPage: selectedPage,
                        ),
                      ),
                      _buildBottomNavigationItem(
                        icon: Assets.svgs.profile,
                        label: appLocalizations.profile,
                        index: 2,
                        selectedPage: selectedPage,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      /*bottomNavigationBar: Container(
        height: 77,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          // ignore: deprecated_member_use
          color: AppColors.white50.withOpacity(.7),
          // boxShadow: [BoxShadow(blurRadius: 8)],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildBottomNavigationItem(
              icon: Assets.svgs.home,
              label: appLocalizations.home,
              index: 0,
              selectedPage: selectedPage,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: _buildBottomNavigationItem(
                icon: Assets.svgs.packBlack,
                label: appLocalizations.orders,
                index: 1,
                selectedPage: selectedPage,
              ),
            ),
            _buildBottomNavigationItem(
              icon: Assets.svgs.profile,
              label: appLocalizations.profile,
              index: 2,
              selectedPage: selectedPage,
            ),
          ],
        ),
      ),
    */
    );
  }

  Widget _buildBottomNavigationItem({
    required SvgGenImage icon,
    required String label,
    required int index,
    required int selectedPage,
  }) {
    return GestureDetector(
      onTap: () {
        ref.read(pageStateProvider.notifier).state = index;
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          icon.svg(
            height: 24,
            width: 24,
            colorFilter:
                index == selectedPage
                    ? ColorFilter.mode(AppColors.orange700, BlendMode.srcIn)
                    : null,
          ),

          AppText(
            label,
            weight: FontWeight.w600,
            size: 14,
            color:
                selectedPage == index
                    ? AppColors.orange700
                    : AppColors.black500,
          ),
        ],
      ),
    );
  }
}
