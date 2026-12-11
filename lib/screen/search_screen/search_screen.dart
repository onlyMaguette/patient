import 'package:patient_flutter/common/ink_surface.dart';
import 'package:flutter/material.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/common/top_bar_area.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/saved_doctor_screen/widget/doctor_card.dart';
import 'package:patient_flutter/screen/search_screen/search_screen_controller.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SearchScreenController());
    return Scaffold(
      backgroundColor: ColorRes.background,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TopBarArea(title: S.current.searchDoctor),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller.keywordController,
                    decoration: InputDecoration(
                      hintText: S.current.search,
                      prefixIcon: const Icon(Icons.search_rounded,
                          color: ColorRes.textMuted),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 15),
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(color: ColorRes.border)),
                      focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                              color: ColorRes.primary, width: 1.4)),
                      fillColor: ColorRes.white,
                    ),
                    style: MyTextStyle.montserratMedium(
                        size: 15, color: ColorRes.textPrimary),
                    cursorColor: ColorRes.primary,
                    onChanged: controller.onKeyWordChange,
                    onTapOutside: (_) =>
                        FocusManager.instance.primaryFocus?.unfocus(),
                  ),
                ),
                const SizedBox(width: 10),
                AppCircleButton(
                  icon: Icons.tune_rounded,
                  size: 52,
                  iconColor: ColorRes.white,
                  gradient: StyleRes.linearGradient,
                  onTap: () => controller.onFilterSheetOpen(controller),
                ),
              ],
            ),
          ),
          GetBuilder(
            init: controller,
            builder: (context) {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(12, 2, 20, 8),
                child: Row(
                  children: [
                    controller.selectedGender != null
                        ? _addFilter(
                            controller.selectedGender == 0
                                ? S.current.female
                                : controller.selectedGender == 1
                                    ? S.current.male
                                    : S.current.both,
                            controller.onRemoveGender)
                        : const SizedBox(),
                    controller.selectedSortBy != null
                        ? _addFilter(
                            controller.selectedSortBy == 0
                                ? S.current.feesLow
                                : controller.selectedSortBy == 1
                                    ? S.current.feesHigh
                                    : S.current.rating,
                            controller.onRemoveSortList)
                        : const SizedBox(),
                    controller.catId != null
                        ? _addFilter(controller.catId?.title ?? '',
                            controller.onRemoveCategory)
                        : const SizedBox(),
                  ],
                ),
              );
            },
          ),
          GetBuilder(
            init: controller,
            builder: (context) {
              return Expanded(
                child: controller.isLoading
                    ? CustomUi.loaderWidget()
                    : ListView.builder(
                        controller: controller.scrollController,
                        padding: EdgeInsets.only(
                            top: 4,
                            bottom:
                                MediaQuery.paddingOf(Get.context!).bottom + 16),
                        itemCount: controller.doctors.length,
                        itemBuilder: (context, index) {
                          return DoctorCard(
                            doctors: controller.doctors[index],
                            index: index,
                            isBookMarkVisible: false,
                            color: ColorRes.snowDrift,
                            onTap: () => controller
                                .onDoctorCardTap(controller.doctors[index]),
                            onBookMarkTap: (doctorId) {},
                          );
                        },
                      ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _addFilter(String value, VoidCallback onTap) {
    return Container(
      height: 36,
      margin: const EdgeInsetsDirectional.only(start: 8, top: 2, bottom: 2),
      decoration: BoxDecoration(
          color: ColorRes.primarySoft,
          border: Border.all(color: ColorRes.iceberg),
          borderRadius: BorderRadius.circular(30)),
      padding: const EdgeInsetsDirectional.only(start: 12, end: 5),
      child: Row(
        children: [
          Text(
            value,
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
