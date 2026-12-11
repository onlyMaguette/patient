import 'package:flutter/material.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/common/safe_area_res.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/custom/countries.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class CountrySheet extends StatelessWidget {
  final List<Country> country;
  final Function(String name) onCountryChange;
  final TextEditingController controller;
  final Function(Country countryName) onCountryTap;

  const CountrySheet(
      {Key? key,
      required this.country,
      required this.onCountryChange,
      required this.onCountryTap,
      required this.controller})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SheetSafeArea(
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.72,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppSheetHeader(title: S.current.selectCountry),
            Container(
              height: 50,
              decoration: BoxDecoration(
                color: ColorRes.aquaHaze,
                borderRadius: BorderRadius.circular(14),
              ),
              alignment: Alignment.center,
              child: TextField(
                controller: controller,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                    filled: false,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    isDense: true,
                    prefixIcon: const Icon(Icons.search_rounded,
                        color: ColorRes.textMuted, size: 21),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                    ),
                    hintText: 'Search country name',
                    hintStyle: MyTextStyle.montserratMedium(
                        size: 14, color: ColorRes.textMuted)),
                style: MyTextStyle.montserratMedium(
                    size: 14, color: ColorRes.textPrimary),
                cursorColor: ColorRes.primary,
                onChanged: onCountryChange,
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.separated(
                primary: false,
                itemCount: country.length,
                padding: const EdgeInsets.only(bottom: 8),
                separatorBuilder: (_, __) =>
                    const Divider(height: 1, color: ColorRes.border),
                itemBuilder: (context, index) {
                  Country c = country[index];
                  return InkWell(
                    onTap: () => onCountryTap(c),
                    borderRadius: BorderRadius.circular(10),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 14),
                      child: Text(
                        c.countryName ?? '',
                        style: MyTextStyle.montserratSemiBold(
                            color: ColorRes.textPrimary, size: 14),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
