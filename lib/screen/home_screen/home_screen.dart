import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/category_card.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/doctor/fetch_doctor.dart';
import 'package:patient_flutter/screen/home_screen/home_screen_controller.dart';
import 'package:patient_flutter/screen/home_screen/widget/best_doctor_profile_card.dart';
import 'package:patient_flutter/screen/home_screen/widget/home_top_area.dart';
import 'package:patient_flutter/screen/home_screen/widget/today_appointment.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/font_res.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeScreenController());
    return Scaffold(
      backgroundColor: ColorRes.background,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GetBuilder(
            init: controller,
            builder: (context) {
              return HomeTopArea(
                userData: controller.userData,
              );
            },
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(top: 4),
              child: Column(
                children: [
                  GetBuilder(
                      init: controller,
                      builder: (context) {
                        return TodayAppointment(
                          appointments: controller.appointments,
                        );
                      }),
                  GetBuilder(
                      init: controller,
                      builder: (context) {
                        return _categoryTitle(
                            title: S.current.findBySpecialities,
                            onTap: () {},
                            viewAllVisibility:
                                (controller.categories?.length ?? 0) > 4
                                    ? true
                                    : false);
                      }),
                  GetBuilder(
                    init: controller,
                    builder: (controller) {
                      return GridView.builder(
                        itemCount: (controller.categories?.length ?? 0) > 4
                            ? 4
                            : controller.categories?.length,
                        shrinkWrap: true,
                        primary: false,
                        padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 12,
                                crossAxisSpacing: 12,
                                childAspectRatio: 1.3),
                        itemBuilder: (context, index) {
                          return CategoryCard(
                            onTap: () =>
                                controller.onSpecialistsDetailScreenNavigate(
                                    controller.categories?[index]),
                            categories: controller.categories?[index],
                          );
                        },
                      );
                    },
                  ),
                  GetBuilder(
                    init: controller,
                    builder: (context) {
                      return ListView.builder(
                        primary: false,
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        itemCount: controller.categories?.length ?? 0,
                        itemBuilder: (context, index) {
                          return Visibility(
                            visible: (controller.categories?[index].doctors ==
                                        null ||
                                    controller
                                        .categories![index].doctors!.isEmpty)
                                ? false
                                : true,
                            child: Column(
                              children: [
                                const SizedBox(
                                  height: 10,
                                ),
                                _categoryTitle(
                                    title:
                                        (controller.categories?[index].title ??
                                                    '')
                                                .capitalizeFirst ??
                                            '',
                                    onTap: () => controller
                                        .onSpecialistsDetailScreenNavigate(
                                            controller.categories?[index]),
                                    viewAllVisibility: (controller
                                                    .categories?[index]
                                                    .doctors
                                                    ?.length ??
                                                0) >
                                            2
                                        ? true
                                        : false),
                                const SizedBox(
                                  height: 8,
                                ),
                                SizedBox(
                                  height: 182,
                                  width: double.infinity,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 14),
                                    itemCount: controller.categories?[index]
                                            .doctors?.length ??
                                        0,
                                    itemBuilder: (context, doctorIndex) {
                                      Doctor? d = controller.categories?[index]
                                          .doctors?[doctorIndex];
                                      return BestDoctorProfileCard(
                                        doctor: d,
                                        onDoctorCardTap:
                                            controller.onDoctorCardTap,
                                      );
                                    },
                                  ),
                                )
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
                  const SizedBox(
                    height: 16,
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _categoryTitle(
      {required String title,
      required VoidCallback onTap,
      bool viewAllVisibility = true}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 12, 0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                  fontFamily: FontRes.bold, fontSize: 17, color: ColorRes.ink),
            ),
          ),
          Visibility(
            visible: viewAllVisibility,
            child: TextButton(
              onPressed: onTap,
              style: TextButton.styleFrom(
                minimumSize: const Size(0, 36),
                padding: const EdgeInsets.symmetric(horizontal: 8),
              ),
              child: Text(
                S.current.viewAll,
                style: const TextStyle(
                    fontFamily: FontRes.bold,
                    fontSize: 13.5,
                    color: ColorRes.primary),
              ),
            ),
          )
        ],
      ),
    );
  }
}
