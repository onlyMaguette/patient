import 'package:patient_flutter/common/ink_surface.dart';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:patient_flutter/common/animate_expansion.dart';
import 'package:patient_flutter/common/appointment_payment_filed.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/appointment/fetch_appointment.dart';
import 'package:patient_flutter/model/custom/order_summary.dart';
import 'package:patient_flutter/model/global/taxes.dart';
import 'package:patient_flutter/screen/confirm_booking_screen/widget/booking_top_card.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/extention.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/update_res.dart';

class AppointmentBillCard extends StatelessWidget {
  final AppointmentData? appointmentData;
  final Function(bool value) onExpandTap;
  final bool isExpand;

  const AppointmentBillCard(
      {Key? key,
      required this.appointmentData,
      required this.isExpand,
      required this.onExpandTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    OrderSummary orderSummary =
        OrderSummary.fromJson(jsonDecode('${appointmentData?.orderSummary}'));
    final bool isCompleted = appointmentData?.status == 2;
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 4, 20, 12),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: ColorRes.white,
        border: Border.all(color: ColorRes.border),
        boxShadow: StyleRes.cardShadow,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
            decoration: BoxDecoration(
                color: ColorRes.primarySoft,
                borderRadius: BorderRadius.circular(16)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                BookingTopCard(
                  title: S.current.date,
                  value: CustomUi.dateFormat(appointmentData?.date),
                ),
                BookingTopCard(
                  title: S.current.time,
                  value:
                      CustomUi.convert24HoursInto12Hours(appointmentData?.time),
                ),
                BookingTopCard(
                  title: S.current.type,
                  value: appointmentData?.type == 0
                      ? S.current.online
                      : S.current.clinic,
                ),
              ],
            ),
          ),
          AnimatedExpansion(
            expand: isCompleted ? isExpand : true,
            child: Column(
              children: [
                AppointmentPaymentFiled(
                    onCancelCoupon: () {},
                    title: S.current.consultationCharge,
                    amount: orderSummary.serviceAmount ?? 0),
                const SizedBox(height: 3),
                Visibility(
                  visible: orderSummary.couponApply == 1,
                  child: AppointmentPaymentFiled(
                      onCancelCoupon: () {},
                      title: S.current.couponDiscount,
                      amount: orderSummary.discountAmount ?? 0,
                      isCouponCodeVisible: true,
                      couponCode: orderSummary.coupon?.coupon),
                ),
                const SizedBox(height: 3),
                AppointmentPaymentFiled(
                  onCancelCoupon: () {},
                  title: S.current.subTotal,
                  amount: orderSummary.subtotal ?? 0,
                  color: ColorRes.background,
                  titleColor: ColorRes.ink,
                  discountColor: ColorRes.ink,
                ),
                const SizedBox(height: 3),
                Visibility(
                  visible: orderSummary.taxes != null,
                  child: ListView.builder(
                    primary: false,
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    itemCount: orderSummary.taxes?.length,
                    itemBuilder: (context, index) {
                      Taxes? tax = orderSummary.taxes?[index];
                      return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 13),
                        child: Row(
                          children: [
                            Expanded(
                              child: RichText(
                                text: TextSpan(
                                  text: '${tax?.taxTitle} ',
                                  style: MyTextStyle.montserratMedium(
                                      size: 14.5,
                                      color: ColorRes.textSecondary),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: tax?.type == 0
                                          ? '(${tax?.value ?? ''}$percentage)'
                                          : '',
                                      style: MyTextStyle.montserratBold(
                                          color: ColorRes.primary, size: 12.5),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Text(
                              '$dollar${(double.parse('${tax?.taxAmount ?? '0'}')).numFormat}',
                              style: MyTextStyle.montserratBold(
                                  size: 16, color: ColorRes.ink),
                            )
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 5),
                AppointmentPaymentFiled(
                  onCancelCoupon: () {},
                  title: S.current.payableAmount,
                  amount: orderSummary.payableAmount ?? 0,
                  color: ColorRes.ink,
                  titleColor: ColorRes.white,
                  discountColor: ColorRes.white,
                ),
                SizedBox(height: isCompleted ? 0 : 12),
              ],
            ),
          ),
          if (isCompleted)
            InkSurface(
              onTap: () => onExpandTap(!isExpand),
              height: 44,
              width: double.infinity,
              decoration: BoxDecoration(color: ColorRes.background),
              alignment: Alignment.center,
              child: AnimatedRotation(
                turns: isExpand ? 0.5 : 0,
                duration: const Duration(milliseconds: 250),
                child: const Icon(Icons.keyboard_arrow_down_rounded,
                    color: ColorRes.primary, size: 26),
              ),
            ),
        ],
      ),
    );
  }
}
