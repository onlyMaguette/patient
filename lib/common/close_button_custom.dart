import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/utils/color_res.dart';

/// Bouton de fermeture rond utilisé dans les feuilles modales et dialogues.
class CloseButtonCustom extends StatelessWidget {
  const CloseButtonCustom({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppCircleButton(
      icon: Icons.close_rounded,
      size: 38,
      iconSize: 18,
      background: ColorRes.whiteSmoke,
      iconColor: ColorRes.ink,
      tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
      onTap: () => Get.back(),
    );
  }
}
