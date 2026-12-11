import 'package:flutter/material.dart';
import 'package:patient_flutter/generated/l10n.dart';

import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class PopUpMenuCustom extends StatelessWidget {
  final Function(int value) onSelectedChange;

  const PopUpMenuCustom({Key? key, required this.onSelectedChange})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      color: ColorRes.white,
      elevation: 6,
      shadowColor: ColorRes.ink.withValues(alpha: 0.2),
      icon: const Icon(Icons.more_vert_rounded, color: ColorRes.textMuted),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      onSelected: onSelectedChange,
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 0,
          child: Row(
            children: [
              const Icon(Icons.edit_rounded, size: 18, color: ColorRes.primary),
              const SizedBox(width: 10),
              Text(S.current.edit,
                  style: MyTextStyle.montserratSemiBold(
                      size: 14, color: ColorRes.textPrimary)),
            ],
          ),
        ),
        PopupMenuItem(
          value: 1,
          child: Row(
            children: [
              const Icon(Icons.delete_outline_rounded,
                  size: 18, color: ColorRes.danger),
              const SizedBox(width: 10),
              Text(S.current.delete,
                  style: MyTextStyle.montserratSemiBold(
                      size: 14, color: ColorRes.danger)),
            ],
          ),
        ),
      ],
    );
  }
}
