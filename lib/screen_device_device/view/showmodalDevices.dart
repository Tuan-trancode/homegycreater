import 'package:flutter/material.dart';

import 'package:homegycreater/core/contants/app_color.dart';
import 'package:homegycreater/core/contants/appsize.dart';
import 'package:homegycreater/screen_device_device/controller/myhome_provider.dart';

import 'package:provider/provider.dart';

class Showmodaldevices extends StatelessWidget {
  const Showmodaldevices({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadiusGeometry.only(
        topLeft: Radius.circular(Appsize.RadiusM),
        topRight: Radius.circular(Appsize.RadiusM),
      ),
      child: Consumer<MyhomeProvider>(
        builder: (context, provider, widget) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: Appsize.sizeDistanceS),
              Center(
                child: SizedBox(
                  width: Appsize.hBottomDevices,
                  child: Divider(
                    height: 1,
                    thickness: 1,
                    color: AppColor.gray8,
                  ),
                ),
              ),
              SizedBox(height: Appsize.sizeDistanceM),
              SizedBox(
                height: Appsize.appBarBottomHeight,
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
