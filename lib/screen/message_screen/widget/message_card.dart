import 'package:flutter/material.dart';
import 'package:patient_flutter/common/brand.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/common_fun.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/chat/chat.dart';
import 'package:patient_flutter/model/user/registration.dart';
import 'package:patient_flutter/screen/message_chat_screen/message_chat_screen.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/font_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class MessageCard extends StatelessWidget {
  final Conversation? conversation;
  final RegistrationData? userData;
  final Function(Conversation? user) onLongPress;

  const MessageCard(
      {Key? key,
      required this.conversation,
      this.userData,
      required this.onLongPress})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool unread = (conversation?.user?.msgCount ?? 0) != 0;
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
      decoration: SectionStyle.decoration,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            Get.to(
              () => MessageChatScreen(
                  userData: userData, conversation: conversation),
            );
          },
          onLongPress: () => onLongPress(conversation),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: unread ? StyleRes.linearGradient : null,
                    color: unread ? null : ColorRes.border,
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                        shape: BoxShape.circle, color: ColorRes.white),
                    child: AppAvatar(
                        name: conversation?.user?.username,
                        image: conversation?.user?.image,
                        size: 54,
                        radius: 27),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        conversation?.user?.username ?? S.current.unKnown,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: MyTextStyle.montserratBold(
                            size: 15, color: ColorRes.ink),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        conversation?.lastMsg ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: unread
                            ? MyTextStyle.montserratSemiBold(
                                size: 13.5, color: ColorRes.textPrimary)
                            : MyTextStyle.montserratRegular(
                                size: 13.5, color: ColorRes.textSecondary),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      CommonFun.timeAgo(DateTime.fromMillisecondsSinceEpoch(
                          int.parse(conversation?.time ?? ''))),
                      style: MyTextStyle.montserratMedium(
                          size: 11.5,
                          color:
                              unread ? ColorRes.primary : ColorRes.textMuted),
                    ),
                    const SizedBox(height: 6),
                    !unread
                        ? const SizedBox(height: 22, width: 22)
                        : Container(
                            height: 22,
                            constraints: const BoxConstraints(minWidth: 22),
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(11),
                                gradient: StyleRes.linearGradient),
                            alignment: Alignment.center,
                            child: Text(
                              conversation?.user?.msgCount?.toString() ?? '0',
                              style: const TextStyle(
                                  fontFamily: FontRes.bold,
                                  fontSize: 11.5,
                                  color: ColorRes.white),
                            ),
                          )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
