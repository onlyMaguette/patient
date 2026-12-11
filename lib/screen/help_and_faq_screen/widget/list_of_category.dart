import 'package:patient_flutter/common/ink_surface.dart';
import 'package:flutter/material.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:patient_flutter/model/global/fetch_faqs.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class ListOfCategory extends StatelessWidget {
  final List<FetchFaqsData> faqs;
  final Function(int index) onCategoryChange;
  final int selectedCategory;

  const ListOfCategory({
    Key? key,
    required this.faqs,
    required this.onCategoryChange,
    required this.selectedCategory,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      margin: const EdgeInsets.symmetric(vertical: 14),
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: faqs.length,
        itemBuilder: (context, index) {
          return InkSurface(
            onTap: () => onCategoryChange(index),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            padding: const EdgeInsets.symmetric(horizontal: 18),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              gradient:
                  selectedCategory == index ? StyleRes.linearGradient : null,
              color: selectedCategory == index ? null : ColorRes.white,
              border: selectedCategory == index
                  ? null
                  : Border.all(color: ColorRes.border),
              boxShadow:
                  selectedCategory == index ? StyleRes.primaryShadow : null,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              faqs[index].title ?? '',
              style: MyTextStyle.montserratSemiBold(
                size: 14,
                color: selectedCategory == index
                    ? ColorRes.white
                    : ColorRes.textSecondary,
              ),
            ),
          );
        },
      ),
    );
  }
}
