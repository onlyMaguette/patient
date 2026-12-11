import 'package:flutter/material.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/dashboard_top_bar_title.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/message_screen/message_screen_controller.dart';
import 'package:patient_flutter/screen/message_screen/widget/message_card.dart';

class MessageScreen extends StatelessWidget {
  const MessageScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MessageScreenController());
    return Container(
      color: ColorRes.background,
      child: Column(
        children: [
          DashboardTopBarTitle(title: S.current.messages),
          GetBuilder(
            init: controller,
            builder: (c) => Expanded(
              child: controller.userList.isEmpty
                  ? CustomUi.noData(icon: Icons.forum_rounded)
                  : ListView.builder(
                      itemCount: controller.userList.length,
                      padding: const EdgeInsets.fromLTRB(0, 4, 0, 16),
                      itemBuilder: (context, index) {
                        return MessageCard(
                          conversation: controller.userList[index],
                          userData: controller.userData,
                          onLongPress: controller.onLongPress,
                        );
                      },
                    ),
            ),
          )
        ],
      ),
    );
  }
}
