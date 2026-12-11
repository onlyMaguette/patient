import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/common/top_bar_area.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/wallet/withdraw_request.dart';
import 'package:patient_flutter/screen/withdraw_history_screen/withdraw_history_screen_controller.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/extention.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/update_res.dart';

class WithdrawHistoryScreen extends StatelessWidget {
  const WithdrawHistoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(WithdrawHistoryScreenController());
    return Scaffold(
      backgroundColor: ColorRes.background,
      body: Column(
        children: [
          TopBarArea(title: S.current.withdrawRequests),
          Expanded(
            child: GetBuilder(
              init: controller,
              builder: (context) {
                return controller.withdrawData == null ||
                        controller.withdrawData!.isEmpty
                    ? CustomUi.noData(
                        title: S.current.noWithdrawRequestAvailable,
                        icon: Icons.payments_rounded)
                    : ListView.builder(
                        itemCount: controller.withdrawData?.length ?? 0,
                        padding: EdgeInsets.only(
                            top: 12,
                            bottom:
                                MediaQuery.paddingOf(Get.context!).bottom + 16),
                        itemBuilder: (context, index) {
                          WithdrawRequestData? data =
                              controller.withdrawData?[index];
                          final Color statusColor = data?.status == 0
                              ? ColorRes.pastelOrange
                              : data?.status == 1
                                  ? ColorRes.irishGreen
                                  : ColorRes.lightRed;
                          return Container(
                            width: double.infinity,
                            margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: ColorRes.white,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(color: ColorRes.border),
                            ),
                            child: Row(
                              children: [
                                AppIconBadge(
                                    icon: Icons.payments_rounded,
                                    color: statusColor),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        data?.requestNumber ?? '',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: MyTextStyle.montserratBold(
                                            color: ColorRes.ink, size: 14),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        '${S.current.account}: ${data?.accountNumber ?? ''}',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: MyTextStyle.montserratMedium(
                                            color: ColorRes.textSecondary,
                                            size: 12.5),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        (data?.createdAt ?? createdDate)
                                            .dateParse(ddMmmmYyyyHhMmA),
                                        style: MyTextStyle.montserratRegular(
                                            color: ColorRes.textMuted,
                                            size: 12),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      '$dollar${data?.amount ?? 0}',
                                      style: MyTextStyle.montserratExtraBold(
                                          color: ColorRes.ink, size: 16),
                                    ),
                                    const SizedBox(height: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 4, horizontal: 9),
                                      decoration: BoxDecoration(
                                          color: statusColor.withValues(
                                              alpha: 0.14),
                                          borderRadius:
                                              BorderRadius.circular(20)),
                                      child: Text(
                                        data?.status == 0
                                            ? S.current.pending
                                            : data?.status == 1
                                                ? S.current.completed
                                                : S.current.rejected,
                                        style: MyTextStyle.montserratSemiBold(
                                            color: statusColor, size: 11.5),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      );
              },
            ),
          )
        ],
      ),
    );
  }
}
