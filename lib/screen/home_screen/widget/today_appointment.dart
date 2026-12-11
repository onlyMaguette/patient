import 'package:patient_flutter/common/ink_surface.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:patient_flutter/common/brand.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/appointment/fetch_appointment.dart';
import 'package:patient_flutter/screen/appointment_detail_screen/appointment_detail_screen.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/font_res.dart';

/// Rendez-vous du jour, présentés comme des « billets » de consultation.
class TodayAppointment extends StatelessWidget {
  final List<AppointmentData>? appointments;

  const TodayAppointment({
    Key? key,
    this.appointments,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: (appointments?.length ?? 0) > 0 ? true : false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 2),
            child: Text(
              S.current.appointmentsForToday,
              style: const TextStyle(
                  fontFamily: FontRes.bold,
                  fontSize: 17,
                  color: ColorRes.ink,
                  letterSpacing: -0.2),
            ),
          ),
          ListView.builder(
            primary: false,
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            itemCount: appointments?.length,
            itemBuilder: (context, index) {
              final AppointmentData? appointment = appointments?[index];
              return Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: _AppointmentTicket(
                  appointment: appointment,
                  onTap: () => Get.to(() => const AppointmentDetailScreen(),
                      arguments: appointment?.id),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _AppointmentTicket extends StatelessWidget {
  final AppointmentData? appointment;
  final VoidCallback onTap;

  const _AppointmentTicket({required this.appointment, required this.onTap});

  @override
  Widget build(BuildContext context) {
    DateTime? date;
    try {
      date = DateFormat('yyyy-MM-dd', 'en').parse(appointment?.date ?? '');
    } catch (_) {}
    final bool online = appointment?.type == 0;
    return Material(
      color: ColorRes.white,
      borderRadius: BorderRadius.circular(24),
      child: InkSurface(
        onTap: onTap,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: ColorRes.border),
        ),
        child: Row(
          children: [
            BrandBackdrop(
              pulse: false,
              patternOpacity: 0.7,
              borderRadius: BorderRadius.circular(18),
              child: SizedBox(
                width: 74,
                height: 86,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      date == null ? '--' : DateFormat('dd').format(date),
                      style: const TextStyle(
                          fontFamily: FontRes.extraBold,
                          fontSize: 28,
                          color: ColorRes.white,
                          height: 1,
                          letterSpacing: -1),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      date == null
                          ? ''
                          : DateFormat('MMM', 'en').format(date).toUpperCase(),
                      style: TextStyle(
                          fontFamily: FontRes.bold,
                          fontSize: 11,
                          letterSpacing: 1.4,
                          color: ColorRes.white.withValues(alpha: 0.75)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      AppAvatar(
                          name: appointment?.doctor?.name,
                          image: appointment?.doctor?.image,
                          size: 26,
                          radius: 9),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          appointment?.doctor?.name ?? S.current.unKnown,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontFamily: FontRes.bold,
                              fontSize: 15,
                              color: ColorRes.ink),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    appointment?.doctor?.designation ??
                        appointment?.doctor?.degrees ??
                        '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontFamily: FontRes.medium,
                        fontSize: 12.5,
                        color: ColorRes.textSecondary),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      _Chip(
                        icon: Icons.schedule_rounded,
                        text: CustomUi.convert24HoursInto12Hours(
                                appointment?.time)
                            .toUpperCase(),
                        color: ColorRes.primary,
                      ),
                      _Chip(
                        icon: online
                            ? Icons.videocam_rounded
                            : Icons.local_hospital_rounded,
                        text: online ? S.current.online : S.current.clinic,
                        color: online ? ColorRes.violet : ColorRes.mint,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: ColorRes.textMuted),
          ],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;

  const _Chip({required this.icon, required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
          color: color.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(30)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 5),
          Text(text,
              style: TextStyle(
                  fontFamily: FontRes.bold, fontSize: 11.5, color: color)),
        ],
      ),
    );
  }
}
