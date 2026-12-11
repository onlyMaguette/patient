import 'package:flutter/material.dart';
import 'package:patient_flutter/common/brand.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/confirmation_dialog.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/chat/chat.dart';
import 'package:patient_flutter/screen/message_chat_screen/message_chat_screen_controller.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

import 'bottom_selected_item_bar.dart';

class MessageChatTopBar extends StatelessWidget {
  final Conversation? conversation;
  final MessageChatScreenController controller;

  const MessageChatTopBar(
      {Key? key, required this.conversation, required this.controller})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: ColorRes.white,
        border: Border(bottom: BorderSide(color: ColorRes.border)),
      ),
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      child: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            AnimatedOpacity(
              opacity: controller.timeStamp.isEmpty ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 500),
              child: Row(
                children: [
                  AppCircleButton(
                    icon: Icons.arrow_back_ios_new_rounded,
                    iconSize: 18,
                    tooltip:
                        MaterialLocalizations.of(context).backButtonTooltip,
                    onTap: () {
                      Get.back();
                    },
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  AppAvatar(
                      name: conversation?.user?.username,
                      image: conversation?.user?.image,
                      size: 46,
                      radius: 15),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          conversation?.user?.username ?? S.current.unKnown,
                          style: MyTextStyle.montserratBold(
                            size: 16,
                            color: ColorRes.ink,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(
                          height: 2,
                        ),
                        Text(
                          conversation?.user?.designation ?? '',
                          style: MyTextStyle.montserratMedium(
                              size: 13, color: ColorRes.havelockBlue),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            AnimatedOpacity(
              opacity: controller.timeStamp.isNotEmpty ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 500),
              child: Visibility(
                visible: controller.timeStamp.isNotEmpty,
                child: BottomSelectedItemBar(
                  onBackTap: controller.onMsgDeleteBackTap,
                  selectedItemCount: controller.timeStamp.length,
                  onItemDelete: () {
                    Get.dialog(
                      ConfirmationDialog(
                        onPositiveBtn: controller.onChatItemDelete,
                        title: controller.timeStamp.length == 1
                            ? '${S.current.deleteMessage}?'
                            : '${S.current.delete} ${controller.timeStamp.length} ${S.current.messages}?',
                        positiveText: S.current.deleteForMe,
                        positiveTextColor: ColorRes.danger,
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
