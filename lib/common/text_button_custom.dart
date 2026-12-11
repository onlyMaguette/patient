import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/font_res.dart';
import 'package:patient_flutter/utils/style_res.dart';

/// Bouton principal de l'application.
/// Quand la couleur de fond est la couleur principale, le bouton reprend le
/// dégradé du logo. La zone de sécurité basse reste gérée par le paramètre
/// [bottomSafeArea] (comportement d'origine conservé).
class TextButtonCustom extends StatelessWidget {
  final VoidCallback onPressed;
  final String title;
  final Color titleColor;
  final Color backgroundColor;
  final double bottomMargin;
  final bool bottomSafeArea;
  final IconData? icon;

  const TextButtonCustom(
      {Key? key,
      required this.onPressed,
      required this.title,
      required this.titleColor,
      required this.backgroundColor,
      this.bottomMargin = 0,
      this.bottomSafeArea = true,
      this.icon})
      : super(key: key);

  bool get _isPrimary =>
      backgroundColor == ColorRes.darkSkyBlue ||
      backgroundColor == ColorRes.havelockBlue ||
      backgroundColor == ColorRes.tuftsBlue ||
      backgroundColor == ColorRes.crystalBlue;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(StyleRes.radiusM + 2);
    return SafeArea(
      top: false,
      bottom: bottomSafeArea,
      child: Padding(
        padding: EdgeInsets.only(bottom: bottomMargin),
        child: LayoutBuilder(builder: (context, constraints) {
          // Largeur d'origine : écran moins 20 px de chaque côté, bornée par la place disponible.
          final double width = math.min(
              constraints.maxWidth, MediaQuery.sizeOf(context).width - 40);
          return Center(
            child: Container(
              height: 56,
              width: width,
              decoration: BoxDecoration(
                color: _isPrimary ? null : backgroundColor,
                gradient: _isPrimary ? StyleRes.linearGradient : null,
                borderRadius: radius,
                boxShadow: _isPrimary ? StyleRes.primaryShadow : null,
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: radius,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    onPressed();
                  },
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (icon != null) ...[
                            Icon(icon, size: 20, color: titleColor),
                            const SizedBox(width: 8)
                          ],
                          Flexible(
                            child: Text(
                              title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  color: titleColor,
                                  fontFamily: FontRes.semiBold,
                                  fontSize: 16,
                                  letterSpacing: 0.2),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
