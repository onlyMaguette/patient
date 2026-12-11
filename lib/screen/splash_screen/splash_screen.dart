import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:patient_flutter/common/brand.dart';
import 'package:patient_flutter/common/app_widgets.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/utils/font_res.dart';
import 'package:patient_flutter/utils/style_res.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/splash_screen/splash_screen_controller.dart';
import 'package:patient_flutter/utils/const_res.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SplashScreenController());
    controller.init();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.lightIcons,
      child: Scaffold(
        body: BrandBackdrop(
          child: SizedBox(
            width: double.infinity,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  children: [
                    const Spacer(flex: 3),
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0.7, end: 1),
                      duration: const Duration(milliseconds: 900),
                      curve: Curves.easeOutBack,
                      builder: (context, v, child) =>
                          Transform.scale(scale: v, child: child),
                      child: Container(
                        height: 112,
                        width: 112,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(32),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withValues(alpha: 0.15),
                                blurRadius: 40,
                                offset: const Offset(0, 16)),
                          ],
                        ),
                        child: Center(
                          child: ShaderMask(
                            shaderCallback: (r) =>
                                StyleRes.linearGradient.createShader(r),
                            child: const Icon(Icons.medical_services_rounded,
                                size: 58, color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    FadeSlideIn(
                      delayMs: 200,
                      child: Text(
                        ConstRes.appName.toUpperCase(),
                        style: const TextStyle(
                            fontFamily: FontRes.black,
                            fontSize: 30,
                            color: Colors.white,
                            letterSpacing: 2),
                      ),
                    ),
                    const SizedBox(height: 12),
                    FadeSlideIn(
                      delayMs: 350,
                      child: Text(
                        S.current.findDoctorsBookAppointmentEtc
                            .replaceAll('\n', ' '),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontFamily: FontRes.medium,
                            fontSize: 15,
                            height: 1.5,
                            color: Colors.white.withValues(alpha: 0.85)),
                      ),
                    ),
                    const Spacer(flex: 3),
                    GetBuilder(
                        init: controller,
                        builder: (_) {
                          return SizedBox(
                            height: 30,
                            width: 30,
                            child: controller.isLoading
                                ? const CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2.6,
                                    strokeCap: StrokeCap.round)
                                : null,
                          );
                        }),
                    const Spacer(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
