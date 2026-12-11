import 'package:flutter/material.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/doctor/fetch_doctor.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/font_res.dart';

class Languages extends StatelessWidget {
  final Doctor? doctorData;

  const Languages({Key? key, this.doctorData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: SectionStyle.decoration,
      margin: SectionStyle.margin,
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(S.current.languages, style: SectionStyle.title),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List.generate(
              doctorData?.languagesSpoken?.split(',').length ?? 0,
              (index) {
                return Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: ColorRes.primarySoft,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.translate_rounded,
                          size: 14, color: ColorRes.primary),
                      const SizedBox(width: 6),
                      Text(
                        doctorData?.languagesSpoken
                                ?.split(',')[index]
                                .toString()
                                .trim() ??
                            '',
                        style: const TextStyle(
                            color: ColorRes.primaryDark,
                            fontSize: 13,
                            fontFamily: FontRes.semiBold),
                      ),
                    ],
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
