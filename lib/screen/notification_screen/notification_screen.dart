import 'package:flutter/material.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/common/top_bar_area.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/notification/notification.dart';
import 'package:patient_flutter/screen/notification_screen/notification_screen_controller.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NotificationScreenController());
    return Scaffold(
      backgroundColor: ColorRes.background,
      body: Column(
        children: [
          TopBarArea(title: S.current.notifications),
          GetBuilder(
            init: controller,
            builder: (context) {
              return Expanded(
                child: controller.isLoading
                    ? CustomUi.loaderWidget()
                    : (controller.notifications?.isEmpty ?? true)
                        ? CustomUi.noData(icon: Icons.notifications_rounded)
                        : ListView.builder(
                            controller: controller.scrollController,
                            padding: EdgeInsets.fromLTRB(0, 16, 0,
                                MediaQuery.paddingOf(Get.context!).bottom + 16),
                            itemCount: controller.notifications?.length,
                            itemBuilder: (context, index) {
                              NotificationData? notifications =
                                  controller.notifications?[index];
                              return Container(
                                margin:
                                    const EdgeInsets.fromLTRB(20, 0, 20, 10),
                                padding: const EdgeInsets.all(14),
                                decoration: SectionStyle.decoration,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const AppIconBadge(
                                        icon:
                                            Icons.notifications_active_rounded),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            notifications?.title ?? '',
                                            style: MyTextStyle.montserratBold(
                                                size: 14.5,
                                                color: ColorRes.ink),
                                          ),
                                          const SizedBox(height: 5),
                                          Text(
                                            notifications?.description ?? '',
                                            style:
                                                MyTextStyle.montserratRegular(
                                                        size: 13,
                                                        color: ColorRes
                                                            .textSecondary)
                                                    .copyWith(height: 1.45),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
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
