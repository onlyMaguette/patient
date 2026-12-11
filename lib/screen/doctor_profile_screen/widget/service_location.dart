import 'package:flutter/material.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/doctor_profile_screen/doctor_profile_screen_controller.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/font_res.dart';

class ServiceLocation extends StatelessWidget {
  final DoctorProfileScreenController controller;

  const ServiceLocation({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: SectionStyle.decoration,
      margin: SectionStyle.margin,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(S.current.servicesLocation, style: SectionStyle.title),
          const SizedBox(height: 12),
          _serviceLocationCard(),
        ],
      ),
    );
  }

  Widget _serviceLocationCard() {
    if (controller.doctorData?.serviceLocations == null ||
        controller.doctorData!.serviceLocations!.isEmpty) {
      return CustomUi.noData(
          title: S.current.noServiceLocation,
          icon: Icons.location_on_rounded,
          size: 100);
    } else {
      return ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: controller.doctorData?.serviceLocations?.length ?? 0,
        shrinkWrap: true,
        primary: false,
        itemBuilder: (context, index) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 38,
                width: 38,
                decoration: BoxDecoration(
                    color: ColorRes.primarySoft,
                    borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.local_hospital_rounded,
                    size: 20, color: ColorRes.primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      controller.doctorData?.serviceLocations?[index]
                              .hospitalTitle ??
                          '',
                      style: const TextStyle(
                          fontSize: 14.5,
                          fontFamily: FontRes.bold,
                          color: ColorRes.ink,
                          overflow: TextOverflow.ellipsis),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      controller.doctorData?.serviceLocations?[index]
                              .hospitalAddress ??
                          '',
                      style: const TextStyle(
                          fontSize: 13,
                          height: 1.4,
                          color: ColorRes.textSecondary,
                          overflow: TextOverflow.ellipsis),
                      maxLines: 2,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }
  }
}
