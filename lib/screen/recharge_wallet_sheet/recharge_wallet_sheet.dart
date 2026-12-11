import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/common/safe_area_res.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/recharge_wallet_sheet/recharge_wallet_sheet_controller.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:patient_flutter/utils/update_res.dart';

class RechargeWalletSheet extends StatelessWidget {
  final int screenType;

  const RechargeWalletSheet({Key? key, required this.screenType})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RechargeWalletSheetController());
    return SheetSafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          AppSheetHeader(
            title: screenType == 1
                ? S.current.rechargeWallet
                : S.current.insufficientBalance,
            subtitle: screenType == 1
                ? S.current.addMoneyToYourWallet
                : S.current.thereIsNotEnoughEtc,
          ),
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 20),
                    decoration: BoxDecoration(
                      gradient: StyleRes.headerGradient,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: StyleRes.primaryShadow,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GetBuilder(
                          init: controller,
                          builder: (_) {
                            return FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: AlignmentDirectional.centerStart,
                              child: Text(
                                '${controller.settings?.currency}${controller.selectedAmount}',
                                style: MyTextStyle.montserratExtraBold(
                                    size: 36, color: ColorRes.white),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 6),
                        Text(
                          S.current.pleaseRechargeEtc,
                          style: MyTextStyle.montserratMedium(
                              size: 13,
                              color: ColorRes.white.withValues(alpha: 0.85)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  Text(
                    S.current.selectAmount,
                    style: SectionStyle.title,
                  ),
                  const SizedBox(height: 12),
                  GetBuilder(
                      init: controller,
                      builder: (controller) {
                        return Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: List.generate(
                            controller.list.length,
                            (index) {
                              final bool selected =
                                  controller.selectedAmountIndex == index;
                              return GestureDetector(
                                onTap: () {
                                  controller.onCategoryChange(index);
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  height: 42,
                                  alignment: Alignment.center,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 22,
                                  ),
                                  decoration: BoxDecoration(
                                      gradient: selected
                                          ? StyleRes.linearGradient
                                          : null,
                                      color: selected
                                          ? null
                                          : ColorRes.background,
                                      border: Border.all(
                                          color: selected
                                              ? Colors.transparent
                                              : ColorRes.border),
                                      borderRadius: BorderRadius.circular(30)),
                                  child: Text(
                                    controller.list[index] == otherCap
                                        ? controller.list[index]
                                        : '${controller.settings?.currency}${controller.list[index]}',
                                    style: MyTextStyle.montserratSemiBold(
                                      size: 14,
                                      color: selected
                                          ? ColorRes.white
                                          : ColorRes.textPrimary,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      }),
                  const SizedBox(height: 14),
                  GetBuilder(
                    init: controller,
                    builder: (_) {
                      return Visibility(
                        visible: controller.list[
                                    controller.selectedAmountIndex ?? 0] ==
                                otherCap
                            ? true
                            : false,
                        child: Container(
                          height: 54,
                          decoration: BoxDecoration(
                              color: ColorRes.aquaHaze,
                              borderRadius: BorderRadius.circular(14)),
                          alignment: Alignment.center,
                          child: TextField(
                            controller: controller.amountController,
                            onTap: () => controller
                                .onCategoryChange(controller.list.length - 1),
                            focusNode: controller.amountFocusNode,
                            maxLength: 6,
                            decoration: InputDecoration(
                              filled: false,
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              counterText: '',
                              isDense: true,
                              contentPadding:
                                  const EdgeInsets.symmetric(horizontal: 15),
                              hintText: S.current.enterAmountOfYourChoice,
                              hintStyle: MyTextStyle.montserratMedium(
                                  size: 14.5, color: ColorRes.textMuted),
                            ),
                            onChanged: controller.onTextChange,
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.number,
                            style: MyTextStyle.montserratSemiBold(
                                size: 15, color: ColorRes.textPrimary),
                            cursorColor: ColorRes.primary,
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          AppPrimaryButton(
            onTap: () => controller.onContinueTap(screenType),
            title: S.current.continueText,
          ),
        ],
      ),
    );
  }
}
