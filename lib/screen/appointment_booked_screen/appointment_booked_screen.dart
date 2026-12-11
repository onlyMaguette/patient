import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/common/safe_area_res.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/appointment_booked_screen/appointment_booked_screen_controller.dart';
import 'package:patient_flutter/screen/dashboard_screen/dashboard_screen.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/style_res.dart';

class AppointmentBookedScreen extends StatelessWidget {
  const AppointmentBookedScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AppointmentBookedScreenController());
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.lightIcons,
      child: Scaffold(
        backgroundColor: ColorRes.background,
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        gradient: StyleRes.headerGradient,
                        borderRadius:
                            BorderRadius.vertical(bottom: Radius.circular(36)),
                      ),
                      child: SafeArea(
                        bottom: false,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(24, 36, 24, 40),
                          child: Column(
                            children: [
                              FadeSlideIn(
                                child: Container(
                                  width: 108,
                                  height: 108,
                                  decoration: BoxDecoration(
                                    color:
                                        ColorRes.white.withValues(alpha: 0.16),
                                    shape: BoxShape.circle,
                                  ),
                                  alignment: Alignment.center,
                                  child: Container(
                                    width: 78,
                                    height: 78,
                                    decoration: const BoxDecoration(
                                      color: ColorRes.white,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(Icons.check_rounded,
                                        size: 46, color: ColorRes.success),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 22),
                              Text(
                                S.current.appointmentBooked,
                                textAlign: TextAlign.center,
                                style: MyTextStyle.montserratExtraBold(
                                    size: 22, color: ColorRes.white),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    FadeSlideIn(
                      delayMs: 120,
                      child: Container(
                        width: double.infinity,
                        margin: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: ColorRes.white,
                          borderRadius: BorderRadius.circular(StyleRes.radiusL),
                          border: Border.all(color: ColorRes.border),
                          boxShadow: StyleRes.cardShadow,
                        ),
                        child: Column(
                          children: [
                            Text(
                              S.current.appointmentID,
                              style: MyTextStyle.montserratMedium(
                                size: 13.5,
                                color: ColorRes.textMuted,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 18, vertical: 10),
                              decoration: BoxDecoration(
                                color: ColorRes.primarySoft,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Text(
                                '${controller.data?.appointmentNumber}'
                                    .toUpperCase(),
                                style: MyTextStyle.montserratExtraBold(
                                  size: 19,
                                  color: ColorRes.primary,
                                ),
                              ),
                            ),
                            const SizedBox(height: 22),
                            Text(
                              S.current.yourAppointmentHasEtc,
                              textAlign: TextAlign.center,
                              style: MyTextStyle.montserratBold(
                                size: 18,
                                color: ColorRes.ink,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              S.current.checkAppointmentsEtc,
                              textAlign: TextAlign.center,
                              style: MyTextStyle.montserratRegular(
                                size: 14,
                                color: ColorRes.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SafeBottomArea(
              child: AppPrimaryButton(
                title: S.current.myAppointments,
                icon: Icons.calendar_month_rounded,
                onTap: () {
                  Get.offAll(() => const DashboardScreen());
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
