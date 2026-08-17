import 'package:flutter/material.dart';
import 'package:homegycreater/core/contants/app_color.dart';
import 'package:homegycreater/core/extensions/resposive_exp.dart';

import 'package:homegycreater/core/contants/appsize.dart';
import 'package:homegycreater/screen_device_device/controller/myhome_provider.dart';
import 'package:homegycreater/screen_device_device/model/models/nav_item_model.dart';

import 'package:provider/provider.dart';

class Custombottomnav extends StatelessWidget {
  const Custombottomnav({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MyhomeProvider>(
      builder: (context, provider, child) {
        return Container(
          height: Appsize.appBarBottomHeight,
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: Appsize.paddingM),

          decoration: BoxDecoration(
            color: AppColor.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(Appsize.RadiusM),
              topRight: Radius.circular(Appsize.RadiusM),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: List.generate(
              provider.navItems.length,
              (index) => Expanded(
                flex: 1,
                child: _buildNavItem(
                  context,
                  item: provider.navItems[index],
                  isSelected: index == provider.selectedButtomheader,
                  ontap: () => provider.changged(index),
                  backgroundColor: provider.selected == index
                      ? AppColor.black
                      : AppColor.white,
                  textColor: provider.selected == index
                      ? AppColor.grayf6
                      : AppColor.gray8,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required NavItemModel item,
    required bool isSelected,
    required VoidCallback ontap,
    required Color backgroundColor,
    required Color textColor,
  }) {
    return GestureDetector(
      onTap: ontap,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 150),
        child: Container(
          height: Appsize.searchBarheight,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(Appsize.RadiusM),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(item.icon, color: textColor),
              SizedBox(height: Appsize.paddingS / 2 * context.h),
              Text(
                item.label,
                style: TextStyle(
                  fontSize: Appsize.fontSizeCaption,
                  color: textColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
