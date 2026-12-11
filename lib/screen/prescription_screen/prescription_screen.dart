import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/common/top_bar_area.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/appointment/fetch_appointment.dart';
import 'package:patient_flutter/model/appointment/prescription.dart';
import 'package:patient_flutter/screen/medical_prescription_screen/medical_prescription_screen.dart';
import 'package:patient_flutter/screen/prescription_screen/prescription_screen_controller.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/extention.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/update_res.dart';

class PrescriptionScreen extends StatelessWidget {
  const PrescriptionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PrescriptionScreenController());
    return Scaffold(
      backgroundColor: ColorRes.background,
      body: Column(
        children: [
          TopBarArea(title: S.current.prescriptions),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(
                  top: 16, bottom: MediaQuery.paddingOf(context).bottom + 16),
              child: Column(
                children: [
                  GetBuilder(
                    init: controller,
                    builder: (controller) {
                      return Container(
                        height: 54,
                        margin: const EdgeInsets.fromLTRB(20, 0, 20, 14),
                        padding: const EdgeInsetsDirectional.only(
                            start: 12, end: 10),
                        decoration: BoxDecoration(
                            color: ColorRes.white,
                            border: Border.all(color: ColorRes.border),
                            borderRadius: BorderRadius.circular(16)),
                        child: Row(
                          children: [
                            const Icon(Icons.person_rounded,
                                color: ColorRes.primary, size: 20),
                            const SizedBox(width: 10),
                            Expanded(
                              child: DropdownButton<Patient?>(
                                value: controller.selectedPrescription,
                                isExpanded: true,
                                alignment: AlignmentDirectional.centerStart,
                                borderRadius: BorderRadius.circular(16),
                                dropdownColor: ColorRes.white,
                                onChanged: controller.onPatientChange,
                                icon: const Icon(
                                    Icons.keyboard_arrow_down_rounded,
                                    color: ColorRes.textMuted,
                                    size: 26),
                                items: controller.list
                                    .map<DropdownMenuItem<Patient?>>(
                                        (Patient? value) =>
                                            DropdownMenuItem<Patient>(
                                              value: value,
                                              child: Text(
                                                value?.fullname ?? '',
                                                style: MyTextStyle
                                                    .montserratSemiBold(
                                                        size: 14.5,
                                                        color:
                                                            ColorRes.ink),
                                              ),
                                            ))
                                    .toList(),
                                underline: const SizedBox(),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  GetBuilder(
                    init: controller,
                    builder: (_) {
                      return ListView.builder(
                        shrinkWrap: true,
                        primary: false,
                        padding: EdgeInsets.zero,
                        itemCount: controller.prescriptionData?.length ?? 0,
                        itemBuilder: (context, index) {
                          PrescriptionData? data =
                              controller.prescriptionData?[index];
                          return Padding(
                            padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                            child: Material(
                              color: ColorRes.white,
                              borderRadius: BorderRadius.circular(18),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(18),
                                onTap: () {
                                  Get.to(
                                      () => const MedicalPrescriptionScreen(),
                                      arguments: [
                                        data?.medicine,
                                        data?.appointment,
                                        data?.user,
                                      ]);
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(18),
                                    border:
                                        Border.all(color: ColorRes.border),
                                  ),
                                  child: Row(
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
                                              data?.user?.fullname ??
                                                  S.current.unKnown,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style:
                                                  MyTextStyle.montserratBold(
                                                      color: ColorRes.ink,
                                                      size: 14.5),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              data?.appointment?.doctor
                                                      ?.name ??
                                                  '${S.current.dr} ${S.current.unKnown}',
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: MyTextStyle
                                                  .montserratSemiBold(
                                                      size: 12.5,
                                                      color: ColorRes.primary),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              (data?.createdAt ?? createdDate)
                                                  .dateParse(
                                                      ddMmmYyyyEeeHhMmA),
                                              style: MyTextStyle
                                                  .montserratMedium(
                                                      size: 12,
                                                      color:
                                                          ColorRes.textMuted),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const Icon(
                                        Icons.chevron_right_rounded,
                                        color: ColorRes.textMuted,
                                        size: 24,
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
