import 'package:flutter/material.dart';
import 'package:patient_flutter/common/brand.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/utils/font_res.dart';
import 'package:patient_flutter/utils/update_res.dart';

class CustomUi {
  static void snackBar({
    String? message,
    bool positive = false,
    required IconData iconData,
  }) {
    if (!Get.isSnackbarOpen) {
      final Color accent =
          positive ? ColorRes.mediumGreen : ColorRes.bittersweet;
      Get.rawSnackbar(
        icon: Container(
          margin: const EdgeInsets.only(left: 6),
          height: 32,
          width: 32,
          decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.22), shape: BoxShape.circle),
          child: Icon(iconData, color: accent, size: 18),
        ),
        shouldIconPulse: false,
        messageText: Text(
          message ?? '',
          style: const TextStyle(
              color: ColorRes.white,
              fontFamily: FontRes.medium,
              fontSize: 14,
              height: 1.35),
        ),
        snackPosition: SnackPosition.BOTTOM,
        borderRadius: 16,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        backgroundColor: ColorRes.ink,
        boxShadows: [
          BoxShadow(
              color: ColorRes.ink.withValues(alpha: 0.25),
              blurRadius: 20,
              offset: const Offset(0, 8))
        ],
        forwardAnimationCurve: Curves.easeOutCubic,
        reverseAnimationCurve: Curves.easeInCubic,
        animationDuration: const Duration(milliseconds: 350),
      );
    }
  }

  static void infoSnackBar(
    String msg,
  ) {
    snackBar(message: msg, iconData: Icons.info_rounded, positive: false);
  }

  static Future<void> loader() {
    return showDialog(
      context: Get.context!,
      // barrierDismissible: false,
      builder: (context) {
        return const _LoaderCard();
      },
    );
  }

  static Widget loaderWidget() {
    return const Center(
      child: SizedBox(
        height: 34,
        width: 34,
        child: CircularProgressIndicator(
            color: ColorRes.primary,
            strokeWidth: 3,
            strokeCap: StrokeCap.round),
      ),
    );
  }

  /// Avatar neutre (sans photo générique) : monogramme si un nom est connu,
  /// sinon pictogramme sur fond teinté.
  static Widget userPlaceHolder(
      {int gender = 0, double height = 100, String? name}) {
    if (name != null && name.trim().isNotEmpty) {
      return AppAvatar(name: name, size: height, radius: height * 0.3);
    }
    return Container(
      height: height,
      width: height,
      decoration: BoxDecoration(
        gradient: Brand.tint(ColorRes.primary),
        borderRadius: BorderRadius.circular(height * 0.3),
      ),
      child: Icon(Icons.person_rounded,
          size: height * 0.5, color: ColorRes.white.withValues(alpha: 0.9)),
    );
  }

  static Widget ratingIndicator(
      {required double rating, required double ratingSize}) {
    return RatingBarIndicator(
      itemCount: 5,
      itemSize: ratingSize,
      rating: rating,
      itemBuilder: (context, index) {
        return Icon(
          Icons.star_rate_rounded,
          color: ColorRes.warning,
          size: ratingSize,
        );
      },
    );
  }

  static Widget doctorPlaceHolder(
      {int? gender = 0,
      double height = 100,
      double radius = 10,
      String? name}) {
    if (name != null && name.trim().isNotEmpty) {
      return AppAvatar(name: name, size: height, radius: radius);
    }
    return Container(
      height: height,
      width: height,
      decoration: BoxDecoration(
        gradient: Brand.tint(ColorRes.primary),
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Icon(Icons.medical_services_rounded,
          size: height * 0.42, color: ColorRes.white.withValues(alpha: 0.9)),
    );
  }

  static String convert24HoursInto12Hours(String? value) {
    DateTime dateTime = DateTime(
      DateTime.now().year,
      1,
      1,
      int.parse(value?.substring(0, 2) ?? '0'),
      int.parse(value?.substring(2, 4) ?? '0'),
    );
    return DateFormat(hhMmA, 'en').format(dateTime);
  }

  static String dateFormat(String? date) {
    DateTime parseDate = DateFormat(yyyyMMDd, 'en').parse(date ?? '');
    var inputDate = DateTime.parse(parseDate.toString());
    var outputFormat = DateFormat(ddMMMYyyy, 'en');
    String outputDate = outputFormat.format(inputDate);
    return outputDate;
  }

  static Widget noData(
      {String? title, IconData icon = Icons.inbox_rounded, double size = 150}) {
    return AppEmptyState(
        message: title ?? S.current.noData, icon: icon, illustrationSize: size);
  }
}

class _LoaderCard extends StatelessWidget {
  const _LoaderCard();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 84,
        width: 84,
        decoration: BoxDecoration(
          color: ColorRes.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
                color: ColorRes.ink.withValues(alpha: 0.12),
                blurRadius: 30,
                offset: const Offset(0, 10))
          ],
        ),
        padding: const EdgeInsets.all(26),
        child: const CircularProgressIndicator(
            color: ColorRes.primary,
            strokeWidth: 3,
            strokeCap: StrokeCap.round),
      ),
    );
  }
}
