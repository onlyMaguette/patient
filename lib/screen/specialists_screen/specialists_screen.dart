import 'package:flutter/material.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/category_card.dart';
import 'package:patient_flutter/common/dashboard_top_bar_title.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/specialists_detail_screen/specialists_detail_screen.dart';
import 'package:patient_flutter/screen/specialists_screen/specialists_screen_controller.dart';

class SpecialistsScreen extends StatelessWidget {
  const SpecialistsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SpecialistsScreenController());
    return Container(
      color: ColorRes.background,
      child: Column(
        children: [
          DashboardTopBarTitle(
            title: S.current.specialists,
          ),
          GetBuilder(
            init: controller,
            builder: (context) {
              return Expanded(
                child: GridView.builder(
                  itemCount: controller.categories?.length,
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.45,
                  ),
                  itemBuilder: (context, index) {
                    return CategoryCard(
                      categories: controller.categories?[index],
                      onTap: () {
                        Get.to(
                          () => const SpecialistsDetailScreen(),
                          arguments: controller.categories?[index],
                        );
                      },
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
}
