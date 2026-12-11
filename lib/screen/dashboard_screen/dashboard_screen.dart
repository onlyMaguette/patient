import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/appointment_screen/appointment_screen.dart';
import 'package:patient_flutter/screen/dashboard_screen/dashboard_screen_controller.dart';
import 'package:patient_flutter/screen/dashboard_screen/widget/custom_animated_bottom_bar.dart';
import 'package:patient_flutter/screen/home_screen/home_screen.dart';
import 'package:patient_flutter/screen/message_screen/message_screen.dart';
import 'package:patient_flutter/screen/profile_screen/profile_screen.dart';
import 'package:patient_flutter/screen/specialists_screen/specialists_screen.dart';
import 'package:patient_flutter/utils/asset_res.dart';
import 'package:patient_flutter/utils/color_res.dart';

const bottomSheetStyle = TextStyle(fontSize: 12, fontFamily: 'semiBold');

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DashboardScreenController());
    return GetBuilder(
      init: controller,
      builder: (context) {
        return Scaffold(
          backgroundColor: ColorRes.background,
          bottomNavigationBar: _buildBottomBar(controller),
          body: AnimatedSwitcher(
            duration: const Duration(milliseconds: 260),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            child: KeyedSubtree(
              key: ValueKey(controller.currentIndex),
              child: controller.currentIndex == 0
                  ? const HomeScreen()
                  : controller.currentIndex == 1
                      ? const SpecialistsScreen()
                      : controller.currentIndex == 2
                          ? const AppointmentScreen()
                          : controller.currentIndex == 3
                              ? const MessageScreen()
                              : const ProfileScreen(),
            ),
          ),
        );
      },
    );
  }

  Color _iconColor(DashboardScreenController controller, int index) =>
      controller.currentIndex == index ? ColorRes.primary : ColorRes.textMuted;

  Widget _buildBottomBar(DashboardScreenController controller) {
    return CustomAnimatedBottomBar(
      containerHeight: 56,
      selectedIndex: controller.currentIndex,
      showElevation: true,
      curve: Curves.easeOutCubic,
      onItemSelected: controller.onItemSelected,
      items: [
        BottomNavyBarItem(
          image: Icon(Icons.home_rounded,
              size: 25, color: _iconColor(controller, 0)),
          title: Text(S.current.home, style: bottomSheetStyle),
        ),
        BottomNavyBarItem(
          image: Icon(Icons.medical_services_rounded,
              size: 23, color: _iconColor(controller, 1)),
          title: Text(S.current.specialists, style: bottomSheetStyle),
        ),
        BottomNavyBarItem(
          image: Icon(Icons.event_available_rounded,
              size: 24, color: _iconColor(controller, 2)),
          title: Text(S.current.appointments, style: bottomSheetStyle),
        ),
        BottomNavyBarItem(
          image: Image.asset(AssetRes.icQuote,
              width: 20, color: _iconColor(controller, 3)),
          title: Text(S.current.messages, style: bottomSheetStyle),
        ),
        BottomNavyBarItem(
          image: Icon(Icons.person_rounded,
              size: 25, color: _iconColor(controller, 4)),
          title: Text(S.current.profile, style: bottomSheetStyle),
        ),
      ],
    );
  }
}
