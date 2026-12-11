import 'package:cached_network_image/cached_network_image.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/common/safe_area_res.dart';
import 'package:patient_flutter/common/drop_down_menu.dart';
import 'package:patient_flutter/common/patient_text_filed.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/manage_patient_screen/manage_patient_screen_controller.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/const_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/style_res.dart';

class AddPatientSheet extends StatelessWidget {
  final ManagePatientScreenController controller;
  final VoidCallback onContinueTap;
  final int screenType;

  const AddPatientSheet(
      {Key? key,
      required this.controller,
      required this.onContinueTap,
      required this.screenType})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SheetSafeArea(
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: AppSheetHeader(
              title: screenType == 0
                  ? S.current.addPatient
                  : S.current.editPatient,
            ),
          ),
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: GestureDetector(
                      onTap: controller.pickImage,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          DottedBorder(
                            borderType: BorderType.RRect,
                            radius: const Radius.circular(30),
                            strokeWidth: 1.6,
                            dashPattern: const [6, 4],
                            color: ColorRes.primary.withValues(alpha: 0.5),
                            padding: const EdgeInsets.all(4),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(26),
                              child: SizedBox(
                                height: 108,
                                width: 108,
                                child: GetBuilder(
                                  init: controller,
                                  builder: (_) {
                                    return controller.imageFile != null
                                        ? Image.file(
                                            controller.imageFile!,
                                            fit: BoxFit.cover,
                                          )
                                        : controller.networkImage != null
                                            ? CachedNetworkImage(
                                                imageUrl:
                                                    '${ConstRes.itemBaseURL}${controller.networkImage}',
                                                fit: BoxFit.cover,
                                                errorWidget:
                                                    (context, url, error) {
                                                  return Container(
                                                      color: ColorRes
                                                          .primarySoft);
                                                },
                                              )
                                            : Container(
                                                color: ColorRes.primarySoft,
                                                child: const Icon(
                                                  Icons.person_rounded,
                                                  color: ColorRes.primaryLight,
                                                  size: 54,
                                                ),
                                              );
                                  },
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            right: -4,
                            bottom: -4,
                            child: Container(
                              height: 36,
                              width: 36,
                              decoration: BoxDecoration(
                                gradient: StyleRes.linearGradient,
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: ColorRes.white, width: 3),
                              ),
                              child: const Icon(Icons.camera_alt_rounded,
                                  color: ColorRes.white, size: 16),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  GetBuilder(
                      init: controller,
                      builder: (context) {
                        return PatientTextField(
                            title: S.current.fullName,
                            exampleTitle: "",
                            hintTitle: "",
                            isValid: controller.isFullName,
                            controller: controller.fullNameController,
                            titleTextStyle: MyTextStyle.montserratRegular(
                                size: 15, color: ColorRes.darkJungleGreen));
                      }),
                  GetBuilder(
                      init: controller,
                      builder: (context) {
                        return PatientTextField(
                            title: S.current.age,
                            exampleTitle: "",
                            hintTitle: "",
                            isValid: controller.isAge,
                            textInputType: TextInputType.number,
                            controller: controller.ageController,
                            titleTextStyle: MyTextStyle.montserratRegular(
                                size: 15, color: ColorRes.darkJungleGreen));
                      }),
                  GetBuilder(
                      init: controller,
                      builder: (context) {
                        return _genderTab();
                      }),
                  GetBuilder(
                      init: controller,
                      builder: (context) {
                        return PatientTextField(
                          title: S.current.relation,
                          exampleTitle: "",
                          hintTitle: "",
                          controller: controller.relationController,
                          isValid: controller.isRelation,
                          titleTextStyle: MyTextStyle.montserratRegular(
                            size: 15,
                            color: ColorRes.darkJungleGreen,
                          ),
                        );
                      }),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            child: AppPrimaryButton(
              onTap: onContinueTap,
              title: screenType == 0 ? S.current.continueText : S.current.edit,
            ),
          ),
        ],
      ),
    );
  }

  Widget _genderTab() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      margin: const EdgeInsets.only(top: 12, bottom: 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 2, bottom: 8),
            child: Text(
              S.current.gender,
              style: MyTextStyle.montserratSemiBold(
                  size: 14, color: ColorRes.textPrimary),
            ),
          ),
          GetBuilder(
            init: controller,
            builder: (controller) => DropDownMenu(
                items: controller.genders,
                initialValue: controller.selectGender,
                onChange: controller.onGenderChange),
          ),
        ],
      ),
    );
  }
}
