import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/common/top_bar_area.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/appointment/fetch_appointment.dart';
import 'package:patient_flutter/screen/manage_patient_screen/manage_patient_screen_controller.dart';
import 'package:patient_flutter/screen/manage_patient_screen/widget/pop_up_menu_custom.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:patient_flutter/utils/update_res.dart';

class ManagePatientScreen extends StatelessWidget {
  const ManagePatientScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ManagePatientScreenController());
    return Scaffold(
      backgroundColor: ColorRes.background,
      body: Column(
        children: [
          TopBarArea(title: S.current.patient),
          GetBuilder(
            init: controller,
            builder: (_) {
              return Container(
                width: double.infinity,
                margin: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: ColorRes.primarySoft,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: ColorRes.iceberg),
                ),
                child: _userCard(
                    controller.userData?.fullname ?? S.current.unKnown,
                    mySelf,
                    isSelf: true),
              );
            },
          ),
          GetBuilder(
            id: kManagePatient,
            init: controller,
            builder: (_) {
              return Expanded(
                child: controller.isLoading
                    ? CustomUi.loaderWidget()
                    : ListView.builder(
                        padding: EdgeInsets.only(
                            top: 4,
                            bottom:
                                MediaQuery.paddingOf(Get.context!).bottom + 96),
                        itemCount: controller.patients.length,
                        itemBuilder: (context, index) {
                          Patient? patients = controller.patients[index];
                          return Container(
                            margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                14, 12, 6, 12),
                            decoration: BoxDecoration(
                              color: ColorRes.white,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(color: ColorRes.border),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: _userCard(
                                      patients.fullname ?? S.current.unKnown,
                                      patients.relation ?? ''),
                                ),
                                PopUpMenuCustom(
                                  onSelectedChange: (value) {
                                    controller.onSelectedValue(
                                        value, controller, patients);
                                  },
                                )
                              ],
                            ),
                          );
                        },
                      ),
              );
            },
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => controller.addNewPatient(controller),
        backgroundColor: ColorRes.primary,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: const Icon(
          Icons.person_add_alt_1_rounded,
          color: ColorRes.white,
          size: 26,
        ),
      ),
    );
  }

  Widget _userCard(String? fullName, String? relation, {bool isSelf = false}) {
    final String initial = (fullName ?? '').trim().isEmpty
        ? '?'
        : (fullName ?? '').trim()[0].toUpperCase();
    return Row(
      children: [
        Container(
          height: 44,
          width: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            gradient: isSelf ? StyleRes.linearGradient : null,
            color: isSelf ? null : ColorRes.primarySoft,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            initial,
            style: MyTextStyle.montserratExtraBold(
                size: 17, color: isSelf ? ColorRes.white : ColorRes.primary),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                fullName ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: MyTextStyle.montserratBold(
                    size: 14.5, color: ColorRes.ink),
              ),
              const SizedBox(height: 2),
              Text(
                relation ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: MyTextStyle.montserratMedium(
                    size: 12.5, color: ColorRes.textSecondary),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
