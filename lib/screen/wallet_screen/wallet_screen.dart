import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/common/top_bar_area.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/wallet/wallet_statement.dart';
import 'package:patient_flutter/screen/wallet_screen/wallet_screen_controller.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/extention.dart';
import 'package:patient_flutter/utils/update_res.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(WalletScreenController());
    return Scaffold(
      backgroundColor: ColorRes.background,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TopBarArea(title: S.current.wallet),
          GetBuilder(
            init: controller,
            builder: (_) {
              return AppBalanceCard(
                label: S.current.wallet,
                amount: Text(
                  NumberFormat.compactCurrency(
                          decimalDigits: 0, name: inr, symbol: dollar)
                      .format(controller.userData?.wallet ?? 0),
                ),
                footer: [
                  AppGlassButton(
                    title: S.current.add,
                    icon: Icons.add_rounded,
                    onTap: controller.onAddBtnClick,
                  ),
                  AppGlassButton(
                    title: S.current.withdraw,
                    icon: Icons.arrow_outward_rounded,
                    onTap: () => controller.onWithdrawTap(controller.userData),
                  ),
                ],
              );
            },
          ),
          AppSectionTitle(title: S.current.statement),
          _statements(controller)
        ],
      ),
    );
  }

  Widget _statements(WalletScreenController controller) {
    return Expanded(
      child: GetBuilder(
        init: controller,
        builder: (_) {
          return controller.isLoading
              ? CustomUi.loaderWidget()
              : controller.walletData == null || controller.walletData!.isEmpty
                  ? CustomUi.noData(
                      title: S.current.noDataAvailable,
                      icon: Icons.receipt_long_rounded,
                      size: 120)
                  : ListView.builder(
                      controller: controller.statementController,
                      itemCount: controller.walletData?.length ?? 0,
                      padding: EdgeInsets.only(
                          bottom:
                              MediaQuery.paddingOf(Get.context!).bottom + 16),
                      itemBuilder: (context, index) {
                        WalletStatementData? data =
                            controller.walletData?[index];
                        return AppTransactionTile(
                          credit: data?.crOrDr == 1,
                          title: data?.transactionId ?? '',
                          tag: (data?.type == 0
                                  ? S.current.deposit
                                  : data?.type == 1
                                      ? S.current.purchase
                                      : data?.type == 2
                                          ? S.current.withdraw
                                          : S.current.refund)
                              .toUpperCase(),
                          subtitle: (data?.createdAt ?? createdDate)
                              .dateParse(eeeDdMmmYyyyHhMmA),
                          amount: NumberFormat.compactCurrency(
                                  decimalDigits: 2, name: inr, symbol: dollar)
                              .format(data?.amount ?? 0),
                        );
                      },
                    );
        },
      ),
    );
  }
}
