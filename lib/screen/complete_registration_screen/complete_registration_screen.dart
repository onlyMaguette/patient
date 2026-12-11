import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:patient_flutter/common/drop_down_menu.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/common/safe_area_res.dart';
import 'package:patient_flutter/common/top_bar_area.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/complete_registration_screen/complete_registration_screen_controller.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/update_res.dart';

class CompleteRegistrationScreen extends StatelessWidget {
  final int screenType;

  const CompleteRegistrationScreen({Key? key, required this.screenType})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.put(CompleteRegistrationScreenController(screenType));
    return Scaffold(
      backgroundColor: ColorRes.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TopBarArea(title: S.current.completeRegistration),
          CenterArea(controller: controller),
          SafeBottomArea(
            child: AppPrimaryButton(
              onTap: controller.onSubmitBtnClick,
              title: S.current.submit,
            ),
          ),
        ],
      ),
    );
  }
}

class CenterArea extends StatelessWidget {
  final CompleteRegistrationScreenController controller;

  const CenterArea({Key? key, required this.controller}) : super(key: key);

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 2, bottom: 8, top: 18),
      child: Text(
        text,
        style: MyTextStyle.montserratSemiBold(
            size: 14, color: ColorRes.textPrimary),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 6, 20, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _label(S.of(context).mobileNumber),
            Container(
              height: 54,
              padding: const EdgeInsetsDirectional.only(start: 6, end: 10),
              decoration: BoxDecoration(
                color: ColorRes.aquaHaze,
                borderRadius: BorderRadius.circular(14),
              ),
              alignment: Alignment.center,
              child: InternationalPhoneNumberInput(
                onInputChanged: (PhoneNumber number) {
                  controller.phoneNumber = number;
                },
                countrySelectorScrollControlled: true,
                selectorConfig: const SelectorConfig(
                  selectorType: PhoneInputSelectorType.DIALOG,
                  leadingPadding: 7,
                  trailingSpace: true,
                  showFlags: true,
                  useEmoji: true,
                ),
                selectorTextStyle:
                    MyTextStyle.montserratBold(color: ColorRes.ink, size: 15)
                        .copyWith(
                  overflow: TextOverflow.ellipsis,
                ),
                textStyle: MyTextStyle.montserratSemiBold(
                  size: 15,
                  color: ColorRes.textPrimary,
                ),
                cursorColor: ColorRes.primary,
                keyboardAction: TextInputAction.done,
                initialValue: PhoneNumber(isoCode: "IN"),
                formatInput: true,
                keyboardType:
                    const TextInputType.numberWithOptions(signed: false),
                inputDecoration: InputDecoration(
                  filled: false,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  isDense: true,
                  contentPadding: const EdgeInsets.only(left: 5),
                  hintText: S.current.enterMobileNumber,
                  hintStyle: MyTextStyle.montserratMedium(
                      color: ColorRes.textMuted, size: 14),
                  isCollapsed: false,
                  counterText: "",
                ),
              ),
            ),
            _label(S.current.selectCountry),
            GetBuilder(
              init: controller,
              builder: (_) {
                return _selectTile(
                  onTap: controller.countryBottomSheet,
                  icon: Icons.public_rounded,
                  text: controller.countryName,
                  trailing: const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: ColorRes.textMuted,
                    size: 26,
                  ),
                );
              },
            ),
            _label(S.current.selectGender),
            GetBuilder(
              init: controller,
              builder: (controller) => DropDownMenu(
                  items: controller.genders,
                  initialValue: controller.selectGender,
                  onChange: controller.onGenderChange),
            ),
            _label(S.current.dateOfBirth),
            GetBuilder(
                id: kChangeDate,
                init: controller,
                builder: (_) {
                  return _selectTile(
                    onTap: () => controller.selectDate(Get.context!),
                    icon: Icons.cake_rounded,
                    text: controller.dateController.text,
                    trailing: const Icon(
                      Icons.calendar_month_rounded,
                      color: ColorRes.primary,
                      size: 21,
                    ),
                  );
                }),
          ],
        ),
      ),
    );
  }

  Widget _selectTile(
      {required VoidCallback onTap,
      required IconData icon,
      required String text,
      required Widget trailing}) {
    return Material(
      color: ColorRes.aquaHaze,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          height: 54,
          padding: const EdgeInsetsDirectional.only(start: 16, end: 12),
          child: Row(
            children: [
              Icon(icon, color: ColorRes.textMuted, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  text,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: MyTextStyle.montserratSemiBold(
                      size: 14.5, color: ColorRes.textPrimary),
                ),
              ),
              trailing,
            ],
          ),
        ),
      ),
    );
  }
}
