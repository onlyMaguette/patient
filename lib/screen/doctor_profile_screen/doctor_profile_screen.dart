import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/common/brand.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/doctor_profile_screen/doctor_profile_screen_controller.dart';
import 'package:patient_flutter/screen/doctor_profile_screen/widget/award_page.dart';
import 'package:patient_flutter/screen/doctor_profile_screen/widget/detail_page.dart';
import 'package:patient_flutter/screen/doctor_profile_screen/widget/doctor_profile_card.dart';
import 'package:patient_flutter/screen/doctor_profile_screen/widget/education_page.dart';
import 'package:patient_flutter/screen/doctor_profile_screen/widget/experience_page.dart';
import 'package:patient_flutter/screen/doctor_profile_screen/widget/list_of_category.dart';
import 'package:patient_flutter/screen/doctor_profile_screen/widget/review_page.dart';
import 'package:patient_flutter/screen/select_date_time_screen/select_date_time_screen.dart';
import 'package:patient_flutter/utils/asset_res.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/extention.dart';
import 'package:patient_flutter/utils/font_res.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/common/safe_area_res.dart';
import 'package:patient_flutter/utils/update_res.dart';

class DoctorProfileScreen extends StatelessWidget {
  const DoctorProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DoctorProfileScreenController());
    return Scaffold(
      backgroundColor: ColorRes.background,
      body: CustomScrollView(
        controller: controller.scrollController,
        physics: const BouncingScrollPhysics(),
        slivers: [
          GetBuilder(
            init: controller,
            builder: (controller) {
              final topInset = MediaQuery.paddingOf(context).top;
              const double expanded = 318;
              return SliverAppBar(
                pinned: true,
                stretch: true,
                backgroundColor: ColorRes.midnight,
                surfaceTintColor: ColorRes.midnight,
                systemOverlayStyle: AppTheme.lightIcons,
                expandedHeight: expanded,
                collapsedHeight: 64,
                toolbarHeight: 64,
                shadowColor: Colors.transparent,
                automaticallyImplyLeading: false,
                titleSpacing: 0,
                shape: const RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.vertical(bottom: Radius.circular(30)),
                ),
                clipBehavior: Clip.antiAlias,
                title: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      _GlassButton(
                        icon: Icons.arrow_back_rounded,
                        onTap: () => Get.back(result: controller.isBackFavDoc),
                      ),
                      Expanded(
                        child: LayoutBuilder(builder: (context, _) {
                          final settings =
                              context.dependOnInheritedWidgetOfExactType<
                                  FlexibleSpaceBarSettings>();
                          double t = 1;
                          if (settings != null) {
                            final range =
                                settings.maxExtent - settings.minExtent;
                            t = range <= 0
                                ? 1
                                : 1 -
                                    ((settings.currentExtent -
                                                settings.minExtent) /
                                            range)
                                        .clamp(0.0, 1.0);
                          }
                          return Opacity(
                            opacity: ((t - 0.6) / 0.4).clamp(0.0, 1.0),
                            child: Text(
                              controller.doctorData?.name ?? S.current.unKnown,
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontFamily: FontRes.bold,
                                  fontSize: 17,
                                  color: ColorRes.white),
                            ),
                          );
                        }),
                      ),
                      GetBuilder(
                        init: controller,
                        builder: (_) => _GlassButton(
                          icon: controller.isFavouriteId
                              ? Icons.bookmark_rounded
                              : Icons.bookmark_border_rounded,
                          active: controller.isFavouriteId,
                          onTap: controller.updateProfileApiCall,
                        ),
                      ),
                    ],
                  ),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  collapseMode: CollapseMode.parallax,
                  stretchModes: const [StretchMode.zoomBackground],
                  background: BrandBackdrop(
                    pulse: false,
                    child: Padding(
                      padding: EdgeInsets.only(
                          top: topInset + 64, left: 24, right: 24, bottom: 26),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          AppAvatar(
                            name: controller.doctorData?.name,
                            image: controller.doctorData?.image,
                            size: 92,
                            radius: 30,
                            ring: true,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            controller.doctorData?.name ?? S.current.unKnown,
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontFamily: FontRes.extraBold,
                                fontSize: 23,
                                color: ColorRes.white,
                                letterSpacing: -0.5),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if ((controller.doctorData?.designation ?? '')
                                  .isNotEmpty)
                                Flexible(
                                  child: _HeaderPill(
                                    icon: specialityIcon(
                                        controller.doctorData?.designation),
                                    text: controller.doctorData?.designation ??
                                        '',
                                  ),
                                ),
                              if (!(controller.doctorData?.rating == null ||
                                  controller.doctorData?.rating == 0.0)) ...[
                                const SizedBox(width: 8),
                                _HeaderPill(
                                  icon: Icons.star_rounded,
                                  iconColor: const Color(0xffFFC65C),
                                  text: controller.doctorData?.rating
                                          ?.toStringAsFixed(1) ??
                                      '',
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          SliverToBoxAdapter(
            child: GetBuilder(
              init: controller,
              builder: (context) {
                return controller.isLoading
                    ? CustomUi.loaderWidget()
                    : Column(
                        children: [
                          Column(
                            children: [
                              DoctorProfileCard(data: controller.doctorData),
                              const SizedBox(
                                height: 14,
                              ),
                              ListOfCategory(
                                categories: controller.list,
                                onCategoryChange: controller.onCategoryChange,
                                selectedCategoryIndex:
                                    controller.selectedCategoryIndex,
                              ),
                              const SizedBox(
                                height: 14,
                              ),
                              controller.selectedCategoryIndex == 0
                                  ? DetailPage(controller: controller)
                                  : controller.selectedCategoryIndex == 1
                                      ? ReviewPage(controller: controller)
                                      : controller.selectedCategoryIndex == 2
                                          ? EducationPage(
                                              controller: controller)
                                          : controller.selectedCategoryIndex ==
                                                  3
                                              ? ExperiencePage(
                                                  controller: controller)
                                              : AwardPage(
                                                  controller: controller)
                            ],
                          ),
                        ],
                      );
              },
            ),
          )
        ],
      ),
      bottomNavigationBar: SafeBottomArea(
        color: ColorRes.white,
        showShadow: true,
        child: Row(
          children: [
            Expanded(
              child: GetBuilder(
                init: controller,
                builder: (_) {
                  return AppPrimaryButton(
                    title:
                        '${S.current.bookNow} : $dollar${(controller.doctorData?.consultationFee ?? 0).numFormat}',
                    icon: Icons.event_available_rounded,
                    onTap: () {
                      Get.to(
                          () => const SelectDateTimeScreen(addAppointment: 0),
                          arguments: [controller.doctorData, null]);
                    },
                  );
                },
              ),
            ),
            const SizedBox(width: 10),
            Material(
              color: ColorRes.primarySoft,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: controller.onChatBtnTap,
                child: Container(
                  height: 56,
                  width: 56,
                  padding: const EdgeInsets.all(17),
                  child: Image.asset(AssetRes.icChat, color: ColorRes.primary),
                ),
              ),
            ),
            Visibility(
              visible: controller.doctorData?.mobileNumber != null ||
                  controller.doctorData!.mobileNumber!.isNotEmpty,
              child: Padding(
                padding: const EdgeInsetsDirectional.only(start: 10),
                child: Material(
                  color: ColorRes.successSoft,
                  borderRadius: BorderRadius.circular(16),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: controller.onCallBtnTap,
                    child: const SizedBox(
                      height: 56,
                      width: 56,
                      child: Icon(Icons.call_rounded, color: ColorRes.success),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GlassButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool active;

  const _GlassButton(
      {required this.icon, required this.onTap, this.active = false});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: active ? ColorRes.white : ColorRes.white.withValues(alpha: 0.14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: ColorRes.white.withValues(alpha: 0.18)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(icon,
              size: 22, color: active ? ColorRes.primary : ColorRes.white),
        ),
      ),
    );
  }
}

class _HeaderPill extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color iconColor;

  const _HeaderPill(
      {required this.icon,
      required this.text,
      this.iconColor = ColorRes.white});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: ColorRes.white.withValues(alpha: 0.13),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: ColorRes.white.withValues(alpha: 0.16)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: iconColor),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                  fontFamily: FontRes.semiBold,
                  fontSize: 13,
                  color: ColorRes.white),
            ),
          ),
        ],
      ),
    );
  }
}
