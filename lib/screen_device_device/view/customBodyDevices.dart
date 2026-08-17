import 'package:flutter/material.dart';

import 'package:homegycreater/core/contants/app_color.dart';
import 'package:homegycreater/core/contants/appsize.dart';
import 'package:homegycreater/core/extensions/resposive_exp.dart';
import 'package:homegycreater/screen_device_camera/view/custumBodyCamras.dart';
import 'package:homegycreater/screen_device_device/controller/myhome_provider.dart';

import 'package:homegycreater/screen_device_device/model/models/nav_snake.dart';
import 'package:homegycreater/screen_device_device/view/custum_Devices_Devices.dart';
import 'package:homegycreater/screen_device_device/view/showmodalDevices.dart';

import 'package:provider/provider.dart';

class Custombodydevices extends StatelessWidget {
  const Custombodydevices({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MyhomeProvider>(
      builder: (context, provider, child) {
        return Container(
          width: double.infinity,
          color: AppColor.grayf6,
          child: Column(
            children: [
              SizedBox(height: Appsize.sizeDistanceS),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColor.graye8,
                  borderRadius: BorderRadius.circular(Appsize.RadiusM),
                ),
                height: Appsize.searchBarheight * context.h,
                width: double.infinity,

                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(
                      provider.navSnakeList.length,
                      (index) => Expanded(
                        child: _builNavHeader(
                          context,
                          text: provider.navSnakeList[index],
                          ontap: () => provider.ontapPressed(index),
                          backgroundColor:
                              provider.selectedButtomheader == index
                              ? AppColor.white
                              : AppColor.graye8,
                          colorText: provider.selectedButtomheader == index
                              ? AppColor.black
                              : AppColor.gray8,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 16 * context.h),
              Expanded(child: _buildBodyContent(provider.selectedButtomheader)),
            ],
          ),
        );
      },
    );
  }

  // điều hướng màn hình
  Widget _buildBodyContent(int selected) {
    switch (selected) {
      case 0:
        return const CustumDevicesMain();
      case 1:
        return const Showmodaldevices();
      case 2:
        return const Custumbodycamras();
      default:
        return const SizedBox.shrink();
    }
  }

  // nút buttom
  Widget _builNavHeader(
    BuildContext context, {
    required NavSnake text,
    required VoidCallback ontap,
    required Color backgroundColor,
    required Color colorText,
  }) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        height: Appsize.buttomm * context.h,
        width: Appsize.sizewidth * context.w,
        alignment: Alignment.center,
        margin: EdgeInsets.symmetric(
          horizontal: 4 * context.h,
          vertical: 2 * context.w,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Appsize.RadiusM),
          color: backgroundColor,
        ),
        child: Text(
          text.name,
          style: TextStyle(fontSize: Appsize.fontSizeBody, color: colorText),
        ),
      ),
    );
  }
}
