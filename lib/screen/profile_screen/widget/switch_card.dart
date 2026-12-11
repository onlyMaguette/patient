import 'package:flutter/material.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/font_res.dart';
import 'package:patient_flutter/utils/style_res.dart';

class SwitchCard extends StatelessWidget {
  final String title;
  final String title2;
  final AlignmentGeometry alignment;
  final bool enable;
  final VoidCallback onTap;
  final VoidCallback onNotificationTap;

  const SwitchCard(
      {Key? key,
      required this.title,
      required this.title2,
      required this.alignment,
      required this.enable,
      required this.onTap,
      required this.onNotificationTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: ColorRes.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: ColorRes.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onNotificationTap,
              child: Row(
                children: [
                  Container(
                    height: 36,
                    width: 36,
                    decoration: BoxDecoration(
                        color: ColorRes.primarySoft,
                        borderRadius: BorderRadius.circular(11)),
                    child: const Icon(Icons.notifications_rounded,
                        size: 19, color: ColorRes.primary),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                              fontFamily: FontRes.bold,
                              fontSize: 14.5,
                              color: ColorRes.ink),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          title2,
                          style: const TextStyle(
                              fontSize: 12.5,
                              height: 1.4,
                              color: ColorRes.textSecondary),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          InkWell(
            borderRadius: BorderRadius.circular(30),
            onTap: onTap,
            child: AnimatedContainer(
              height: 30,
              width: 52,
              padding: const EdgeInsets.symmetric(horizontal: 3),
              alignment: alignment,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: enable
                    ? StyleRes.linearGradient
                    : const LinearGradient(
                        colors: [ColorRes.border, ColorRes.border]),
              ),
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutCubic,
              child: Container(
                height: 24,
                width: 24,
                decoration: BoxDecoration(
                  color: ColorRes.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                        color: ColorRes.ink.withValues(alpha: 0.15),
                        blurRadius: 4,
                        offset: const Offset(0, 1))
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
