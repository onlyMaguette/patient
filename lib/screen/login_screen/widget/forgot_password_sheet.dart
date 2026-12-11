import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/common/safe_area_res.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/registration_screen/registration_screen.dart';

class ForgotPasswordSheet extends StatelessWidget {
  final VoidCallback onPressed;
  final TextEditingController forgotController;

  const ForgotPasswordSheet(
      {super.key, required this.onPressed, required this.forgotController});

  @override
  Widget build(BuildContext context) {
    return SheetSafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            AppSheetHeader(
                title: S.of(context).forgotPassword, onClose: () => Get.back()),
            TextWithTextField(
              title: S.of(context).email,
              controller: forgotController,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 8),
            AppPrimaryButton(title: S.of(context).send, onTap: onPressed),
          ],
        ),
      ),
    );
  }
}
