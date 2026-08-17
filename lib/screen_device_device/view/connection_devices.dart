import 'package:flutter/material.dart';
import 'package:homegycreater/core/contants/app_color.dart';
import 'package:homegycreater/core/contants/appsize.dart';
import 'package:homegycreater/core/extensions/resposive_exp.dart';

class ConnectionDevices extends StatelessWidget {
  final Color backgroundStack;
  final Color colorBoderStack;
  final IconData iconpath;
  final Color colorIcon;
  final VoidCallback ontapStack;
  final Color topState;

  const ConnectionDevices({
    super.key,
    required this.backgroundStack,
    required this.colorBoderStack,
    required this.iconpath,
    required this.colorIcon,
    required this.ontapStack,
    required this.topState,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Appsize.bottomChild * context.h,
      width: Appsize.bottomChild * context.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: backgroundStack,
        border: Border.all(width: 1, color: colorBoderStack),
      ),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.center,
            child: Icon(iconpath, color: colorIcon),
          ),
          Positioned(
            top: 2 * context.h,
            right: 2 * context.w,
            child: GestureDetector(
              onTap: ontapStack,
              child: Container(
                height: 12 * context.h,
                width: 12 * context.w,
                decoration: BoxDecoration(
                  border: Border.all(
                    width: 2 * context.h,
                    color: AppColor.white,
                  ),
                  color: topState,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
