import 'package:flutter/material.dart';
import 'package:homegycreater/core/contants/app_color.dart';
import 'package:homegycreater/core/contants/appsize.dart';
import 'package:homegycreater/screen_device_camera/controller/Camera_provider.dart';
import 'package:homegycreater/view/connetion_Status.dart';
import 'package:homegycreater/view/widgets/connection_status.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:provider/provider.dart';

class Maincamera extends StatefulWidget {
  const Maincamera({super.key});

  @override
  State<Maincamera> createState() => _MaincameraState();
}

class _MaincameraState extends State<Maincamera> {
  @override
  Widget build(BuildContext context) {
    return Consumer<CameraProvider>(
      builder: (context, cameraProvider, child) {
        final camera = context.watch<CameraProvider>();
        return Container(
          color: AppColor.grayf6,

          child: Column(
            children: [
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16),
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColor.white,
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 4,
                      color: AppColor.gray5d,
                      offset: Offset(0, 4),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(Appsize.hBottomDevices),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: Appsize.sizeDistanceS),
                    Row(
                      children: [
                        ConnetionStatusCam(
                          backgroundStack: AppColor.orangeM,
                          colorBoderStack: AppColor.orangeM,
                          iconpath: Icons.camera_front_outlined,
                          colorIcon: AppColor.white,
                          ontapStack: () {},
                          topState: AppColor.green,
                        ),
                        SizedBox(width: Appsize.sizeDistanceM),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                Text(
                                  camera.navCamera[0].name,
                                  style: TextStyle(
                                    fontSize: Appsize.fontSizeBody,
                                    fontWeight: AppfontWeight.darkColor,
                                  ),
                                ),
                                SizedBox(width: Appsize.sizeDistanceS),
                                ConnectionStatus(
                                  fontText: Appsize.fontSizeCaption,
                                  heightFilter: Appsize.heightStatus,
                                  width: Appsize.widthStatus,
                                  colorbackground: AppColor.orangeS,
                                  textcenter: 'Running',
                                  ontap: () {},
                                  colorText: AppColor.orangeM,
                                  colorBoder: AppColor.orangeS,
                                ),
                              ],
                            ),
                            Text(
                              camera.navCamera[0].room,
                              style: TextStyle(
                                color: AppColor.gray8,
                                fontSize: Appsize.fontSizeCaption,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(width: Appsize.sizeDistanceM),
                      ],
                    ),
                    SizedBox(height: Appsize.sizeDistanceM),

                    ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(
                        Appsize.hBottomDevices,
                      ),
                      child: AspectRatio(
                        aspectRatio:
                            16 / 9, // Khung hình tỉ lệ chuẩn camera 16:9
                        child: Video(
                          controller: context
                              .watch<CameraProvider>()
                              .controller,
                          controls: NoVideoControls,
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: () {
                            camera.rewind();
                          },
                          icon: Icon(Icons.replay_10),
                        ),
                        IconButton(
                          onPressed: () {
                            camera.stateVideo();
                          },
                          icon: Icon(
                            camera.player.state.playing
                                ? Icons.pause
                                : Icons.play_arrow_outlined,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            camera.forward();
                          },
                          icon: Icon(Icons.forward_10),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
