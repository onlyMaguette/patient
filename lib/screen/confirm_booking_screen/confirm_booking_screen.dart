import 'package:flutter/material.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/common/safe_area_res.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/top_bar_area.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/confirm_booking_screen/confirm_booking_screen_controller.dart';
import 'package:patient_flutter/screen/confirm_booking_screen/widget/appointment_booking_card.dart';
import 'package:patient_flutter/screen/select_date_time_screen/widget/doctor_profile_card.dart';
import 'package:patient_flutter/utils/color_res.dart';

class ConfirmBookingScreen extends StatelessWidget {
  const ConfirmBookingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ConfirmBookingScreenController());
    return Scaffold(
      backgroundColor: ColorRes.background,
      body: Column(
        children: [
          TopBarArea(title: S.current.confirmBooking),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DoctorProfileCard(
                    doctor: controller.doctorData,
                  ),
                  GetBuilder(
                    init: controller,
                    builder: (context) {
                      return AppointmentBookingCard(
                        coupons: controller.coupons,
                        detail: controller.detail,
                        controller: controller,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          SafeBottomArea(
            color: ColorRes.white,
            showShadow: true,
            child: AppPrimaryButton(
              title: S.current.payNow,
              icon: Icons.lock_rounded,
              onTap: controller.onPayNow,
            ),
          )
        ],
      ),
    );
  }
}
