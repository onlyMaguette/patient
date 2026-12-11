import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/brand.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/appointment/fetch_appointment.dart';
import 'package:patient_flutter/model/doctor/fetch_doctor.dart';
import 'package:patient_flutter/screen/appointment_screen/widget/qr_code_screen.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/extention.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:patient_flutter/utils/update_res.dart';

class AppointmentCard extends StatelessWidget {
  final AppointmentData? appointmentData;

  const AppointmentCard({
    Key? key,
    this.appointmentData,
  }) : super(key: key);

  Color get _statusColor {
    switch (appointmentData?.status) {
      case 0:
        return ColorRes.havelockBlue;
      case 1:
        return ColorRes.mangoOrange;
      case 2:
        return ColorRes.mediumGreen;
      case 3:
        return ColorRes.charcoalGrey;
      default:
        return ColorRes.lightRed;
    }
  }

  String get _statusText {
    switch (appointmentData?.status) {
      case 0:
        return S.current.waitingForConfirmation;
      case 1:
        return S.current.accepted;
      case 2:
        return S.current.completed;
      case 3:
        return S.current.declined;
      default:
        return S.current.cancelled;
    }
  }

  @override
  Widget build(BuildContext context) {
    Doctor? doctor = appointmentData?.doctor;
    final bool showQr =
        appointmentData?.status == 0 || appointmentData?.status == 1;
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 6, 20, 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ColorRes.white,
        borderRadius: BorderRadius.circular(StyleRes.radiusL),
        border: Border.all(color: ColorRes.border),
        boxShadow: StyleRes.cardShadow,
      ),
      child: Column(
        children: [
          Row(
            children: [
              AppAvatar(
                  name: doctor?.name,
                  image: doctor?.image,
                  size: 56,
                  radius: 18),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doctor?.name ?? S.current.unKnown,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: MyTextStyle.montserratBold(
                          size: 15, color: ColorRes.textPrimary),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      doctor?.designation ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: MyTextStyle.montserratMedium(
                          size: 13, color: ColorRes.primary),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 9, vertical: 4),
                      decoration: BoxDecoration(
                        color: _statusColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            height: 6,
                            width: 6,
                            decoration: BoxDecoration(
                                color: _statusColor, shape: BoxShape.circle),
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              _statusText,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: MyTextStyle.montserratSemiBold(
                                  size: 11.5, color: _statusColor),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (showQr)
                AppCircleButton(
                  icon: Icons.qr_code_2_rounded,
                  size: 42,
                  iconSize: 22,
                  background: ColorRes.primarySoft,
                  iconColor: ColorRes.primary,
                  onTap: () {
                    Get.bottomSheet(
                        QrCodeSheet(appointmentId: appointmentData?.id),
                        isScrollControlled: true);
                  },
                ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: ColorRes.background,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.event_rounded,
                          size: 16, color: ColorRes.primary),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          '${(appointmentData?.date ?? createdDate).dateParse(eeeMmmDdYyyy)} : ${CustomUi.convert24HoursInto12Hours(appointmentData?.time)}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: MyTextStyle.montserratMedium(
                              size: 12, color: ColorRes.textSecondary),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
