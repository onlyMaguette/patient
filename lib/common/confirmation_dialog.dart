import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/font_res.dart';

/// Dialogue de confirmation : icône, titre de marque, message, deux actions.
/// Une couleur positive rouge rend l'action principale « destructive ».
class ConfirmationDialog extends StatelessWidget {
  final VoidCallback onPositiveBtn;
  final String title;
  final String? title2;
  final String positiveText;
  final double aspectRatio;
  final Color positiveTextColor;
  final String? negativeText;

  const ConfirmationDialog({
    Key? key,
    required this.onPositiveBtn,
    required this.title,
    required this.positiveText,
    this.aspectRatio = 1 / 0.5,
    this.positiveTextColor = ColorRes.havelockBlue,
    this.negativeText,
    this.title2,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool destructive = positiveTextColor == ColorRes.danger ||
        positiveTextColor == ColorRes.lightRed ||
        positiveTextColor == ColorRes.bittersweet ||
        positiveTextColor == ColorRes.ferrariRed;
    final Color accent = destructive ? ColorRes.danger : ColorRes.primary;
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 26, 24, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.1), shape: BoxShape.circle),
              child: Icon(
                destructive
                    ? Icons.warning_amber_rounded
                    : Icons.help_outline_rounded,
                color: accent,
                size: 28,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              S.current.doctorIo,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: ColorRes.ink,
                  fontSize: 19,
                  fontFamily: FontRes.extraBold),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: ColorRes.textPrimary,
                  fontSize: 15,
                  height: 1.4,
                  fontFamily: FontRes.medium),
            ),
            if ((title2 ?? '').isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                title2!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: ColorRes.textSecondary,
                    fontSize: 13.5,
                    height: 1.45),
              ),
            ],
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Get.back();
                    },
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 50),
                      foregroundColor: ColorRes.textSecondary,
                    ),
                    child: Text(
                      negativeText ?? S.current.cancel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 14.5, fontFamily: FontRes.semiBold),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: onPositiveBtn,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(0, 50),
                      backgroundColor:
                          destructive ? ColorRes.danger : ColorRes.primary,
                    ),
                    child: Text(
                      positiveText,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 14.5, fontFamily: FontRes.semiBold),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
