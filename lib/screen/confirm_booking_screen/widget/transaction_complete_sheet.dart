import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/common/safe_area_res.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class TransactionCompleteSheet extends StatelessWidget {
  const TransactionCompleteSheet({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SheetSafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 16),
            FadeSlideIn(
              child: Container(
                width: 104,
                height: 104,
                decoration: const BoxDecoration(
                  color: ColorRes.successSoft,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Container(
                  width: 72,
                  height: 72,
                  decoration: const BoxDecoration(
                    color: ColorRes.success,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check_rounded,
                      size: 42, color: ColorRes.white),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              S.current.transactionSuccessful,
              textAlign: TextAlign.center,
              style: MyTextStyle.montserratExtraBold(
                  size: 20, color: ColorRes.ink),
            ),
            const SizedBox(height: 14),
            Text(
              S.current.fundsHaveBeenAddedEtc,
              textAlign: TextAlign.center,
              style: MyTextStyle.montserratSemiBold(
                  size: 15, color: ColorRes.textPrimary),
            ),
            const SizedBox(height: 8),
            Text(
              S.current.nowYouCanBookAppointmentsEtc,
              textAlign: TextAlign.center,
              style: MyTextStyle.montserratRegular(
                  size: 13.5, color: ColorRes.textSecondary),
            ),
            const SizedBox(height: 28),
            AppPrimaryButton(
              onTap: () {
                Get.back();
              },
              title: S.current.continueText,
            ),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }
}
