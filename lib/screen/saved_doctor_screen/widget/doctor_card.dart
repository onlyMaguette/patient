import 'package:flutter/material.dart';
import 'package:patient_flutter/common/brand.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/doctor/fetch_doctor.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/extention.dart';
import 'package:patient_flutter/utils/font_res.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:patient_flutter/utils/update_res.dart';

class DoctorCard extends StatelessWidget {
  final int index;
  final bool isBookMarkVisible;
  final Color color;
  final VoidCallback onTap;
  final Doctor? doctors;
  final bool? isBookMark;
  final Function(int? doctorId) onBookMarkTap;

  const DoctorCard({
    Key? key,
    required this.index,
    this.isBookMarkVisible = true,
    this.color = ColorRes.whiteSmoke,
    required this.onTap,
    this.doctors,
    required this.onBookMarkTap,
    this.isBookMark = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      decoration: BoxDecoration(
        color: ColorRes.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: ColorRes.border),
        boxShadow: StyleRes.cardShadow,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                AppAvatar(
                    name: doctors?.name,
                    image: doctors?.image,
                    size: 64,
                    radius: 20),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              doctors?.name ?? S.current.unKnown,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontFamily: FontRes.extraBold,
                                  fontSize: 15.5,
                                  color: ColorRes.ink),
                            ),
                          ),
                          if (!(doctors?.rating == null ||
                              doctors?.rating == 0.0))
                            Container(
                              margin:
                                  const EdgeInsetsDirectional.only(start: 6),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  color: ColorRes.warningSoft),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.star_rounded,
                                      color: ColorRes.warning, size: 15),
                                  const SizedBox(width: 2),
                                  Text(
                                    doctors?.rating
                                            ?.toStringAsFixed(1)
                                            .toString()
                                            .replaceAll('0.0', '0') ??
                                        '0',
                                    style: const TextStyle(
                                        fontFamily: FontRes.bold,
                                        fontSize: 12,
                                        color: ColorRes.ink),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        doctors?.designation ?? '',
                        maxLines: 1,
                        style: const TextStyle(
                            fontFamily: FontRes.semiBold,
                            fontSize: 13,
                            color: ColorRes.primary),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: [
                                _chip(Icons.workspace_premium_rounded,
                                    '${S.current.expShort} ${doctors?.experienceYear ?? 0} ${S.current.years}'),
                                _chip(Icons.payments_outlined,
                                    '$dollar${(doctors?.consultationFee ?? 0).numFormat}'),
                              ],
                            ),
                          ),
                          Visibility(
                            visible: isBookMarkVisible,
                            child: IconButton(
                              onPressed: () => onBookMarkTap(doctors?.id),
                              visualDensity: VisualDensity.compact,
                              icon: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 250),
                                transitionBuilder: (Widget child,
                                    Animation<double> animation) {
                                  return ScaleTransition(
                                      scale: animation, child: child);
                                },
                                child: const Icon(Icons.bookmark_rounded,
                                    size: 22, color: ColorRes.primary),
                              ),
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _chip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
          color: ColorRes.aquaHaze, borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: ColorRes.textSecondary),
          const SizedBox(width: 4),
          Text(text,
              style: const TextStyle(
                  fontSize: 11.5,
                  fontFamily: FontRes.semiBold,
                  color: ColorRes.textSecondary)),
        ],
      ),
    );
  }
}
