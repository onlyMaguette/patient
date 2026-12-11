import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/common/safe_area_res.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/appointment_detail_screen/appointment_detail_screen_controller.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/update_res.dart';

class RatingSheet extends StatelessWidget {
  final AppointmentDetailScreenController controller;
  final VoidCallback onRatingSubmit;
  final Function(double rating) onRatingTap;

  const RatingSheet({
    Key? key,
    required this.controller,
    required this.onRatingSubmit,
    required this.onRatingTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SheetSafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            AppSheetHeader(
              title: S.current.addRatings,
              subtitle: S.current.shareYourExperienceEtc,
            ),
            Center(
              child: RatingBar.builder(
                initialRating: 0,
                minRating: 1,
                direction: Axis.horizontal,
                itemCount: 5,
                itemSize: 40,
                unratedColor: ColorRes.border,
                glowColor: Colors.transparent,
                itemPadding: const EdgeInsets.symmetric(horizontal: 4),
                itemBuilder: (context, _) => const Icon(
                  Icons.star_rounded,
                  color: ColorRes.mangoOrange,
                ),
                onRatingUpdate: onRatingTap,
              ),
            ),
            const SizedBox(height: 22),
            Container(
              height: 130,
              decoration: BoxDecoration(
                  color: ColorRes.background,
                  border: Border.all(color: ColorRes.border),
                  borderRadius: BorderRadius.circular(16)),
              child: TextField(
                controller: controller.ratingController,
                expands: true,
                minLines: null,
                maxLines: null,
                maxLength: 200,
                onChanged: controller.onRatingChange,
                textAlignVertical: TextAlignVertical.top,
                decoration: const InputDecoration(
                    filled: false,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: EdgeInsets.all(15),
                    isDense: true,
                    counterText: ''),
                style: MyTextStyle.montserratMedium(
                    size: 14.5, color: ColorRes.textPrimary),
                cursorColor: ColorRes.primary,
              ),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: GetBuilder(
                init: controller,
                builder: (_) {
                  return Text(
                    '${controller.ratingController.text.length}/$ratingLength',
                    style: MyTextStyle.montserratMedium(
                        size: 12.5, color: ColorRes.textMuted),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            AppPrimaryButton(
              title: S.current.submit,
              onTap: onRatingSubmit,
            ),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }
}
