import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:patient_flutter/common/brand.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/home/home.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/const_res.dart';
import 'package:patient_flutter/utils/font_res.dart';

/// Tuile de spécialité : pictogramme teinté, libellé et flèche.
class CategoryCard extends StatelessWidget {
  final Categories? categories;
  final VoidCallback onTap;

  const CategoryCard({
    Key? key,
    this.categories,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Color accent = Brand.accentFor(categories?.title);
    final Widget fallback = Icon(specialityIcon(categories?.title),
        size: 22, color: ColorRes.white);
    final String image = (categories?.image ?? '').trim();
    return Material(
      color: ColorRes.white,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Ink(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: ColorRes.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 44,
                    width: 44,
                    padding: const EdgeInsets.all(11),
                    decoration: BoxDecoration(
                      gradient: Brand.tint(accent),
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                            color: accent.withValues(alpha: 0.28),
                            blurRadius: 12,
                            spreadRadius: -4,
                            offset: const Offset(0, 6)),
                      ],
                    ),
                    child: image.isEmpty
                        ? fallback
                        : CachedNetworkImage(
                            imageUrl: '${ConstRes.itemBaseURL}$image',
                            color: ColorRes.white,
                            placeholder: (_, __) => fallback,
                            errorWidget: (_, __, ___) => fallback,
                          ),
                  ),
                  const Spacer(),
                  Icon(Icons.arrow_outward_rounded,
                      size: 18,
                      color: ColorRes.textMuted.withValues(alpha: 0.8)),
                ],
              ),
              const Spacer(),
              Text(
                categories?.title ?? S.current.unKnown,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    fontFamily: FontRes.bold,
                    fontSize: 14,
                    color: ColorRes.ink),
              ),
              if ((categories?.doctors?.length ?? 0) > 0) ...[
                const SizedBox(height: 2),
                Text(
                  '${categories?.doctors?.length} ${S.current.specialists.toLowerCase()}',
                  style: const TextStyle(
                      fontFamily: FontRes.medium,
                      fontSize: 12,
                      color: ColorRes.textMuted),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
