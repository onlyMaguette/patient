import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/appointment/fetch_appointment.dart';
import 'package:patient_flutter/screen/medical_prescription_screen/medical_prescription_screen.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/style_res.dart';

class MedicalPrescriptionCard extends StatelessWidget {
  final AppointmentData? appointmentData;

  const MedicalPrescriptionCard({Key? key, required this.appointmentData})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    String? medicine = appointmentData?.prescription?.medicine;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        medicine == null || medicine.isEmpty
            ? CustomUi.snackBar(
                message: S.current.noMedicalPrescriptionAdd,
                iconData: Icons.medical_information_rounded)
            : Get.to(() => const MedicalPrescriptionScreen(),
                arguments: [medicine, appointmentData, appointmentData?.user]);
      },
      child: Container(
        margin: SectionStyle.margin,
        padding: const EdgeInsets.all(14),
        decoration: SectionStyle.decoration,
        child: Row(
          children: [
            const AppIconBadge(
                icon: Icons.medical_information_rounded,
                color: ColorRes.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    S.current.medicalPrescription,
                    style: SectionStyle.title,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    S.current.drHasSentYouEtc,
                    style: MyTextStyle.montserratRegular(
                        size: 12.5, color: ColorRes.textSecondary),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              size: 24,
              color: ColorRes.primary,
            )
          ],
        ),
      ),
    );
  }
}
