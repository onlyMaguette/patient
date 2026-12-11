import 'package:patient_flutter/common/ink_surface.dart';
import 'package:flutter/material.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:patient_flutter/common/safe_area_res.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/search_screen/widget/filter_sheet.dart';
import 'package:patient_flutter/screen/specialists_detail_screen/specialists_detail_screen_controller.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class CategoryFilterList extends StatelessWidget {
  final SpecialistsDetailScreenController controller;

  const CategoryFilterList({Key? key, required this.controller})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SheetSafeArea(
      padding: EdgeInsets.zero,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: AppSheetHeader(
                  title: S.current.applySearchFilters,
                  onClose: () => Get.back()),
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    S.current.gender,
                    style: MyTextStyle.montserratRegular(
                        size: 15, color: ColorRes.battleshipGrey),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  GetBuilder(
                    init: controller,
                    builder: (controller) {
                      return Wrap(
                        children: List.generate(
                          controller.genderList.length,
                          (index) {
                            return InkSurface(
                              onTap: () {
                                controller.onGenderTap(index);
                              },
                              duration: const Duration(milliseconds: 200),
                              margin: const EdgeInsetsDirectional.only(
                                  end: 8, bottom: 8),
                              decoration: BoxDecoration(
                                  gradient: (controller.selectedGender == index)
                                      ? StyleRes.linearGradient
                                      : null,
                                  color: (controller.selectedGender == index)
                                      ? null
                                      : ColorRes.white,
                                  border: Border.all(
                                      color:
                                          (controller.selectedGender == index)
                                              ? Colors.transparent
                                              : ColorRes.border),
                                  borderRadius: BorderRadius.circular(30)),
                              child: Container(
                                padding: const EdgeInsets.all(5),
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 5),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: Text(
                                  controller.genderList[index],
                                  style: MyTextStyle.montserratSemiBold(
                                      size: 12,
                                      color: controller.selectedGender == index
                                          ? ColorRes.white
                                          : ColorRes.textPrimary),
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
              child: Text(
                S.current.sortBy,
                style:
                    MyTextStyle.montserratBold(size: 14.5, color: ColorRes.ink),
              ),
            ),
            ListView.builder(
              itemCount: 3,
              primary: false,
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                  margin: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                  decoration: BoxDecoration(
                      color: ColorRes.aquaHaze,
                      borderRadius: BorderRadius.circular(14)),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          controller.sortByList[index],
                          style: MyTextStyle.montserratSemiBold(
                            size: 14,
                            color: ColorRes.charcoalGrey,
                          ),
                        ),
                      ),
                      GetBuilder(
                        init: controller,
                        builder: (controller) {
                          return UnicornOutlineButton(
                            strokeWidth: 2.5,
                            radius: 30,
                            gradient: MyTextStyle.linearTopGradient,
                            child: Visibility(
                              visible: controller.selectedSortBy == index
                                  ? true
                                  : false,
                              child: Container(
                                height: 18,
                                width: 18,
                                decoration: const BoxDecoration(
                                  gradient: MyTextStyle.linearTopGradient,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                            onPressed: () {
                              controller.onSortByTap(index);
                            },
                          );
                        },
                      )
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
