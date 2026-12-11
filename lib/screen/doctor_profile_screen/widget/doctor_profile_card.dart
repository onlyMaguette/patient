import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/doctor/fetch_doctor.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/font_res.dart';

/// Bandeau de chiffres clés + diplômes et adresse du cabinet.
class DoctorProfileCard extends StatelessWidget {
  final Doctor? data;

  const DoctorProfileCard({Key? key, this.data}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool hasRating = !(data?.rating == null || data?.rating == 0.0);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: ColorRes.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: ColorRes.border),
            ),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  _stat(Icons.workspace_premium_rounded, ColorRes.primary,
                      '${data?.experienceYear ?? 0}', S.current.experience),
                  const VerticalDivider(
                      width: 1,
                      color: ColorRes.border,
                      indent: 4,
                      endIndent: 4),
                  _stat(
                      Icons.favorite_rounded,
                      ColorRes.danger,
                      NumberFormat.compactCurrency(decimalDigits: 0, name: '')
                          .format(data?.totalPatientsCured ?? 0),
                      S.current.patients),
                  if (hasRating) ...[
                    const VerticalDivider(
                        width: 1,
                        color: ColorRes.border,
                        indent: 4,
                        endIndent: 4),
                    _stat(
                        Icons.star_rounded,
                        ColorRes.warning,
                        data?.rating?.toStringAsFixed(1) ?? '',
                        S.current.rating),
                  ],
                ],
              ),
            ),
          ),
          if ((data?.degrees ?? '').isNotEmpty ||
              (data?.clinicAddress ?? '').isNotEmpty) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: ColorRes.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: ColorRes.border),
              ),
              child: Column(
                children: [
                  if ((data?.degrees ?? '').isNotEmpty)
                    _line(Icons.school_rounded, ColorRes.violet,
                        data?.degrees ?? ''),
                  if ((data?.degrees ?? '').isNotEmpty &&
                      (data?.clinicAddress ?? '').isNotEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: Divider(height: 1, color: ColorRes.border),
                    ),
                  if ((data?.clinicAddress ?? '').isNotEmpty)
                    _line(Icons.place_rounded, ColorRes.mint,
                        data?.clinicAddress ?? ''),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _stat(IconData icon, Color color, String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(height: 6),
          Text(value,
              style: const TextStyle(
                  fontFamily: FontRes.extraBold,
                  fontSize: 18,
                  color: ColorRes.ink,
                  letterSpacing: -0.3)),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
                fontFamily: FontRes.medium,
                fontSize: 11.5,
                color: ColorRes.textMuted),
          ),
        ],
      ),
    );
  }

  Widget _line(IconData icon, Color color, String text) {
    return Row(
      children: [
        Container(
          height: 34,
          width: 34,
          decoration: BoxDecoration(
              color: color.withValues(alpha: 0.11),
              borderRadius: BorderRadius.circular(11)),
          child: Icon(icon, size: 18, color: color),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
                fontFamily: FontRes.medium,
                fontSize: 13.5,
                height: 1.35,
                color: ColorRes.textPrimary),
          ),
        ),
      ],
    );
  }
}
