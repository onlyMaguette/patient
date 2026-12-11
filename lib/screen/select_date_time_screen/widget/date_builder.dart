import 'package:flutter/material.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:intl/intl.dart';
import 'package:patient_flutter/screen/select_date_time_screen/select_date_time_screen_controller.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/font_res.dart';
import 'package:patient_flutter/utils/update_res.dart';

class DateBuilder extends StatelessWidget {
  final SelectDateTimeScreenController controller;
  final DateTime day;
  final Color containerColor;
  final VoidCallback onTap;
  final double elevation;

  const DateBuilder(
      {Key? key,
      required this.controller,
      required this.day,
      this.containerColor = ColorRes.softPeach,
      this.elevation = 0,
      required this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool selected = containerColor == ColorRes.havelockBlue;
    final bool disabled = containerColor == ColorRes.whiteSmoke;
    final Color fg = disabled
        ? ColorRes.textMuted
        : (selected ? ColorRes.white : ColorRes.ink);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 4),
        decoration: BoxDecoration(
          gradient: selected ? StyleRes.linearGradient : null,
          color:
              selected ? null : (disabled ? ColorRes.aquaHaze : ColorRes.white),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
              color:
                  selected || disabled ? Colors.transparent : ColorRes.border),
          boxShadow: selected && elevation > 0 ? StyleRes.primaryShadow : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Row(),
            Text(
              DateFormat(ee, 'en').format(day).toUpperCase(),
              style: TextStyle(
                fontSize: 10,
                letterSpacing: 0.5,
                fontFamily: FontRes.semiBold,
                color: selected
                    ? ColorRes.white.withValues(alpha: 0.85)
                    : (disabled ? ColorRes.textMuted : ColorRes.textSecondary),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              day.day.toString(),
              style:
                  TextStyle(fontSize: 19, fontFamily: FontRes.bold, color: fg),
            ),
          ],
        ),
      ),
    );
  }
}
