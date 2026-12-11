import 'package:flutter/material.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class DropDownMenu extends StatelessWidget {
  final List<String> items;
  final String initialValue;
  final double radius;
  final Color iconColor;
  final Color textColor;
  final Function(String? onChange) onChange;

  const DropDownMenu(
      {Key? key,
      required this.items,
      required this.initialValue,
      required this.onChange,
      this.radius = 10,
      this.iconColor = ColorRes.charcoalGrey,
      this.textColor = ColorRes.charcoalGrey})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 52,
      padding: const EdgeInsetsDirectional.only(start: 16, end: 10),
      decoration: BoxDecoration(
          color: ColorRes.aquaHaze,
          borderRadius: BorderRadius.circular(radius < 14 ? 14 : radius)),
      child: DropdownButton<String>(
        value: initialValue,
        isExpanded: true,
        alignment: AlignmentDirectional.centerStart,
        borderRadius: BorderRadius.circular(16),
        dropdownColor: ColorRes.white,
        onChanged: onChange,
        icon: Icon(Icons.keyboard_arrow_down_rounded,
            color: iconColor == ColorRes.charcoalGrey
                ? ColorRes.textMuted
                : iconColor,
            size: 26),
        items: items
            .map<DropdownMenuItem<String>>(
                (String value) => DropdownMenuItem<String>(
                      value: value,
                      child: Text(
                        value,
                        style: MyTextStyle.montserratSemiBold(
                            size: 14.5, color: textColor),
                      ),
                    ))
            .toList(),
        underline: const SizedBox(),
      ),
    );
  }
}
