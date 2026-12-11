import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/common/safe_area_res.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrCodeSheet extends StatelessWidget {
  final int? appointmentId;

  const QrCodeSheet({Key? key, this.appointmentId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double qrSize = (Get.width / 2).clamp(160.0, 260.0);
    return SheetSafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppSheetHeader(
              title: S.current.showThisQRAtClinic,
              subtitle: S.current.offerThisQRAtClinicShop,
            ),
            Container(
              margin: const EdgeInsets.only(top: 8, bottom: 16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: ColorRes.white,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: ColorRes.border),
                boxShadow: [
                  BoxShadow(
                    color: ColorRes.primary.withValues(alpha: 0.12),
                    blurRadius: 30,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: QrImageView(
                data: "$appointmentId",
                version: QrVersions.auto,
                size: qrSize,
                errorCorrectionLevel: 2,
                gapless: false,
                eyeStyle: const QrEyeStyle(
                    eyeShape: QrEyeShape.square, color: ColorRes.ink),
                dataModuleStyle: const QrDataModuleStyle(
                    dataModuleShape: QrDataModuleShape.square,
                    color: ColorRes.ink),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
