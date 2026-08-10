import 'package:flutter/material.dart';
import 'package:homegycreater/controler/myhome_provider.dart';
import 'package:homegycreater/core/contants/app_color.dart';
import 'package:homegycreater/core/contants/appsize.dart';
import 'package:homegycreater/core/extensions/resposive_exp.dart';
import 'package:homegycreater/models/nav_snake.dart';
import 'package:provider/provider.dart';
import 'package:homegycreater/view/widgets/Custum_Devices_Devices.dart';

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
              SizedBox(
                height: Appsize.searchBarheight * context.h,
                width: double.infinity,

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(
                    provider.navSnakeList.length,
                    (index) => Expanded(
                      child: _builNavHeader(
                        context,
                        text: provider.navSnakeList[index],
                        ontap: () => provider.ontapPressed(index),
                        backgroundColor: provider.selectedButtomheader == index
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
        return const Center(child: Text('Group'));
      case 2:
        return const Center(child: Text('Cameras'));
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
