import 'package:flutter/material.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:patient_flutter/model/doctor/fetch_doctor.dart';
import 'package:patient_flutter/screen/doctor_profile_screen/doctor_profile_screen_controller.dart';
import 'package:patient_flutter/utils/asset_res.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class AwardPage extends StatelessWidget {
  final DoctorProfileScreenController controller;

  const AwardPage({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(0, 4, 0, 8),
      primary: false,
      shrinkWrap: true,
      itemCount: controller.doctorData?.awards?.length ?? 0,
      itemBuilder: (context, index) {
        Services? awards = controller.doctorData?.awards?[index];
        return Container(
          decoration: SectionStyle.decoration,
          padding: const EdgeInsets.all(14),
          margin: SectionStyle.margin,
          child: Row(
            children: [
              Container(
                height: 40,
                width: 40,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                    color: ColorRes.warningSoft,
                    borderRadius: BorderRadius.circular(12)),
                child: Image.asset(AssetRes.icAward, color: ColorRes.warning),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  awards?.title ?? '',
                  style: MyTextStyle.montserratSemiBold(
                          size: 14, color: ColorRes.textPrimary)
                      .copyWith(height: 1.4),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
