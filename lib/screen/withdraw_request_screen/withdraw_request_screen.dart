import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/patient_text_filed.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/common/safe_area_res.dart';
import 'package:patient_flutter/common/top_bar_area.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/withdraw_request_screen/withdraw_request_screen_controller.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:patient_flutter/utils/update_res.dart';

class WithdrawRequestScreen extends StatelessWidget {
  const WithdrawRequestScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(WithdrawRequestScreenController());
    return Scaffold(
      backgroundColor: ColorRes.white,
      body: Column(
        children: [
          TopBarArea(title: S.current.withdrawRequest),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 16),
              child: GetBuilder(
                init: controller,
                builder: (context) {
                  return Column(
                    children: [
                      Container(
                        width: double.infinity,
                        margin: const EdgeInsets.fromLTRB(20, 16, 20, 4),
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          gradient: StyleRes.headerGradient,
                          borderRadius: BorderRadius.circular(22),
                          boxShadow: StyleRes.primaryShadow,
                        ),
                        child: Row(
                          children: [
                            Container(
                              height: 44,
                              width: 44,
                              decoration: BoxDecoration(
                                color: ColorRes.white.withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: const Icon(
                                  Icons.account_balance_wallet_rounded,
                                  color: ColorRes.white),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    S.current.amount,
                                    style: MyTextStyle.montserratMedium(
                                        size: 13.5,
                                        color: ColorRes.white
                                            .withValues(alpha: 0.85)),
                                  ),
                                  const SizedBox(height: 4),
                                  FittedBox(
                                    fit: BoxFit.scaleDown,
                                    alignment: AlignmentDirectional.centerStart,
                                    child: Text(
                                      '$dollar${controller.wallet}',
                                      style: MyTextStyle.montserratExtraBold(
                                          size: 28, color: ColorRes.white),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      PatientTextField(
                        title: S.current.bankName,
                        exampleTitle: "",
                        hintTitle: "",
                        controller: controller.bankNameController,
                        titleTextStyle: MyTextStyle.montserratSemiBold(
                          size: 15,
                          color: ColorRes.charcoalGrey,
                        ),
                        errorColor: controller.isBankName
                            ? ColorRes.bittersweet.withValues(alpha: 0.2)
                            : ColorRes.whiteSmoke,
                      ),
                      PatientTextField(
                        title: S.current.accountNumber,
                        exampleTitle: "",
                        hintTitle: "",
                        controller: controller.accountNumberController,
                        titleTextStyle: MyTextStyle.montserratSemiBold(
                            size: 15, color: ColorRes.charcoalGrey),
                        errorColor: controller.isAccountNumber
                            ? ColorRes.bittersweet.withValues(alpha: 0.2)
                            : ColorRes.whiteSmoke,
                        textInputType: TextInputType.number,
                      ),
                      PatientTextField(
                        title: S.current.reEnterAccountNumber,
                        exampleTitle: "",
                        hintTitle: "",
                        controller: controller.reAccountNumberController,
                        titleTextStyle: MyTextStyle.montserratSemiBold(
                            size: 15, color: ColorRes.charcoalGrey),
                        errorColor: controller.isReAccountNumber
                            ? ColorRes.bittersweet.withValues(alpha: 0.2)
                            : ColorRes.whiteSmoke,
                        textInputType: TextInputType.number,
                      ),
                      PatientTextField(
                        title: S.current.holdersName,
                        exampleTitle: "",
                        hintTitle: "",
                        controller: controller.holderNameController,
                        titleTextStyle: MyTextStyle.montserratSemiBold(
                            size: 15, color: ColorRes.charcoalGrey),
                        errorColor: controller.isHolderName
                            ? ColorRes.bittersweet.withValues(alpha: 0.2)
                            : ColorRes.whiteSmoke,
                      ),
                      PatientTextField(
                        title: S.current.swiftCode,
                        exampleTitle: "",
                        hintTitle: "",
                        controller: controller.swiftCodeController,
                        titleTextStyle: MyTextStyle.montserratSemiBold(
                            size: 15, color: ColorRes.charcoalGrey),
                        errorColor: controller.isSwiftCode
                            ? ColorRes.bittersweet.withValues(alpha: 0.2)
                            : ColorRes.whiteSmoke,
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
          SafeBottomArea(
            color: ColorRes.white,
            showShadow: true,
            child: AppPrimaryButton(
              title: S.current.submit,
              onTap: controller.onSubmitTap,
            ),
          )
        ],
      ),
    );
  }
}
