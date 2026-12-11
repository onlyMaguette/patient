import 'package:flutter/material.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:patient_flutter/model/global/fetch_faqs.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class CenterArea extends StatelessWidget {
  final List<Faqs> faqs;

  const CenterArea({
    Key? key,
    required this.faqs,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        padding: EdgeInsets.fromLTRB(
            20, 4, 20, MediaQuery.paddingOf(context).bottom + 20),
        itemCount: faqs.length,
        itemBuilder: (context, index) {
          Faqs? data = faqs[index];
          return Container(
            decoration: SectionStyle.decoration,
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 30,
                  width: 30,
                  decoration: BoxDecoration(
                      color: ColorRes.primarySoft,
                      borderRadius: BorderRadius.circular(10)),
                  child: const Icon(Icons.help_outline_rounded,
                      size: 18, color: ColorRes.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data.question ?? '',
                        style: MyTextStyle.montserratBold(
                                size: 15, color: ColorRes.ink)
                            .copyWith(height: 1.35),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        data.answer ?? '',
                        style: MyTextStyle.montserratRegular(
                                size: 14, color: ColorRes.textSecondary)
                            .copyWith(height: 1.5),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
