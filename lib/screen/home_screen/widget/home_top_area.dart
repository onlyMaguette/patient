import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/brand.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/user/registration.dart';
import 'package:patient_flutter/screen/notification_screen/notification_screen.dart';
import 'package:patient_flutter/screen/search_screen/search_screen.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/font_res.dart';

/// En-tête immersif de l'accueil : fond de marque, salutation, recherche.
class HomeTopArea extends StatelessWidget {
  final RegistrationData? userData;

  const HomeTopArea({Key? key, this.userData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final String firstName =
        (userData?.fullname ?? S.current.unKnown).trim().split(' ').first;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.lightIcons,
      child: BrandBackdrop(
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(34)),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    AppAvatar(
                        name: userData?.fullname,
                        image: userData?.profileImage,
                        size: 46,
                        radius: 15),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppEyebrow(S.current.hello,
                              color: ColorRes.white.withValues(alpha: 0.65)),
                          const SizedBox(height: 3),
                          Text(
                            firstName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontFamily: FontRes.extraBold,
                                fontSize: 21,
                                color: ColorRes.white,
                                letterSpacing: -0.4),
                          ),
                        ],
                      ),
                    ),
                    _GlassIconButton(
                      icon: Icons.notifications_none_rounded,
                      tooltip: S.current.notifications,
                      onTap: () => Get.to(() => const NotificationScreen()),
                    ),
                  ],
                ),
                const SizedBox(height: 26),
                Text(
                  S.current.howAreYouEtc,
                  style: const TextStyle(
                      fontFamily: FontRes.extraBold,
                      fontSize: 25,
                      height: 1.2,
                      color: ColorRes.white,
                      letterSpacing: -0.6),
                ),
                const SizedBox(height: 18),
                _SearchField(onTap: () => Get.to(() => const SearchScreen())),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GlassIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final String? tooltip;

  const _GlassIconButton(
      {required this.icon, required this.onTap, this.tooltip});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip ?? '',
      child: Material(
        color: ColorRes.white.withValues(alpha: 0.12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: BorderSide(color: ColorRes.white.withValues(alpha: 0.16)),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: onTap,
          child: SizedBox(
              width: 46,
              height: 46,
              child: Icon(icon, color: ColorRes.white, size: 23)),
        ),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  final VoidCallback onTap;

  const _SearchField({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ColorRes.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: SizedBox(
          height: 56,
          child: Row(
            children: [
              const SizedBox(width: 16),
              const Icon(Icons.search_rounded,
                  color: ColorRes.textMuted, size: 23),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  S.current.searchForDoctorEtc,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontFamily: FontRes.medium,
                      fontSize: 14.5,
                      color: ColorRes.textMuted),
                ),
              ),
              Container(
                margin: const EdgeInsets.all(7),
                height: 42,
                width: 42,
                decoration: BoxDecoration(
                    color: ColorRes.midnight,
                    borderRadius: BorderRadius.circular(13)),
                child: const Icon(Icons.tune_rounded,
                    size: 19, color: ColorRes.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
