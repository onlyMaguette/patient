import 'package:flutter/material.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class ListOfCategory extends StatelessWidget {
  final List<String> categories;
  final int selectedCategoryIndex;
  final Function(int index) onCategoryChange;

  const ListOfCategory(
      {Key? key,
      required this.categories,
      required this.selectedCategoryIndex,
      required this.onCategoryChange})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final bool selected = selectedCategoryIndex == index;
          return GestureDetector(
            onTap: () => onCategoryChange(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.symmetric(horizontal: 18),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                gradient: selected ? StyleRes.linearGradient : null,
                color: selected ? null : ColorRes.white,
                border: selected ? null : Border.all(color: ColorRes.border),
                boxShadow: selected ? StyleRes.primaryShadow : null,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                categories[index],
                style: MyTextStyle.montserratSemiBold(
                  size: 14,
                  color: selected ? ColorRes.white : ColorRes.textSecondary,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
