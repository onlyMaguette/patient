import 'package:flutter/material.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/font_res.dart';

class PatientTextField extends StatelessWidget {
  final double textFieldHeight;
  final String title;
  final String exampleTitle;
  final String hintTitle;
  final bool isExpand;
  final TextInputType textInputType;
  final TextEditingController controller;
  final Color textFieldColor;
  final String textFieldFontFamily;
  final TextStyle titleTextStyle;
  final FocusNode? focusNode;
  final bool isValid;
  final Color errorColor;

  const PatientTextField(
      {Key? key,
      this.textFieldHeight = 50,
      required this.title,
      required this.exampleTitle,
      required this.hintTitle,
      this.isExpand = false,
      this.textInputType = TextInputType.text,
      required this.controller,
      this.textFieldColor = ColorRes.charcoalGrey,
      this.textFieldFontFamily = FontRes.semiBold,
      this.focusNode,
      required this.titleTextStyle,
      this.isValid = false,
      this.errorColor = ColorRes.whiteSmoke})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Erreur : soit [isValid] (bordure rouge), soit une couleur d'erreur différente du fond neutre.
    final bool hasError = isValid || errorColor != ColorRes.whiteSmoke;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 2, bottom: 8),
            child: Text(
              title,
              style: titleTextStyle.copyWith(
                fontFamily: FontRes.semiBold,
                fontSize: 14,
                color: hasError ? ColorRes.danger : ColorRes.textPrimary,
              ),
            ),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: textFieldHeight < 52 && !isExpand ? 52 : textFieldHeight,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: hasError
                  ? ColorRes.dangerSoft.withValues(alpha: 0.6)
                  : ColorRes.aquaHaze,
              border: Border.all(
                  color: hasError
                      ? ColorRes.danger.withValues(alpha: 0.6)
                      : Colors.transparent),
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              expands: isExpand,
              minLines: isExpand ? null : 1,
              maxLines: isExpand ? null : 1,
              textAlignVertical:
                  isExpand ? TextAlignVertical.top : TextAlignVertical.center,
              keyboardType: textInputType,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                isDense: true,
                filled: false,
                contentPadding: EdgeInsets.symmetric(
                    horizontal: 16, vertical: isExpand ? 14 : 0),
                counterText: "",
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                hintText: hintTitle,
                hintStyle: const TextStyle(
                  fontFamily: FontRes.regular,
                  fontSize: 14.5,
                  color: ColorRes.textMuted,
                ),
              ),
              style: TextStyle(
                  fontFamily: textFieldFontFamily,
                  color: textFieldColor == ColorRes.charcoalGrey
                      ? ColorRes.textPrimary
                      : textFieldColor,
                  height: isExpand ? 1.45 : null,
                  fontSize: 15),
              cursorColor: ColorRes.primary,
              textCapitalization: TextCapitalization.sentences,
            ),
          ),
        ],
      ),
    );
  }
}
