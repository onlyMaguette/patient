import 'package:patient_flutter/utils/const_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/brand.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/utils/font_res.dart';

/// En-tête illustré des écrans d'accueil (authentification, connexion).
/// Le dégradé passe sous la barre d'état ; le logo et le bouton retour sont
/// décalés de la zone de sécurité haute (encoche, caméra).
class SplashTopBar extends StatelessWidget {
  final bool isBackArrowVisible;
  final double heightFactor;

  const SplashTopBar(
      {Key? key, this.isBackArrowVisible = false, this.heightFactor = 0.54})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final top = MediaQuery.paddingOf(context).top;
    final height = size.height * heightFactor;
    final double artHeight = (height - top - 88).clamp(120.0, 300.0);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.lightIcons,
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: BrandBackdrop(
          borderRadius:
              const BorderRadius.vertical(bottom: Radius.circular(36)),
          child: Stack(
            children: [
              Positioned(
                top: top + 14,
                left: 20,
                right: 20,
                child: Row(
                  children: [
                    if (isBackArrowVisible) ...[
                      AppCircleButton(
                        icon: Icons.arrow_back_rounded,
                        background: Colors.white.withValues(alpha: 0.14),
                        iconColor: Colors.white,
                        tooltip:
                            MaterialLocalizations.of(context).backButtonTooltip,
                        onTap: () => Get.back(),
                      ),
                      const SizedBox(width: 12),
                    ],
                    const AppLogoMark(size: 38, onGradient: true),
                    const SizedBox(width: 10),
                    Text(
                      ConstRes.appName.toUpperCase(),
                      style: const TextStyle(
                          fontFamily: FontRes.extraBold,
                          fontSize: 17,
                          color: Colors.white,
                          letterSpacing: 1.2),
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 18,
                child: Center(
                    child: FadeSlideIn(child: BrandHeroArt(size: artHeight))),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
