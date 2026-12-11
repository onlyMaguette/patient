import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/appointment/fetch_appointment.dart';
import 'package:patient_flutter/screen/image_preview_screen/image_preview_screen.dart';
import 'package:patient_flutter/utils/const_res.dart';
import 'package:patient_flutter/utils/style_res.dart';

class AttachmentCard extends StatelessWidget {
  final List<Documents>? doc;

  const AttachmentCard({Key? key, this.doc}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: SectionStyle.margin,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: SectionStyle.decoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(S.current.attachments, style: SectionStyle.title),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 92,
            child: ListView.separated(
                itemCount: doc?.length ?? 0,
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Get.to(
                        ImagePreviewScreen(imageUrl: '${doc?[index].image}'),
                      );
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: CachedNetworkImage(
                        imageUrl: '${ConstRes.itemBaseURL}${doc?[index].image}',
                        height: 92,
                        width: 92,
                        fit: BoxFit.cover,
                        errorWidget: (context, error, stackTrace) {
                          return CustomUi.userPlaceHolder(
                            height: 92,
                          );
                        },
                      ),
                    ),
                  );
                }),
          ),
        ],
      ),
    );
  }
}
