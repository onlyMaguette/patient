import 'package:flutter/material.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/doctor/fetch_doctor.dart';
import 'package:patient_flutter/screen/doctor_profile_screen/doctor_profile_screen_controller.dart';
import 'package:patient_flutter/screen/doctor_profile_screen/widget/languages.dart';
import 'package:patient_flutter/screen/doctor_profile_screen/widget/service_location.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/font_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class DetailPage extends StatelessWidget {
  final DoctorProfileScreenController controller;

  const DetailPage({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AboutDr(doctorData: controller.doctorData),
        Languages(doctorData: controller.doctorData),
        Expertise(
          title: S.current.services,
          showMore: controller.isServiceShowMore,
          onTap: controller.onServicesShowMoreTap,
          services: controller.doctorData?.services,
          noData: S.current.noServiceAvailable,
        ),
        Expertise(
          title: S.current.expertise,
          showMore: controller.isExpertiseShowMore,
          onTap: controller.onExpertiseShowMoreTap,
          services: controller.doctorData?.expertise,
          noData: S.current.noExpertiseAvailable,
        ),
        ServiceLocation(controller: controller),
      ],
    );
  }
}

class AboutDr extends StatelessWidget {
  final Doctor? doctorData;

  const AboutDr({Key? key, this.doctorData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: SectionStyle.decoration,
      margin: SectionStyle.margin,
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(S.current.aboutDr, style: SectionStyle.title),
          const SizedBox(height: 10),
          Text(
            doctorData?.aboutYouself ?? '',
            style: MyTextStyle.montserratRegular(
                    color: ColorRes.textSecondary, size: 14.5)
                .copyWith(height: 1.55),
          ),
        ],
      ),
    );
  }
}

class Expertise extends StatelessWidget {
  final String title;
  final bool showMore;
  final VoidCallback onTap;
  final List<Services>? services;
  final String noData;

  const Expertise({
    Key? key,
    required this.title,
    required this.showMore,
    required this.onTap,
    this.services,
    required this.noData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: SectionStyle.decoration,
      margin: SectionStyle.margin,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: SectionStyle.title),
          const SizedBox(height: 10),
          _textCard(noData),
          Visibility(
            visible: (services?.length ?? 0) > 4 ? true : false,
            child: TextButton(
              onPressed: onTap,
              style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 4)),
              child: Text(
                !showMore
                    ? S.current.less
                    : "+${(services?.length ?? 0) - 4} ${S.current.more}",
                style: const TextStyle(
                    fontFamily: FontRes.bold,
                    fontSize: 14,
                    color: ColorRes.primary),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _textCard(String noData) {
    return services == null || services!.isEmpty
        ? Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: CustomUi.noData(title: noData, size: 90))
        : ListView.builder(
            primary: false,
            shrinkWrap: true,
            physics: const ClampingScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount:
                showMore && (services?.length ?? 0) > 4 ? 4 : services?.length,
            itemBuilder: (context, index) {
              Services? service = services?[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 1),
                      child: Icon(Icons.check_circle_rounded,
                          size: 18, color: ColorRes.success),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        service?.title ?? '',
                        style: const TextStyle(
                            fontSize: 14,
                            height: 1.4,
                            color: ColorRes.textPrimary),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
  }
}
