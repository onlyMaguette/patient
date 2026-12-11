import 'package:flutter/material.dart';
import 'package:app_badge_plus/app_badge_plus.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/model/notification/notification.dart';
import 'package:patient_flutter/services/api_service.dart';

class NotificationScreenController extends GetxController {
  List<NotificationData>? notifications = [];
  bool isLoading = false;
  ScrollController scrollController = ScrollController();
  int start = 0;

  @override
  void onInit() {
    notificationApiCall();
    fetchScrollData();
    super.onInit();
  }

  void notificationApiCall() {
    isLoading = true;
    ApiService.instance.fetchNotification(start: start).then((value) {
      if (start == 0) {
        notifications = value.data;
      } else {
        notifications?.addAll(value.data!);
      }
      start += notifications!.length;
      isLoading = false;
      update();
    });
  }

  fetchScrollData() {
    scrollController.addListener(
      () {
        if (scrollController.offset ==
            scrollController.position.maxScrollExtent) {
          if (!isLoading) {
            notificationApiCall();
          }
        }
      },
    );
  }

  @override
  void onClose() {
    AppBadgePlus.updateBadge(0);
    super.onClose();
  }
}
