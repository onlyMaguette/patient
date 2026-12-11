import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/brand.dart';
import 'package:patient_flutter/common/common_fun.dart';
import 'package:patient_flutter/common/dashboard_top_bar_title.dart';
import 'package:patient_flutter/common/list_tiles.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/appointments_profile_screen/appointments_profile_screen.dart';
import 'package:patient_flutter/screen/help_and_faq_screen/help_and_faq_screen.dart';
import 'package:patient_flutter/screen/languages_screen/languages_screen.dart';
import 'package:patient_flutter/screen/manage_patient_screen/manage_patient_screen.dart';
import 'package:patient_flutter/screen/notification_screen/notification_screen.dart';
import 'package:patient_flutter/screen/prescription_screen/prescription_screen.dart';
import 'package:patient_flutter/screen/profile_screen/profile_screen_controller.dart';
import 'package:patient_flutter/screen/profile_screen/widget/delete_account_sheet.dart';
import 'package:patient_flutter/screen/profile_screen/widget/profile_card.dart';
import 'package:patient_flutter/screen/profile_screen/widget/switch_card.dart';
import 'package:patient_flutter/screen/saved_doctor_screen/saved_doctor_screen.dart';
import 'package:patient_flutter/screen/wallet_screen/wallet_screen.dart';
import 'package:patient_flutter/screen/withdraw_history_screen/withdraw_history_screen.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/const_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/update_res.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileScreenController());
    return Column(
      children: [
        GetBuilder(
            init: controller,
            builder: (_) {
              return DashboardTopBarTitle(title: S.current.profile);
            }),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(top: 4, bottom: 16),
            child: Column(
              children: [
                GetBuilder(
                  id: kProfileUpdate,
                  init: controller,
                  builder: (_) {
                    return Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                      child: Container(
                          decoration: BoxDecoration(
                            color: ColorRes.white,
                            borderRadius: BorderRadius.circular(26),
                            border: Border.all(color: ColorRes.border),
                          ),
                          child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  AppAvatar(
                                      name: controller.userData?.fullname,
                                      image: controller.userData?.profileImage,
                                      size: 72,
                                      radius: 24,
                                      ring: false),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          controller.userData?.fullname ??
                                              S.current.unKnown,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style:
                                              MyTextStyle.montserratExtraBold(
                                            size: 18,
                                            color: ColorRes.ink,
                                          ),
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          controller.userData?.identity ?? '',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: MyTextStyle.montserratMedium(
                                            size: 13,
                                            color: ColorRes.textSecondary,
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        GestureDetector(
                                          onTap:
                                              controller.onEditProfileNavigate,
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 14, vertical: 8),
                                            decoration: BoxDecoration(
                                                color: ColorRes.primarySoft,
                                                borderRadius:
                                                    BorderRadius.circular(30)),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                const Icon(Icons.edit_rounded,
                                                    size: 14,
                                                    color: ColorRes.primary),
                                                const SizedBox(width: 6),
                                                Text(
                                                  S.current.editDetails,
                                                  style: MyTextStyle
                                                      .montserratBold(
                                                          size: 12.5,
                                                          color:
                                                              ColorRes.primary),
                                                ),
                                              ],
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              ))),
                    );
                  },
                ),
                GetBuilder(
                  id: kNotificationUpdate,
                  init: controller,
                  builder: (controller) {
                    return SwitchCard(
                      title: S.current.pushNotification,
                      title2: S.current.keepItOnIfYou,
                      alignment: controller.isNotification
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      enable: controller.isNotification,
                      onTap: controller.onNotificationTap,
                      onNotificationTap: () {
                        Get.to(
                          () => const NotificationScreen(),
                        );
                      },
                    );
                  },
                ),
                GetBuilder(
                    init: controller,
                    builder: (_) {
                      return Column(
                        children: [
                          ListTilesGroup(children: [
                            ProfileCard(
                              title: S.current.savedDoctors,
                              icon: Icons.bookmark_rounded,
                              onTap: () {
                                Get.to(() => const SavedDoctorScreen());
                              },
                            ),
                            ProfileCard(
                              title: S.current.appointments,
                              icon: Icons.calendar_month_rounded,
                              onTap: () {
                                Get.to(() => const AppointmentsProfileScreen());
                              },
                            ),
                            ProfileCard(
                              title: S.current.managePatients,
                              icon: Icons.groups_rounded,
                              onTap: () {
                                Get.to(() => const ManagePatientScreen());
                              },
                            ),
                            ProfileCard(
                              title: S.current.prescriptions,
                              icon: Icons.medication_rounded,
                              onTap: () {
                                Get.to(() => const PrescriptionScreen());
                              },
                            ),
                          ]),
                          ListTilesGroup(children: [
                            ProfileCard(
                              title: S.current.wallet,
                              icon: Icons.account_balance_wallet_rounded,
                              onTap: () {
                                Get.to(() => const WalletScreen());
                              },
                            ),
                            ProfileCard(
                              title: S.current.withdrawRequests,
                              icon: Icons.payments_rounded,
                              onTap: () {
                                Get.to(() => const WithdrawHistoryScreen());
                              },
                            ),
                          ]),
                          ListTilesGroup(children: [
                            ProfileCard(
                              title: S.current.languages.capitalize ?? '',
                              icon: Icons.translate_rounded,
                              onTap: () {
                                Get.to(() => const LanguagesScreen());
                              },
                            ),
                            ProfileCard(
                              title: S.current.termsOfUse,
                              icon: Icons.description_rounded,
                              onTap: () async {
                                CommonFun.loadUrl(url: ConstRes.termsOfUse);
                              },
                            ),
                            ProfileCard(
                              title: S.current.privacyPolicy,
                              icon: Icons.shield_rounded,
                              onTap: () async {
                                CommonFun.loadUrl(url: ConstRes.privacyPolicy);
                              },
                            ),
                            ProfileCard(
                              title: S.current.helpAndFAQ,
                              icon: Icons.help_rounded,
                              onTap: () {
                                Get.to(() => const HelpAndFaqScreen());
                              },
                            ),
                            ProfileCard(
                              title: S.current.logout,
                              icon: Icons.logout_rounded,
                              textColor: ColorRes.mangoOrange,
                              onTap: () {
                                Get.bottomSheet(
                                    DeleteAccountSheet(
                                      onDeleteContinueTap:
                                          controller.onLogoutTap,
                                      title: S.current.logout,
                                      description:
                                          S.current.doYouReallyWantToLogoutEtc,
                                    ),
                                    isScrollControlled: true);
                              },
                            ),
                          ]),
                          ListTilesGroup(children: [
                            ProfileCard(
                              title: S.current.deleteMyAccount,
                              icon: Icons.delete_forever_rounded,
                              textColor: ColorRes.bittersweet,
                              onTap: () {
                                Get.bottomSheet(
                                    DeleteAccountSheet(
                                      onDeleteContinueTap:
                                          controller.onDeleteContinueTap,
                                      title: S.current.deleteMyAccount,
                                      description:
                                          S.current.doYouReallyWantToEtc,
                                    ),
                                    isScrollControlled: true);
                              },
                            ),
                          ]),
                        ],
                      );
                    }),
              ],
            ),
          ),
        )
      ],
    );
  }
}
