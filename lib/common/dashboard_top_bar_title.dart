import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/common/brand.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/font_res.dart';

/// En-tête des onglets principaux : grand titre, gère la zone de sécurité haute.
class DashboardTopBarTitle extends StatelessWidget {
  final String title;

  const DashboardTopBarTitle({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.lightIcons,
      child: BrandBackdrop(
        pulse: false,
        patternOpacity: 0.8,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
        child: SizedBox(
          width: double.infinity,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 22),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontFamily: FontRes.extraBold,
                          fontSize: 28,
                          color: ColorRes.white,
                          letterSpacing: -0.6),
                    ),
                  ),
                  const AppLogoMark(size: 36, onGradient: true),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
