import 'package:flutter/material.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:patient_flutter/screen/doctor_profile_screen/doctor_profile_screen_controller.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class EducationPage extends StatelessWidget {
  final DoctorProfileScreenController controller;

  const EducationPage({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: SectionStyle.decoration,
      margin: SectionStyle.margin,
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
                color: ColorRes.primarySoft,
                borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.school_rounded,
                color: ColorRes.primary, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              controller.doctorData?.educationalJourney ?? '',
              style: MyTextStyle.montserratRegular(
                      size: 14.5, color: ColorRes.textSecondary)
                  .copyWith(height: 1.55),
            ),
          ),
        ],
      ),
    );
  }
}
