import 'package:flutter/material.dart';
import 'package:patient_flutter/common/brand.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:patient_flutter/common/common_fun.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/doctor/doctor_review.dart';
import 'package:patient_flutter/screen/doctor_profile_screen/doctor_profile_screen_controller.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/update_res.dart';

class ReviewPage extends StatelessWidget {
  final DoctorProfileScreenController controller;

  const ReviewPage({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          margin: SectionStyle.margin,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: ColorRes.warningSoft,
          ),
          child: Column(
            children: [
              Text(
                '${controller.doctorData?.rating.toString().replaceAll('0.0', '0') ?? 0}',
                style: MyTextStyle.montserratExtraBold(
                    size: 34, color: ColorRes.ink),
              ),
              const SizedBox(
                height: 5,
              ),
              CustomUi.ratingIndicator(
                  rating: controller.doctorData?.rating ?? 0, ratingSize: 25),
              const SizedBox(
                height: 5,
              ),
              Text(
                '${controller.review?.length ?? 0} ${S.current.ratings}',
                style: MyTextStyle.montserratMedium(
                    size: 13.5, color: ColorRes.textSecondary),
              ),
            ],
          ),
        ),
        ListView.builder(
          primary: false,
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          itemCount: controller.review?.length ?? 0,
          itemBuilder: (context, index) {
            DoctorReviewData? review = controller.review?[index];
            return Container(
              margin: SectionStyle.margin,
              padding: const EdgeInsets.all(14),
              decoration: SectionStyle.decoration,
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppAvatar(
                          name: review?.user?.fullname,
                          image: review?.user?.profileImage,
                          size: 46,
                          radius: 15),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    review?.user?.fullname ?? S.current.unKnown,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: MyTextStyle.montserratBold(
                                      size: 14.5,
                                      color: ColorRes.ink,
                                    ),
                                  ),
                                ),
                                Text(
                                  CommonFun.timeAgo(DateTime.parse(
                                      review?.createdAt ?? createdDate)),
                                  style: MyTextStyle.montserratMedium(
                                      size: 12, color: ColorRes.textMuted),
                                )
                              ],
                            ),
                            const SizedBox(
                              height: 2,
                            ),
                            CustomUi.ratingIndicator(
                                rating: review?.rating?.toDouble() ?? 0,
                                ratingSize: 17),
                            const SizedBox(
                              height: 3,
                            ),
                            Text(
                              review?.comment ?? '',
                              style: MyTextStyle.montserratRegular(
                                      size: 13.5, color: ColorRes.textSecondary)
                                  .copyWith(height: 1.45),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ],
              ),
            );
          },
        )
      ],
    );
  }
}
