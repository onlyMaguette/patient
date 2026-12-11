import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/common/safe_area_res.dart';
import 'package:patient_flutter/common/top_bar_area.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/appointment_chat_screen/appointment_chat_screen.dart';
import 'package:patient_flutter/screen/appointment_detail_screen/appointment_detail_screen_controller.dart';
import 'package:patient_flutter/screen/appointment_detail_screen/widget/appointment_bill_card.dart';
import 'package:patient_flutter/screen/appointment_detail_screen/widget/attachment_card.dart';
import 'package:patient_flutter/screen/appointment_detail_screen/widget/medical_prescription_card.dart';
import 'package:patient_flutter/screen/appointment_detail_screen/widget/problem_card.dart';
import 'package:patient_flutter/screen/appointment_screen/widget/qr_code_screen.dart';
import 'package:patient_flutter/screen/select_date_time_screen/widget/doctor_profile_card.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/style_res.dart';

class AppointmentDetailScreen extends StatelessWidget {
  const AppointmentDetailScreen({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AppointmentDetailScreenController());

    return Scaffold(
      backgroundColor: ColorRes.background,
      body: Column(
        children: [
          GetBuilder(
            init: controller,
            builder: (context) {
              return TopBarArea(
                title: controller.appointmentData?.appointmentNumber ?? '',
                isQrCodeVisible: (controller.appointmentData?.status == 0 ||
                        controller.appointmentData?.status == 1)
                    ? true
                    : false,
                onQrCodeTap: () {
                  Get.bottomSheet(
                    QrCodeSheet(appointmentId: controller.appointmentId),
                    isScrollControlled: true,
                  );
                },
              );
            },
          ),
          Expanded(
            child: GetBuilder(
              init: controller,
              builder: (_) {
                if (controller.isLoading) {
                  return CustomUi.loaderWidget();
                }
                final data = controller.appointmentData;
                final bool hasBottomBar =
                    data?.status == 2 && data?.isRated == 0;
                return SingleChildScrollView(
                  padding: EdgeInsets.only(
                      top: 8,
                      bottom: hasBottomBar
                          ? 8
                          : MediaQuery.paddingOf(context).bottom + 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DoctorProfileCard(
                        isDividerVisible: false,
                        doctor: data?.doctor,
                      ),
                      AppointmentBillCard(
                        appointmentData: data,
                        isExpand: controller.isExpanded,
                        onExpandTap: controller.onExpandTap,
                      ),
                      ProblemCard(
                          title: S.current.yourProblem,
                          description: data?.problem ?? ''),
                      if (data?.documents != null &&
                          data!.documents!.isNotEmpty)
                        AttachmentCard(doc: data.documents),
                      if (data?.status == 2) ...[
                        ProblemCard(
                            title: S.current.diagnosedWith,
                            description: data?.diagnosedWith ?? ''),
                        if (data?.prescription != null)
                          MedicalPrescriptionCard(appointmentData: data),
                        if (data?.isRated == 1)
                          Container(
                            width: double.infinity,
                            margin: SectionStyle.margin,
                            padding: const EdgeInsets.all(16),
                            decoration: SectionStyle.decoration,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(S.current.yourReview,
                                          style: SectionStyle.title),
                                    ),
                                    CustomUi.ratingIndicator(
                                        rating: data?.rating?.rating
                                                ?.toDouble() ??
                                            0,
                                        ratingSize: 18),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  data?.rating?.comment ?? '',
                                  style: MyTextStyle.montserratMedium(
                                      size: 14,
                                      color: ColorRes.textSecondary),
                                )
                              ],
                            ),
                          ),
                      ],
                      if (data?.status == 1)
                        Container(
                          width: double.infinity,
                          margin: SectionStyle.margin,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: ColorRes.primarySoft,
                            borderRadius:
                                BorderRadius.circular(StyleRes.radiusL),
                            border: Border.all(color: ColorRes.iceberg),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const AppIconBadge(
                                  icon: Icons.verified_user_rounded),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    RichText(
                                      text: TextSpan(
                                        text: '${S.current.completionOTP} : ',
                                        style: MyTextStyle.montserratMedium(
                                            color: ColorRes.textSecondary,
                                            size: 14),
                                        children: [
                                          TextSpan(
                                            text:
                                                '${data?.completionOtp ?? ''}',
                                            style: MyTextStyle.montserratBold(
                                              size: 18,
                                              color: ColorRes.ink,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      S.current.pleaseProvideThisOTPEtc,
                                      style: MyTextStyle.montserratRegular(
                                          color: ColorRes.textSecondary,
                                          size: 13),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      if (data?.status == 1)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
                          child: AppPrimaryButton(
                            title: S.current.messages,
                            icon: Icons.chat_bubble_rounded,
                            onTap: () {
                              Get.to(() => const AppointmentChatScreen(),
                                  arguments: data);
                            },
                          ),
                        ),
                      if (data?.status == 0)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
                          child: Row(
                            children: [
                              Expanded(
                                child: AppPrimaryButton(
                                  title: S.current.reschedule,
                                  icon: Icons.event_repeat_rounded,
                                  color: ColorRes.successSoft,
                                  textColor: ColorRes.success,
                                  onTap: () =>
                                      controller.onRescheduleTap(data),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: AppPrimaryButton(
                                  title: S.current.cancel,
                                  icon: Icons.close_rounded,
                                  color: ColorRes.dangerSoft,
                                  textColor: ColorRes.danger,
                                  onTap: () =>
                                      controller.onCancelBtnClick(data),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
          GetBuilder(
            init: controller,
            builder: (_) {
              if (!(controller.appointmentData?.status == 2 &&
                  controller.appointmentData?.isRated == 0)) {
                return const SizedBox();
              }
              return SafeBottomArea(
                color: ColorRes.white,
                showShadow: true,
                child: AppPrimaryButton(
                  title: S.current.rateYourExperience,
                  icon: Icons.star_rounded,
                  gradient: const LinearGradient(
                      colors: [Color(0xffF7B055), ColorRes.mangoOrange]),
                  onTap: () => controller.onRatingTap(controller),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
