import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/common/safe_area_res.dart';
import 'package:patient_flutter/common/top_bar_area.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/custom/categories.dart';
import 'package:patient_flutter/screen/medical_prescription_screen/medical_prescription_screen_controller.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/style_res.dart';

class MedicalPrescriptionScreen extends StatelessWidget {
  const MedicalPrescriptionScreen({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MedicalPrescriptionScreenController());
    return Scaffold(
      backgroundColor: ColorRes.background,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TopBarArea(title: S.current.medicalPrescription),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(top: 16, bottom: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListView.builder(
                    itemCount:
                        controller.medicalPrescription?.addMedicine?.length ??
                            0,
                    primary: false,
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      AddMedicine? data =
                          controller.medicalPrescription?.addMedicine?[index];
                      final bool hasNotes =
                          !(data?.notes == null || data!.notes!.isEmpty);
                      return Container(
                        margin: SectionStyle.margin,
                        padding: const EdgeInsets.all(14),
                        decoration: SectionStyle.decoration,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const AppIconBadge(
                                    icon: Icons.medication_rounded),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        data?.title ?? '',
                                        style: MyTextStyle.montserratBold(
                                            size: 15, color: ColorRes.ink),
                                      ),
                                      const SizedBox(height: 6),
                                      Wrap(
                                        spacing: 6,
                                        runSpacing: 6,
                                        children: [
                                          _chip(
                                            data?.mealTime == 0
                                                ? S.current.afterMeal
                                                : S.current.beforeMeal,
                                            Icons.restaurant_rounded,
                                          ),
                                          if ((data?.dosage ?? '').isNotEmpty)
                                            _chip(data?.dosage ?? '',
                                                Icons.schedule_rounded),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  constraints:
                                      const BoxConstraints(minWidth: 44),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: ColorRes.primarySoft,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    '${data?.quantity ?? 0}',
                                    style: MyTextStyle.montserratExtraBold(
                                        size: 18, color: ColorRes.primary),
                                  ),
                                ),
                              ],
                            ),
                            if (hasNotes)
                              Container(
                                width: double.infinity,
                                margin: const EdgeInsets.only(top: 12),
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: ColorRes.background,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  '${S.current.notes} : ${data.notes}',
                                  style: MyTextStyle.montserratMedium(
                                      size: 12.5,
                                      color: ColorRes.textSecondary),
                                ),
                              )
                          ],
                        ),
                      );
                    },
                  ),
                  if (!(controller.medicalPrescription?.notes == null ||
                      controller.medicalPrescription!.notes!.isEmpty))
                    Container(
                      width: double.infinity,
                      margin: SectionStyle.margin,
                      padding: const EdgeInsets.all(16),
                      decoration: SectionStyle.decoration,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(S.current.notes, style: SectionStyle.title),
                          const SizedBox(height: 8),
                          Text(
                            controller.medicalPrescription?.notes ?? '',
                            style: MyTextStyle.montserratMedium(
                              size: 14,
                              color: ColorRes.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          GetBuilder(
              init: controller,
              builder: (_) {
                return SafeBottomArea(
                  color: ColorRes.white,
                  showShadow: true,
                  child: AppPrimaryButton(
                    title: S.current.downloadPrescription,
                    icon: Icons.download_rounded,
                    onTap: controller.createPdf,
                  ),
                );
              })
        ],
      ),
    );
  }

  Widget _chip(String text, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: ColorRes.background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: ColorRes.textMuted),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              text,
              style: MyTextStyle.montserratSemiBold(
                  size: 11.5, color: ColorRes.textSecondary),
            ),
          ),
        ],
      ),
    );
  }
}
