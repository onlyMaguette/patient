import 'package:flutter/material.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/extention.dart';
import 'package:patient_flutter/utils/font_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/update_res.dart';

class AppointmentPaymentFiled extends StatelessWidget {
  final String title;
  final num amount;
  final String? couponCode;
  final bool isCouponCodeVisible;
  final bool isCloseBtnVisible;
  final VoidCallback onCancelCoupon;
  final Color color;
  final Color titleColor;
  final Color discountColor;

  const AppointmentPaymentFiled(
      {Key? key,
      required this.title,
      required this.amount,
      this.couponCode,
      this.isCouponCodeVisible = false,
      this.isCloseBtnVisible = false,
      required this.onCancelCoupon,
      this.color = ColorRes.aquaHaze,
      this.titleColor = ColorRes.davyGrey,
      this.discountColor = ColorRes.tuftsBlue})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color == ColorRes.aquaHaze ? Colors.transparent : color,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                title,
                style: MyTextStyle.montserratMedium(
                    size: 14.5,
                    color: titleColor == ColorRes.davyGrey
                        ? ColorRes.textSecondary
                        : titleColor),
              ),
              const SizedBox(width: 10),
              const Spacer(),
              Text(
                '${isCouponCodeVisible == true ? '-' : ''}$dollar${int.parse('$amount').numFormat}',
                style: TextStyle(
                    fontFamily: FontRes.bold,
                    fontSize: 16,
                    color: discountColor == ColorRes.tuftsBlue
                        ? ColorRes.ink
                        : discountColor),
              )
            ],
          ),
          Visibility(
            visible: isCouponCodeVisible,
            child: const SizedBox(
              height: 10,
            ),
          ),
          Visibility(
            visible: isCouponCodeVisible,
            child: FittedBox(
              child: Container(
                decoration: BoxDecoration(
                    color: ColorRes.successSoft,
                    border: Border.all(
                        color: ColorRes.success.withValues(alpha: 0.3)),
                    borderRadius: BorderRadius.circular(10)),
                child: Row(
                  children: [
                    Container(
                      height: 30,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      alignment: Alignment.center,
                      child: Text(
                        '$couponCode'.toUpperCase(),
                        style: const TextStyle(
                            color: ColorRes.success,
                            fontFamily: FontRes.bold,
                            letterSpacing: 0.6,
                            fontSize: 13),
                      ),
                    ),
                    Visibility(
                      visible: isCloseBtnVisible,
                      child: InkWell(
                        onTap: onCancelCoupon,
                        child: Container(
                          height: 30,
                          width: 28,
                          child: const Icon(
                            Icons.close_rounded,
                            size: 16,
                            color: ColorRes.success,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
