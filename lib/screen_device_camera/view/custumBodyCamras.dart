import 'package:flutter/material.dart';
import 'package:homegycreater/screen_device_camera/controller/Camera_provider.dart';
import 'package:homegycreater/core/contants/app_assets.dart';
import 'package:homegycreater/core/contants/app_color.dart';
import 'package:homegycreater/core/contants/app_string.dart';
import 'package:homegycreater/core/contants/appsize.dart';
import 'package:homegycreater/core/extensions/resposive_exp.dart';
import 'package:homegycreater/screen_device_camera/view/mainCamera.dart';

import 'package:provider/provider.dart';

class Custumbodycamras extends StatelessWidget {
  const Custumbodycamras({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CameraProvider>(
      builder: ((context, provider, child) {
        return Column(
          children: [Expanded(child: _buildBodyCameras(provider.selected))],
        );
      }),
    );
  }

  Widget _buildBodyCameras(int selected) {
    switch (selected) {
      case 0:
        return const AddCameras();
      case 1:
        return const Maincamera();
      default:
        return const SizedBox.shrink();
    }
  }
}

class AddCameras extends StatelessWidget {
  const AddCameras({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CameraProvider>(
      builder: (context, provider, child) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(AppAssets.mainDevices),
            SizedBox(height: 16 * context.h),
            Text(
              AppString.titileCamera,
              style: TextStyle(
                fontSize: Appsize.fontSizeBody,
                color: AppColor.gray8,
              ),
            ),
            SizedBox(height: 16 * context.h),
            bottomAddCamera(
              ontap: () {
                context.read<CameraProvider>().changed(1);
              },
            ),
          ],
        );
      },
    );
  }
}

class bottomAddCamera extends StatelessWidget {
  final VoidCallback ontap;

  const bottomAddCamera({super.key, required this.ontap});

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<bool> isPressedNotifier = ValueNotifier<bool>(false);
    return ValueListenableBuilder<bool>(
      valueListenable: isPressedNotifier,
      builder: (context, isPressed, child) {
        return GestureDetector(
          onTapDown: (_) => isPressedNotifier.value = true,
          onTapUp: (_) => isPressedNotifier.value = false,
          onTapCancel: () => isPressedNotifier.value = false,
          onTap: ontap,
          child: AnimatedScale(
            scale: isPressed ? 0.92 : 1,
            duration: Duration(milliseconds: 150),
            curve: Curves.easeInOut,
            child: Container(
              height: Appsize.searchBarheight * context.h,
              width: Appsize.widthButom * context.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Appsize.RadiusM),
                color: AppColor.black,
              ),
              child: Text(
                AppString.buttonCamera,
                style: TextStyle(
                  color: AppColor.white,
                  fontSize: Appsize.fontSizeBody,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
