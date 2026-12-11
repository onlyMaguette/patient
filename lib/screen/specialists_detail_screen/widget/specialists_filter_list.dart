import 'package:patient_flutter/common/ink_surface.dart';
import 'package:flutter/material.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/specialists_detail_screen/specialists_detail_screen_controller.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class SpecialistsFilterList extends StatelessWidget {
  final SpecialistsDetailScreenController controller;

  const SpecialistsFilterList({Key? key, required this.controller})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: (controller.selectedGender == null &&
              controller.selectedSortBy == null)
          ? false
          : true,
      child: Container(
        height: 40,
        margin: const EdgeInsets.fromLTRB(16, 12, 8, 6),
        child: Row(
          children: [
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Visibility(
                      visible: controller.selectedGender != null,
                      child: filterTab(
                        title: controller.selectedGender == 0
                            ? S.current.female
                            : controller.selectedGender == 1
                                ? S.current.male
                                : S.current.both,
                        onTap: controller.onGenderRemove,
                      ),
                    ),
                    Visibility(
                      visible: controller.selectedSortBy != null,
                      child: filterTab(
                        title: controller.selectedSortBy == 0
                            ? S.current.feesLow
                            : controller.selectedSortBy == 1
                                ? S.current.feesHigh
                                : S.current.rating,
                        onTap: controller.onTypeRemove,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            TextButton(
              onPressed: controller.onClearAllTap,
              child: Text(
                S.current.clearAll,
                style: MyTextStyle.montserratBold(
                    size: 13.5, color: ColorRes.primary),
              ),
            )
          ],
        ),
      ),
    );
  }

  Container filterTab({required String title, required VoidCallback onTap}) {
    return Container(
      height: 36,
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      decoration: BoxDecoration(
          color: ColorRes.primarySoft,
          border: Border.all(color: ColorRes.iceberg),
          borderRadius: BorderRadius.circular(30)),
      padding: const EdgeInsetsDirectional.only(start: 12, end: 5),
      child: Row(
        children: [
          Text(
            title,
            style: MyTextStyle.montserratSemiBold(
                color: ColorRes.primaryDark, size: 12),
          ),
          const SizedBox(
            width: 10,
          ),
          InkSurface(
            onTap: onTap,
            height: 25,
            width: 25,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: ColorRes.white,
            ),
            child: const Icon(
              Icons.close_rounded,
              color: ColorRes.havelockBlue,
              size: 15,
            ),
          )
        ],
      ),
    );
  }
}
