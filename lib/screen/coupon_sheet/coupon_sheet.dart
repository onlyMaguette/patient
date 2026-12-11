import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/common/safe_area_res.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/appointment/coupon.dart';
import 'package:patient_flutter/screen/coupon_sheet/coupon_sheet_controller.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:patient_flutter/utils/update_res.dart';

class CouponSheet extends StatelessWidget {
  final Function(CouponData? coupon) onCouponTap;

  const CouponSheet({
    Key? key,
    required this.onCouponTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CouponSheetController());
    return SheetSafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppSheetHeader(
            title: S.current.applyCoupon,
            subtitle: S.current.tapOnACouponEtc,
          ),
          Flexible(
            child: GetBuilder(
              init: controller,
              builder: (_) {
                return controller.isLoading
                    ? SizedBox(height: 200, child: CustomUi.loaderWidget())
                    : ListView.builder(
                        shrinkWrap: true,
                        padding: const EdgeInsets.only(bottom: 8),
                        itemCount: controller.coupons?.length,
                        itemBuilder: (context, index) {
                          CouponData? coupons = controller.coupons?[index];
                          return _CouponTile(
                            coupon: coupons,
                            onTap: () => onCouponTap(coupons),
                          );
                        },
                      );
              },
            ),
          )
        ],
      ),
    );
  }
}

class _CouponTile extends StatelessWidget {
  final CouponData? coupon;
  final VoidCallback onTap;

  const _CouponTile({required this.coupon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: ColorRes.white,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: ColorRes.border),
            ),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 64,
                    decoration:
                        const BoxDecoration(gradient: StyleRes.headerGradient),
                    child: const Icon(Icons.local_offer_rounded,
                        color: ColorRes.white, size: 26),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            (coupon?.heading ?? '').toUpperCase(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: MyTextStyle.montserratBold(
                                size: 14.5, color: ColorRes.ink),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            '${S.current.max} $dollar${coupon?.maxDiscountAmount.toString() ?? ''}'
                                .toUpperCase(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: MyTextStyle.montserratSemiBold(
                                size: 12, color: ColorRes.success),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            coupon?.description ?? '',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: MyTextStyle.montserratRegular(
                              size: 12.5,
                              color: ColorRes.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 10),
                          DottedBorder(
                            color: ColorRes.primary,
                            radius: const Radius.circular(10),
                            strokeWidth: 1.4,
                            dashPattern: const [5, 3],
                            borderType: BorderType.RRect,
                            padding: EdgeInsets.zero,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                  color: ColorRes.primarySoft,
                                  borderRadius: BorderRadius.circular(10)),
                              child: Text(
                                (coupon?.coupon ?? '').toUpperCase(),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: MyTextStyle.montserratExtraBold(
                                        size: 14, color: ColorRes.primary)
                                    .copyWith(letterSpacing: 1),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
