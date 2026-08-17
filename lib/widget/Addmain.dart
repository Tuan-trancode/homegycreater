import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/contants/app_assets.dart';
import '../core/contants/app_color.dart';
import '../core/contants/app_string.dart';
import '../core/contants/appsize.dart';
import '../core/extensions/resposive_exp.dart';
import '../screen_device_camera/controller/Camera_provider.dart';

class Addmain extends StatelessWidget {
  final VoidCallback ontap;
  final String bottomText;
  final String imgBachground;
  final String texttile;

  const Addmain({
    super.key,
    required this.ontap,
    required this.bottomText,
    required this.imgBachground,
    required this.texttile,
  });

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<bool> isPressedNotifier = ValueNotifier<bool>(false);
    return ValueListenableBuilder<bool>(
      valueListenable: isPressedNotifier,
      builder: (context, isPressed, child) {
        return Consumer<CameraProvider>(
          builder: (context, provider, child) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(imgBachground),
                SizedBox(height: 16 * context.h),
                Text(
                  texttile,
                  style: TextStyle(
                    fontSize: Appsize.fontSizeBody,
                    color: AppColor.gray8,
                  ),
                ),
                SizedBox(height: 16 * context.h),
                GestureDetector(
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
                        bottomText,
                        style: TextStyle(
                          color: AppColor.white,
                          fontSize: Appsize.fontSizeBody,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
