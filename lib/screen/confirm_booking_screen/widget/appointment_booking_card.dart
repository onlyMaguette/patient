import 'package:patient_flutter/common/ink_surface.dart';
import 'package:flutter/material.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:patient_flutter/common/appointment_payment_filed.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/appointment/coupon.dart';
import 'package:patient_flutter/model/custom/categories.dart';
import 'package:patient_flutter/model/global/taxes.dart';
import 'package:patient_flutter/screen/confirm_booking_screen/confirm_booking_screen_controller.dart';
import 'package:patient_flutter/screen/confirm_booking_screen/widget/booking_top_card.dart';
import 'package:patient_flutter/utils/asset_res.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/extention.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/update_res.dart';

class AppointmentBookingCard extends StatelessWidget {
  final bool isApplyCouponVisible;
  final AppointmentDetail? detail;
  final List<CouponData>? coupons;
  final ConfirmBookingScreenController? controller;

  const AppointmentBookingCard({
    Key? key,
    this.isApplyCouponVisible = true,
    this.coupons,
    this.detail,
    this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 12, 20, 0),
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
                    value: CustomUi.dateFormat(detail?.date)),
                BookingTopCard(
                    title: S.current.time,
                    value: CustomUi.convert24HoursInto12Hours(detail?.time)),
                BookingTopCard(
                  title: S.current.type,
                  value:
                      detail?.type == 0 ? S.current.online : S.current.clinic,
                ),
              ],
            ),
          ),
          AppointmentPaymentFiled(
            title: S.current.consultationCharge,
            amount: detail?.serviceAmount ?? 0,
            onCancelCoupon: () {},
          ),
          const SizedBox(
            height: 3,
          ),
          Visibility(
            visible: controller?.selectedCoupon != null,
            child: AppointmentPaymentFiled(
              title: S.current.couponDiscount,
              amount: controller?.discountAmount ?? 0,
              isCouponCodeVisible: true,
              couponCode: controller?.selectedCoupon?.coupon,
              isCloseBtnVisible: true,
              onCancelCoupon: () {
                controller?.onCouponCancel();
              },
            ),
          ),
          const SizedBox(
            height: 3,
          ),
          AppointmentPaymentFiled(
            title: S.current.subTotal,
            amount: controller?.subTotal ?? 0,
            onCancelCoupon: () {},
            color: ColorRes.background,
            titleColor: ColorRes.ink,
            discountColor: ColorRes.ink,
          ),
          const SizedBox(
            height: 3,
          ),
          Visibility(
            visible: controller?.taxes != null || controller!.taxes.isNotEmpty,
            child: ListView.builder(
              primary: false,
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              itemCount: controller?.taxes.length,
              itemBuilder: (context, index) {
                Taxes? tax = controller?.taxes[index];
                return Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          RichText(
                            text: TextSpan(
                              text: '${tax?.taxTitle} ',
                              style: MyTextStyle.montserratMedium(
                                  size: 14.5, color: ColorRes.textSecondary),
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
                          const Spacer(),
                          Text(
                            '$dollar${double.parse('${tax?.taxAmount}').numFormat}',
                            style: MyTextStyle.montserratBold(
                                size: 16, color: ColorRes.ink),
                          )
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(
            height: 5,
          ),
          AppointmentPaymentFiled(
            title: S.current.payableAmount,
            amount: controller?.payableAmount ?? 0,
            onCancelCoupon: () {},
            color: ColorRes.ink,
            titleColor: ColorRes.white,
            discountColor: ColorRes.white,
          ),
          Visibility(
            visible: controller?.selectedCoupon == null,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: InkSurface(
                onTap: controller?.onApplyCouponTap,
                height: 50,
                decoration: BoxDecoration(
                  color: ColorRes.primarySoft,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: ColorRes.iceberg),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      AssetRes.icVoucher,
                      width: 20,
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Text(
                      S.current.applyCoupon,
                      style: MyTextStyle.montserratBold(
                          size: 14, color: ColorRes.primary),
                    )
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
