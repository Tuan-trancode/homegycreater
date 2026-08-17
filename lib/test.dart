import 'package:flutter/material.dart';
import 'package:homegycreater/core/contants/app_color.dart';
import 'package:homegycreater/screen_device_camera/controller/Camera_provider.dart';
import 'package:homegycreater/screen_device_device/controller/myhome_provider.dart';
import 'package:homegycreater/screen_device_device/view/connection_devices.dart';
import 'package:provider/provider.dart';

class Test extends StatelessWidget {
  const Test({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<MyhomeProvider, CameraProvider>(
      builder: (context, myhomeProvider, cameraProvider, child) {
        return Scaffold(
          body: Center(
            child: ConnectionDevices(
              backgroundStack: AppColor.orangeM,
              colorBoderStack: AppColor.orangeM,
              iconpath: Icons.camera_outdoor_outlined,
              colorIcon: AppColor.white,
              ontapStack: () {},
              topState: AppColor.green,
            ),
          ),
        );
      },
    );
  }
}
