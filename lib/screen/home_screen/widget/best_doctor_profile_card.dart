import 'package:patient_flutter/common/ink_surface.dart';
import 'package:flutter/material.dart';
import 'package:patient_flutter/common/brand.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/doctor/fetch_doctor.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/font_res.dart';
import 'package:patient_flutter/utils/update_res.dart';

/// Carte médecin compacte (carrousel de l'accueil).
class BestDoctorProfileCard extends StatelessWidget {
  final Doctor? doctor;
  final Function(Doctor? doctor) onDoctorCardTap;

  const BestDoctorProfileCard(
      {Key? key, this.doctor, required this.onDoctorCardTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool hasRating = !(doctor?.rating == null || doctor?.rating == 0.0);
    final Color accent = Brand.accentFor(doctor?.designation ?? doctor?.name);
    return Container(
      width: 258,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      child: Material(
        color: ColorRes.white,
        borderRadius: BorderRadius.circular(24),
        child: InkSurface(
          onTap: () => onDoctorCardTap(doctor),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: ColorRes.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  AppAvatar(
                      name: doctor?.name,
                      image: doctor?.image,
                      size: 50,
                      radius: 16),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          doctor?.name ?? S.current.unKnown,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontFamily: FontRes.bold,
                              fontSize: 15,
                              color: ColorRes.ink),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          doctor?.designation ?? doctor?.degrees ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontFamily: FontRes.semiBold,
                              fontSize: 12.5,
                              color: accent),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Row(
                children: [
                  _Stat(
                      icon: Icons.workspace_premium_rounded,
                      value: '${doctor?.experienceYear ?? 0}',
                      label: S.current.years),
                  const SizedBox(width: 8),
                  if (hasRating)
                    _Stat(
                      icon: Icons.star_rounded,
                      value: doctor?.rating?.toStringAsFixed(1) ?? '',
                      label: '',
                      color: ColorRes.warning,
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        text: '$dollar${doctor?.consultationFee ?? 0}',
                        style: const TextStyle(
                            fontFamily: FontRes.extraBold,
                            fontSize: 18,
                            color: ColorRes.ink),
                        children: [
                          TextSpan(
                            text: '  ${S.current.fees.toLowerCase()}',
                            style: const TextStyle(
                                fontFamily: FontRes.medium,
                                fontSize: 12,
                                color: ColorRes.textMuted),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    height: 38,
                    width: 38,
                    decoration: BoxDecoration(
                        color: ColorRes.midnight,
                        borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.arrow_forward_rounded,
                        color: ColorRes.white, size: 19),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _Stat(
      {required this.icon,
      required this.value,
      required this.label,
      this.color = ColorRes.primary});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
          color: ColorRes.background, borderRadius: BorderRadius.circular(10)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 5),
          Text(value,
              style: const TextStyle(
                  fontFamily: FontRes.bold,
                  fontSize: 12.5,
                  color: ColorRes.ink)),
          if (label.isNotEmpty) ...[
            const SizedBox(width: 3),
            Text(label,
                style: const TextStyle(
                    fontFamily: FontRes.medium,
                    fontSize: 11.5,
                    color: ColorRes.textMuted)),
          ],
        ],
      ),
    );
  }
}
