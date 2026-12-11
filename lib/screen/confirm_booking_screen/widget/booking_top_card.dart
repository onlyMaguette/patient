import 'package:flutter/material.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/font_res.dart';

class BookingTopCard extends StatelessWidget {
  const BookingTopCard({
    super.key,
    required this.title,
    required this.value,
  });

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
              fontSize: 12.5,
              fontFamily: FontRes.medium,
              color: ColorRes.textMuted),
        ),
        const SizedBox(
          height: 4,
        ),
        Text(
          value,
          style: const TextStyle(
              fontSize: 14.5, color: ColorRes.ink, fontFamily: FontRes.bold),
        ),
      ],
    );
  }
}
