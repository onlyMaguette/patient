import 'package:patient_flutter/common/ink_surface.dart';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/common/safe_area_res.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/common/top_bar_area.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/appointment/fetch_appointment.dart';
import 'package:patient_flutter/model/doctor/fetch_doctor.dart';
import 'package:patient_flutter/screen/select_date_time_screen/select_date_time_screen_controller.dart';
import 'package:patient_flutter/screen/select_date_time_screen/widget/date_builder.dart';
import 'package:patient_flutter/screen/select_date_time_screen/widget/doctor_profile_card.dart';
import 'package:patient_flutter/screen/select_date_time_screen/widget/select_month_dialog.dart';
import 'package:patient_flutter/services/pref_service.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/const_res.dart';
import 'package:patient_flutter/utils/font_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/update_res.dart';
import 'package:table_calendar/table_calendar.dart';

class SelectDateTimeScreen extends StatelessWidget {
  final int addAppointment;

  const SelectDateTimeScreen({Key? key, required this.addAppointment})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SelectDateTimeScreenController());
    return Scaffold(
      backgroundColor: ColorRes.white,
      body: Column(
        children: [
          TopBarArea(title: S.current.selectDateAndTime),
          Expanded(
              child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DoctorProfileCard(
                  doctor: controller.doctorData,
                ),
                _topBarTitle(
                    title: S.current.selectDate,
                    isDateVisible: true,
                    topPadding: 0,
                    controller: controller),
                GetBuilder(
                  init: controller,
                  id: kSelectDate,
                  builder: (controller) {
                    return TableCalendar(
                      rowHeight: 70,
                      firstDay: DateTime.now(),
                      lastDay: DateTime.utc(
                          controller.year,
                          controller.month,
                          DateTimeRange(
                                  start: DateTime(
                                      controller.year, controller.month),
                                  end: DateTime(
                                      controller.year, controller.month + 1))
                              .duration
                              .inDays),
                      focusedDay: DateTime.utc(
                          controller.year, controller.month, controller.day),
                      currentDay: DateTime.utc(
                          controller.year, controller.month, controller.day),
                      pageJumpingEnabled: true,
                      pageAnimationCurve: Curves.linearToEaseOut,
                      pageAnimationEnabled: true,
                      pageAnimationDuration: const Duration(seconds: 1),
                      calendarFormat: CalendarFormat.week,
                      headerVisible: false,
                      shouldFillViewport: false,
                      calendarBuilders: CalendarBuilders(
                        defaultBuilder: (context, day, focusedDay) {
                          return DateBuilder(
                            controller: controller,
                            day: day,
                            onTap: () {
                              controller.onSelectedDateClick(day);
                            },
                          );
                        },
                        todayBuilder: (context, day, focusedDay) {
                          return DateBuilder(
                            controller: controller,
                            day: day,
                            containerColor: ColorRes.havelockBlue,
                            elevation: 3,
                            onTap: () {},
                          );
                        },
                        disabledBuilder: (context, day, focusedDay) {
                          return DateBuilder(
                              controller: controller,
                              day: day,
                              onTap: () {
                                if (day.compareTo(controller.selectedDay) > 0) {
                                  controller.onSelectedDateClick(day);
                                } else {}
                              },
                              containerColor: ColorRes.whiteSmoke);
                        },
                        selectedBuilder: (context, day, focusedDay) {
                          return DateBuilder(
                              controller: controller,
                              day: day,
                              onTap: () {
                                if (day.compareTo(controller.selectedDay) > 0) {
                                  controller.onSelectedDateClick(day);
                                } else {}
                              },
                              containerColor: ColorRes.whiteSmoke);
                        },
                        outsideBuilder: (context, day, focusedDay) {
                          return DateBuilder(
                              controller: controller,
                              day: day,
                              onTap: () {
                                if (day.compareTo(controller.selectedDay) >=
                                    0) {
                                  controller.onSelectedDateClick(day);
                                } else {
                                  controller.onSelectedDateClick(day);
                                }
                              },
                              containerColor: ColorRes.whiteSmoke);
                        },
                        rangeEndBuilder: (context, day, focusedDay) {
                          return DateBuilder(
                              controller: controller,
                              day: day,
                              onTap: () {
                                if (day.compareTo(controller.selectedDay) > 0) {
                                  controller.onSelectedDateClick(day);
                                } else {}
                              },
                              containerColor: ColorRes.whiteSmoke);
                        },
                      ),
                      daysOfWeekVisible: false,
                    );
                  },
                ),
                _topBarTitle(
                  controller: controller,
                  title: S.current.selectTime,
                ),
                GetBuilder(
                  init: controller,
                  id: kSelectTime,
                  builder: (controller) {
                    return controller.slotTime.isEmpty
                        ? Container(
                            margin: const EdgeInsets.symmetric(horizontal: 20),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                                color: ColorRes.warningSoft,
                                borderRadius: BorderRadius.circular(14)),
                            child: Row(
                              children: [
                                const Icon(Icons.event_busy_rounded,
                                    size: 20, color: ColorRes.warning),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    S.current.noSlotAvailable,
                                    style: MyTextStyle.montserratSemiBold(
                                        color: ColorRes.textPrimary, size: 13),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : controller.isLoadAppointment
                            ? CustomUi.loaderWidget()
                            : controller.slotTime.first.id == 0
                                ? Container(
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 20),
                                    padding: const EdgeInsets.all(14),
                                    decoration: BoxDecoration(
                                        color: ColorRes.warningSoft,
                                        borderRadius:
                                            BorderRadius.circular(14)),
                                    child: Row(
                                      children: [
                                        const Icon(Icons.event_busy_rounded,
                                            size: 20, color: ColorRes.warning),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Text(
                                            controller.slotTime.first.time ??
                                                '',
                                            style:
                                                MyTextStyle.montserratSemiBold(
                                                    color: ColorRes.textPrimary,
                                                    size: 13),
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                : SizedBox(
                                    height: 64,
                                    child: ListView.builder(
                                      itemCount: controller.slotTime.length,
                                      scrollDirection: Axis.horizontal,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 20),
                                      itemBuilder: (context, index) {
                                        controller.slotTime.sort(
                                          (a, b) {
                                            return a.time!.compareTo(b.time!);
                                          },
                                        );
                                        Slots? slots =
                                            controller.slotTime[index];

                                        var bookedSlots = controller
                                            .acceptPendingData
                                            .where((element) =>
                                                element.time == slots.time)
                                            .toList();

                                        var bookedSlotCount =
                                            bookedSlots.length;
                                        var availableSlot =
                                            (slots.bookingLimit ?? 0) -
                                                bookedSlotCount;
                                        return InkWell(
                                          onTap: () {
                                            HapticFeedback.mediumImpact();
                                            if (bookedSlots.indexWhere(
                                                    (element) =>
                                                        element.userId ==
                                                        PrefService.userId) ==
                                                -1) {
                                              (availableSlot) <= 0
                                                  ? CustomUi.snackBar(
                                                      iconData: Icons
                                                          .calendar_month_rounded,
                                                      message: S
                                                          .of(context)
                                                          .slotNotAvailable)
                                                  : controller.onTimeTap(
                                                      controller
                                                          .slotTime[index]);
                                            } else {
                                              (availableSlot) <= 0
                                                  ? () {}
                                                  : CustomUi.snackBar(
                                                      iconData: Icons
                                                          .calendar_month_rounded,
                                                      message: S
                                                          .of(context)
                                                          .youHaveAlreadyBookedThisSlot);
                                            }
                                          },
                                          child: Builder(builder: (context) {
                                            final bool selected =
                                                controller.selectedSlot ==
                                                    slots;
                                            final bool full =
                                                availableSlot <= 0;
                                            return AnimatedContainer(
                                              duration: const Duration(
                                                  milliseconds: 200),
                                              margin:
                                                  const EdgeInsetsDirectional
                                                      .only(end: 10),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 16,
                                                      vertical: 9),
                                              decoration: BoxDecoration(
                                                gradient: selected
                                                    ? StyleRes.linearGradient
                                                    : null,
                                                color: selected
                                                    ? null
                                                    : (full
                                                        ? ColorRes.aquaHaze
                                                        : ColorRes.white),
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                                border: Border.all(
                                                    color: selected
                                                        ? Colors.transparent
                                                        : ColorRes.border),
                                                boxShadow: selected
                                                    ? StyleRes.primaryShadow
                                                    : null,
                                              ),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    CustomUi
                                                        .convert24HoursInto12Hours(
                                                            slots.time),
                                                    style: MyTextStyle
                                                        .montserratBold(
                                                            color: full
                                                                ? ColorRes
                                                                    .textMuted
                                                                : (selected
                                                                    ? ColorRes
                                                                        .white
                                                                    : ColorRes
                                                                        .ink),
                                                            size: 15),
                                                  ),
                                                  const SizedBox(height: 3),
                                                  Text(
                                                    full
                                                        ? S
                                                            .of(context)
                                                            .notAvailable
                                                        : '$availableSlot ${S.of(context).slotsAvailable}',
                                                    style: TextStyle(
                                                        color: full
                                                            ? ColorRes.textMuted
                                                            : (selected
                                                                ? ColorRes.white
                                                                : ColorRes
                                                                    .success),
                                                        fontFamily:
                                                            FontRes.semiBold,
                                                        fontSize: 11),
                                                  )
                                                ],
                                              ),
                                            );
                                          }),
                                        );
                                      },
                                    ),
                                  );
                  },
                ),
                _topBarTitle(
                  controller: controller,
                  title: S.current.appointmentType,
                ),
                GetBuilder(
                  init: controller,
                  id: kAppointmentType,
                  builder: (controller) {
                    return Row(
                      children: [
                        const SizedBox(width: 20),
                        _appointmentTypeCard(
                            controller: controller,
                            index: 0,
                            title: S.current.online,
                            isVisible:
                                controller.doctorData?.onlineConsultation == 1
                                    ? true
                                    : false),
                        _appointmentTypeCard(
                            controller: controller,
                            index: 1,
                            title: S.current.clinic,
                            isVisible:
                                controller.doctorData?.clinicConsultation == 1
                                    ? true
                                    : false)
                      ],
                    );
                  },
                ),
                _topBarTitle(title: S.current.patient, controller: controller),
                GetBuilder(
                  init: controller,
                  builder: (controller) {
                    return Container(
                      width: double.infinity,
                      height: 54,
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                      alignment: addAppointment == 1
                          ? Alignment.centerLeft
                          : Alignment.center,
                      decoration: BoxDecoration(
                          color: ColorRes.aquaHaze,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: ColorRes.border)),
                      child: addAppointment == 1
                          ? Text(
                              controller.selectedPatient?.fullname ?? '',
                              style: MyTextStyle.montserratMedium(
                                  size: 15, color: ColorRes.battleshipGrey),
                            )
                          : Material(
                              type: MaterialType.transparency,
                              child: DropdownButton<Patient>(
                                isDense: true,
                                value: controller.selectedPatient,
                                isExpanded: true,
                                alignment: Alignment.centerLeft,
                                onChanged: (value) {
                                  addAppointment == 0
                                      ? controller.onPatientChange(value)
                                      : () {};
                                },
                                iconSize: 26,
                                icon: const Icon(
                                    Icons.keyboard_arrow_down_rounded,
                                    color: ColorRes.textMuted),
                                borderRadius: BorderRadius.circular(16),
                                hint: Text(
                                  mySelf,
                                  style: MyTextStyle.montserratMedium(
                                      size: 15, color: ColorRes.battleshipGrey),
                                ),
                                items: controller.patientList
                                    .map<DropdownMenuItem<Patient>>((Patient?
                                            value) =>
                                        DropdownMenuItem<Patient>(
                                          value: value,
                                          child: Text(
                                            value?.fullname ?? '',
                                            style: MyTextStyle.montserratMedium(
                                                size: 15,
                                                color: ColorRes.battleshipGrey),
                                          ),
                                        ))
                                    .toList(),
                                underline: const SizedBox(),
                              ),
                            ),
                    );
                  },
                ),
                _topBarTitle(
                    title: S.current.explainYourProblemBriefly,
                    controller: controller),
                GetBuilder(
                  init: controller,
                  builder: (context) {
                    return Container(
                      height: 150,
                      width: double.infinity,
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                          color: ColorRes.aquaHaze,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: ColorRes.border)),
                      child: addAppointment == 1
                          ? Padding(
                              padding: const EdgeInsets.all(15),
                              child: Text(
                                controller.problemController.text,
                                style: MyTextStyle.montserratMedium(
                                  size: 15,
                                  color: ColorRes.battleshipGrey,
                                ),
                              ),
                            )
                          : TextField(
                              controller: controller.problemController,
                              expands: true,
                              minLines: null,
                              maxLines: null,
                              textAlignVertical: TextAlignVertical.top,
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                filled: false,
                                contentPadding: const EdgeInsets.all(15),
                                hintText: S.current.enterHere,
                                hintStyle: MyTextStyle.montserratMedium(
                                  size: 15,
                                  color: ColorRes.grey.withValues(alpha: 0.7),
                                ),
                              ),
                              cursorColor: ColorRes.battleshipGrey,
                              cursorHeight: 15,
                              style: MyTextStyle.montserratMedium(
                                size: 15,
                                color: ColorRes.battleshipGrey,
                              ),
                            ),
                    );
                  },
                ),
                Visibility(
                  visible: addAppointment == 1 &&
                      controller.appointmentData?.documents?.length.toInt() !=
                          0,
                  child: _topBarTitle(
                      title: S.current.attachPhoto, controller: controller),
                ),
                SizedBox(
                  height: 120,
                  child: Row(
                    children: [
                      Visibility(
                        visible: addAppointment == 0,
                        child: InkSurface(
                          onTap: controller.onAttachDocument,
                          height: 100,
                          width: 100,
                          margin: const EdgeInsetsDirectional.only(
                              start: 20, end: 10),
                          decoration: BoxDecoration(
                            color: ColorRes.primarySoft,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: ColorRes.iceberg),
                          ),
                          child: const Icon(Icons.add_photo_alternate_rounded,
                              size: 30, color: ColorRes.primary),
                        ),
                      ),
                      Expanded(
                        child: SizedBox(
                          height: 100,
                          child: GetBuilder(
                            id: kAttachDocument,
                            init: controller,
                            builder: (context) {
                              return addAppointment == 1
                                  ? ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      itemCount: controller.appointmentData
                                              ?.documents?.length ??
                                          0,
                                      itemBuilder: (context, index) {
                                        return Container(
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 2),
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(14),
                                            child: CachedNetworkImage(
                                              imageUrl:
                                                  '${ConstRes.itemBaseURL}${controller.appointmentData?.documents?[index].image}',
                                              fit: BoxFit.cover,
                                              width: 100,
                                              height: 100,
                                              errorWidget:
                                                  (context, url, error) {
                                                return Container();
                                              },
                                            ),
                                          ),
                                        );
                                      },
                                    )
                                  : controller.imageFileList == null ||
                                          controller.imageFileList!.isEmpty
                                      ? const SizedBox()
                                      : ListView.builder(
                                          scrollDirection: Axis.horizontal,
                                          itemCount: controller
                                                  .imageFileList?.length ??
                                              0,
                                          itemBuilder: (context, index) {
                                            return InkWell(
                                              onTap: () => controller
                                                  .onImageDelete(controller
                                                      .imageFileList?[index]),
                                              child: Stack(
                                                alignment: Alignment.center,
                                                children: [
                                                  Container(
                                                    margin: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 2),
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                      child: Image.file(
                                                        controller.imageFileList?[
                                                                index] ??
                                                            File(''),
                                                        fit: BoxFit.cover,
                                                        width: 100,
                                                        height: 100,
                                                      ),
                                                    ),
                                                  ),
                                                  const Icon(
                                                    Icons.delete_rounded,
                                                    color: ColorRes.whiteSmoke,
                                                  )
                                                ],
                                              ),
                                            );
                                          },
                                        );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
              ],
            ),
          )),
          SafeBottomArea(
            color: ColorRes.white,
            showShadow: true,
            child: AppPrimaryButton(
              title: addAppointment == 0
                  ? S.current.makePayment
                  : S.current.reschedule,
              icon: addAppointment == 0
                  ? Icons.lock_rounded
                  : Icons.update_rounded,
              onTap: addAppointment == 1
                  ? controller.onRescheduleTap
                  : controller.onMakePaymentClick,
            ),
          )
        ],
      ),
    );
  }

  Widget _topBarTitle(
      {required String title,
      bool isDateVisible = false,
      double topPadding = 10,
      double bottomPadding = 10,
      required SelectDateTimeScreenController controller}) {
    return Container(
      padding: EdgeInsetsDirectional.only(
          start: 20, end: 16, top: topPadding + 8, bottom: bottomPadding),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: MyTextStyle.montserratBold(
                size: 15.5,
                color: ColorRes.ink,
              ),
            ),
          ),
          Visibility(
            visible: isDateVisible,
            child: GetBuilder(
              id: kSelectDate,
              init: controller,
              builder: (controller) {
                return InkSurface(
                  onTap: () {
                    Get.dialog(
                      SelectMonthDialog(
                        onDoneClick: controller.onDoneClick,
                        month: controller.month,
                        year: controller.year,
                      ),
                    );
                  },
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(
                      color: ColorRes.primarySoft,
                      borderRadius: BorderRadius.circular(30)),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.calendar_month_rounded,
                          size: 15, color: ColorRes.primary),
                      const SizedBox(width: 6),
                      Text(
                        '${DateFormat(mmmm).format(DateTime(controller.year, controller.month))} ${controller.year}',
                        style: MyTextStyle.montserratBold(
                            size: 13, color: ColorRes.primaryDark),
                      ),
                      const Icon(Icons.keyboard_arrow_down_rounded,
                          size: 18, color: ColorRes.primary),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _appointmentTypeCard(
      {required SelectDateTimeScreenController controller,
      required int index,
      required String title,
      required bool isVisible}) {
    return Visibility(
      visible: isVisible,
      child: GestureDetector(
        onTap: () {
          addAppointment == 0 ? controller.onAppointmentTypeTap(index) : () {};
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 44,
          margin: const EdgeInsetsDirectional.only(end: 10),
          padding: const EdgeInsets.symmetric(horizontal: 18),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            gradient: controller.selectedAppointmentType == index
                ? StyleRes.linearGradient
                : null,
            color: controller.selectedAppointmentType == index
                ? null
                : ColorRes.white,
            border: Border.all(
                color: controller.selectedAppointmentType == index
                    ? Colors.transparent
                    : ColorRes.border),
            boxShadow: controller.selectedAppointmentType == index
                ? StyleRes.primaryShadow
                : null,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                  index == 0
                      ? Icons.videocam_rounded
                      : Icons.local_hospital_rounded,
                  size: 18,
                  color: controller.selectedAppointmentType == index
                      ? ColorRes.white
                      : ColorRes.primary),
              const SizedBox(width: 8),
              Text(
                title,
                style: MyTextStyle.montserratSemiBold(
                    color: controller.selectedAppointmentType == index
                        ? ColorRes.white
                        : ColorRes.textPrimary,
                    size: 14.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
