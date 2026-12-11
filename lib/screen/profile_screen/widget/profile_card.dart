import 'package:flutter/material.dart';
import 'package:patient_flutter/common/list_tiles.dart';
import 'package:patient_flutter/utils/color_res.dart';

/// Ligne du menu profil (icône + libellé + chevron), à placer dans un [ListTilesGroup].
class ProfileCard extends StatelessWidget {
  final String title;
  final IconData? icon;
  final Color textColor;
  final VoidCallback onTap;

  const ProfileCard(
      {Key? key,
      required this.title,
      this.icon,
      this.textColor = ColorRes.charcoalGrey,
      required this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTiles(
      onTap: onTap,
      title: title,
      leading: icon,
      textColor: textColor,
      iconColor:
          textColor == ColorRes.charcoalGrey ? ColorRes.tuftsBlue : textColor,
    );
  }
}
