import 'package:flutter/material.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:patient_flutter/model/doctor/fetch_doctor.dart';
import 'package:patient_flutter/screen/doctor_profile_screen/doctor_profile_screen_controller.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class ExperiencePage extends StatelessWidget {
  final DoctorProfileScreenController controller;

  const ExperiencePage({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final int count = controller.doctorData?.experience?.length ?? 0;
    return Container(
      decoration: SectionStyle.decoration,
      margin: SectionStyle.margin,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
      child: ListView.builder(
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        primary: false,
        itemCount: count,
        itemBuilder: (context, index) {
          Services? experience = controller.doctorData?.experience?[index];
          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Column(
                  children: [
                    Container(
                      height: 12,
                      width: 12,
                      margin: const EdgeInsets.only(top: 3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: StyleRes.linearGradient,
                        border:
                            Border.all(color: ColorRes.primarySoft, width: 2),
                      ),
                    ),
                    if (index != count - 1)
                      Expanded(
                          child: Container(width: 2, color: ColorRes.iceberg)),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Text(
                      experience?.title ?? '',
                      style: MyTextStyle.montserratMedium(
                              color: ColorRes.textPrimary, size: 14)
                          .copyWith(height: 1.4),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
