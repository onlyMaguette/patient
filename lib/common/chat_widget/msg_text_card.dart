import 'package:flutter/material.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:get/get.dart';

class MsgTextCard extends StatelessWidget {
  final String msg;
  final Color cardColor;
  final Color textColor;

  const MsgTextCard(
      {Key? key,
      required this.msg,
      required this.cardColor,
      required this.textColor})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxWidth: Get.width / 1.3,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: cardColor == ColorRes.havelockBlue ? null : cardColor,
        gradient:
            cardColor == ColorRes.havelockBlue ? StyleRes.linearGradient : null,
        border: cardColor == ColorRes.havelockBlue
            ? null
            : Border.all(color: ColorRes.border),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        msg,
        style: TextStyle(
            color: textColor == ColorRes.davyGrey
                ? ColorRes.textPrimary
                : textColor,
            fontSize: 14.5,
            height: 1.4),
      ),
    );
  }
}
