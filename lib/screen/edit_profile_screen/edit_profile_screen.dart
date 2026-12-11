import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/brand.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/common/safe_area_res.dart';
import 'package:patient_flutter/common/top_bar_area.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/edit_profile_screen/edit_profile_screen_controller.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/style_res.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EditProfileScreenController());
    return Scaffold(
      backgroundColor: ColorRes.white,
      body: GetBuilder(
        init: controller,
        builder: (_) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TopBarArea(title: S.current.editProfile),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(top: 28, bottom: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: GestureDetector(
                          onTap: controller.onImageTap,
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  gradient: StyleRes.linearGradient,
                                  borderRadius: BorderRadius.circular(34),
                                  boxShadow: StyleRes.primaryShadow,
                                ),
                                child: Container(
                                  padding: const EdgeInsets.all(3),
                                  decoration: BoxDecoration(
                                    color: ColorRes.white,
                                    borderRadius: BorderRadius.circular(31),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(28),
                                    child: controller.imageFile != null
                                        ? Image.file(
                                            controller.imageFile!,
                                            height: 116,
                                            width: 116,
                                            fit: BoxFit.cover,
                                          )
                                        : AppAvatar(
                                            name: controller.userData?.fullname,
                                            image: controller
                                                .userData?.profileImage,
                                            size: 116,
                                            radius: 28),
                                  ),
                                ),
                              ),
                              Positioned(
                                right: -4,
                                bottom: -4,
                                child: Container(
                                  height: 38,
                                  width: 38,
                                  decoration: BoxDecoration(
                                    color: ColorRes.ink,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: ColorRes.white, width: 3),
                                  ),
                                  child: const Icon(Icons.camera_alt_rounded,
                                      color: ColorRes.white, size: 17),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(22, 0, 20, 8),
                        child: Text(S.current.yourFullname,
                            style: MyTextStyle.montserratSemiBold(
                                size: 14, color: ColorRes.textPrimary)),
                      ),
                      Container(
                        height: 54,
                        decoration: BoxDecoration(
                            color: ColorRes.aquaHaze,
                            borderRadius: BorderRadius.circular(14)),
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        alignment: Alignment.center,
                        child: TextField(
                          controller: controller.fullNameController,
                          decoration: const InputDecoration(
                            isDense: true,
                            filled: false,
                            contentPadding:
                                EdgeInsets.symmetric(horizontal: 16),
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            prefixIcon: Icon(Icons.person_outline_rounded,
                                color: ColorRes.textMuted, size: 21),
                          ),
                          textCapitalization: TextCapitalization.sentences,
                          style: MyTextStyle.montserratSemiBold(
                              size: 15.5, color: ColorRes.textPrimary),
                          cursorColor: ColorRes.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SafeBottomArea(
                child: AppPrimaryButton(
                  onTap: controller.onContinueTap,
                  title: S.current.continueText,
                ),
              )
            ],
          );
        },
      ),
    );
  }
}
