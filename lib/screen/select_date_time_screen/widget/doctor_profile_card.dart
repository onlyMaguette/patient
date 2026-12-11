import 'package:flutter/material.dart';
import 'package:patient_flutter/common/brand.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/doctor/fetch_doctor.dart';
import 'package:patient_flutter/utils/asset_res.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class DoctorProfileCard extends StatelessWidget {
  final bool isDividerVisible;
  final Doctor? doctor;
  final double imageHeight;
  final double nameSize;
  final bool cardColor;

  const DoctorProfileCard({
    Key? key,
    this.isDividerVisible = true,
    this.doctor,
    this.imageHeight = 100,
    this.nameSize = 19,
    this.cardColor = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: cardColor
          ? const EdgeInsets.symmetric(horizontal: 16, vertical: 6)
          : const EdgeInsets.fromLTRB(20, 16, 20, 4),
      decoration: BoxDecoration(
          color: cardColor ? ColorRes.background : ColorRes.white,
          border: Border.all(color: ColorRes.border),
          boxShadow: cardColor ? null : StyleRes.cardShadow,
          borderRadius: BorderRadius.circular(20)),
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Row(
            children: [
              AppAvatar(
                  name: doctor?.name,
                  image: doctor?.image,
                  size: imageHeight,
                  radius: imageHeight * 0.3),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doctor?.name ?? S.current.unKnown,
                      style: MyTextStyle.montserratExtraBold(
                              size: nameSize, color: ColorRes.ink)
                          .copyWith(overflow: TextOverflow.ellipsis),
                      maxLines: 1,
                    ),
                    SizedBox(
                      height: (nameSize - 11),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          AssetRes.stethoscope,
                          width: (nameSize - 3),
                          height: (nameSize - 3),
                          color: ColorRes.primary,
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                        Expanded(
                          child: Text(
                            doctor?.designation ?? '',
                            style: MyTextStyle.montserratSemiBold(
                                size: (nameSize - 6), color: ColorRes.primary),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: (nameSize - 11),
                    ),
                    Text(
                      doctor?.degrees ?? '',
                      style: MyTextStyle.montserratRegular(
                          size: (nameSize - 7), color: ColorRes.textSecondary),
                    ),
                  ],
                ),
              )
            ],
          ),
          const SizedBox()
        ],
      ),
    );
  }
}
