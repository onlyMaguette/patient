import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/font_res.dart';
import 'package:patient_flutter/utils/style_res.dart';

class SpecialistsTopBar extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final VoidCallback onCloseBtnTap;

  const SpecialistsTopBar({
    Key? key,
    required this.title,
    required this.onTap,
    required this.onCloseBtnTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.lightIcons,
      child: Container(
        decoration: const BoxDecoration(
          gradient: StyleRes.headerGradient,
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(26)),
        ),
        child: SafeArea(
          bottom: false,
          child: SizedBox(
            height: 64,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Row(
                children: [
                  AppCircleButton(
                    icon: Icons.arrow_back_rounded,
                    background: ColorRes.white.withValues(alpha: 0.18),
                    iconColor: ColorRes.white,
                    tooltip:
                        MaterialLocalizations.of(context).backButtonTooltip,
                    onTap: onCloseBtnTap,
                  ),
                  Expanded(
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontFamily: FontRes.bold,
                          fontSize: 17.5,
                          color: ColorRes.white),
                    ),
                  ),
                  AppCircleButton(
                    icon: Icons.tune_rounded,
                    background: ColorRes.white.withValues(alpha: 0.18),
                    iconColor: ColorRes.white,
                    onTap: onTap,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
