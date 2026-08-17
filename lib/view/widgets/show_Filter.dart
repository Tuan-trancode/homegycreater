import 'package:flutter/material.dart';
import 'package:homegycreater/screen_device_device/controller/myhome_provider.dart';
import 'package:homegycreater/view/widgets/connection_status.dart';
import 'package:provider/provider.dart';


import '../../core/contants/app_color.dart';
import '../../core/contants/app_string.dart';
import '../../core/contants/appsize.dart';

class showModalfilter extends StatelessWidget {
  final VoidCallback onPressed;
  const showModalfilter({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Consumer<MyhomeProvider>(
      builder: (context, provider, child) {
        return ClipRRect(
          borderRadius: BorderRadiusGeometry.only(
            topLeft: Radius.circular(Appsize.RadiusM),
            topRight: Radius.circular(Appsize.RadiusM),
          ),
          child: Container(
            width: double.infinity,
            color: AppColor.white,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Appsize.paddingM),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: Appsize.sizeDistanceS),
                  Center(
                    child: SizedBox(
                      width: Appsize.hBottomfilter,
                      child: Divider(
                        height: 1,
                        thickness: 1,
                        color: AppColor.gray8,
                      ),
                    ),
                  ),
                  SizedBox(height: Appsize.sizeDistanceS),
                  SizedBox(
                    width: double.infinity,
                    height: Appsize.hBottomfilter,
                    child: Stack(
                      children: [
                        Align(
                          alignment: Alignment.center,
                          child: Text(
                            AppString.bottomFilter_Devices,
                            style: TextStyle(
                              fontSize: Appsize.fontSizeTitle,
                              fontWeight: AppfontWeight.darkColor,
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: IconButton(
                            onPressed: onPressed,
                            icon: Icon(Icons.backpack),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: Appsize.sizeDistanceM),
                  Text(
                    AppString.connectionStatusDevices,
                    style: TextStyle(
                      fontSize: Appsize.fontSizeTitle,
                      fontWeight: AppfontWeight.darkColor,
                    ),
                  ),
                  SizedBox(height: Appsize.sizeDistanceM),
                  SizedBox(
                    height: Appsize.bottomConnectStatus,
                    width: double.infinity,
                    child: Row(
                      children: List.generate(
                        provider.navConnnectionsList.length,
                            (index) {
                          final conectionStatus =
                          provider.navConnnectionsList[index];
                          return Expanded(
                            child: ConnectionStatus(
                              colorbackground: provider.selectedStatus == index
                                  ? AppColor.orangeM
                                  : AppColor.grayf6,
                              colorText: provider.selectedStatus == index
                                  ? AppColor.white
                                  : AppColor.black,
                              colorBoder: provider.selectedStatus == index
                                  ? AppColor.orangeM
                                  : AppColor.gray8,
                              textcenter: conectionStatus.static,
                              ontap: () {
                                provider.ontapStatus(index);
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: Appsize.sizeDistanceM),
                  Text(
                    AppString.penrating_Deviecs,
                    style: TextStyle(
                      fontSize: Appsize.fontSizeTitle,
                      fontWeight: AppfontWeight.darkColor,
                    ),
                  ),
                  SizedBox(height: Appsize.sizeDistanceM),

                  SizedBox(
                    height: Appsize.hBottomfilter,
                    width: double.infinity,
                    child: Row(
                      children: List.generate(
                        provider.navOperatingList.length,
                            (index) {
                          final devices = provider.navOperatingList[index];
                          return Expanded(
                            child: ConnectionStatus(
                              colorbackground:
                              provider.selectedOperating == index
                                  ? AppColor.orangeM
                                  : AppColor.white,
                              textcenter: devices.text,
                              ontap: () {
                                provider.ontapOperating(index);
                              },
                              colorText: provider.selectedOperating == index
                                  ? AppColor.white
                                  : AppColor.black,
                              colorBoder: provider.selectedOperating == index
                                  ? AppColor.orangeM
                                  : AppColor.gray8,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  Text(
                    AppString.roomDevices,
                    style: TextStyle(
                      fontSize: Appsize.fontSizeTitle,
                      fontWeight: AppfontWeight.darkColor,
                    ),
                  ),
                  SizedBox(height: Appsize.sizeDistanceM),
                  SizedBox(
                    height: Appsize.widthButom,
                    width: double.infinity,
                    child: GridView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 1,
                        childAspectRatio: 4.5,
                      ),
                      itemCount: provider.NavRoomList.length,
                      itemBuilder: (context, index) {
                        final devices = provider.NavRoomList[index];
                        return ConnectionStatus(
                          colorbackground: provider.selectedRoom == index
                              ? AppColor.orangeM
                              : AppColor.white,
                          textcenter: devices.static,
                          ontap: () {
                            provider.ontapRoom(index);
                          },
                          colorText: provider.selectedRoom == index
                              ? AppColor.white
                              : AppColor.black,
                          colorBoder: provider.selectedRoom == index
                              ? AppColor.orangeM
                              : AppColor.gray8,
                        );
                      },
                    ),
                  ),
                  SizedBox(height: Appsize.sizeDistanceM),
                  SizedBox(
                    height: Appsize.searchBarheight,
                    child: Row(
                      children: [
                        Expanded(
                          child: ConnectionStatus(
                            colorbackground: provider.selectedStatusFilter == 0
                                ? AppColor.gray3d
                                : AppColor.graye8,
                            textcenter: AppString.resetFilter,
                            ontap: () {
                              provider.findAllList;
                              provider.ontapButtomFilter(0);
                              Navigator.pop(context);
                            },
                            colorText: provider.selectedStatusFilter == 0
                                ? AppColor.white
                                : AppColor.black,
                            colorBoder: provider.selectedStatusFilter == 0
                                ? AppColor.gray3d
                                : AppColor.graye8,
                          ),
                        ),
                        Expanded(
                          child: ConnectionStatus(
                            colorbackground: provider.selectedStatusFilter == 1
                                ? AppColor.gray3d
                                : AppColor.graye8,
                            textcenter: AppString.applyFilter,
                            ontap: () {
                              provider.filteredDeviceList;
                              provider.ontapButtomFilter(1);
                              Navigator.pop(context);
                            },
                            colorText: provider.selectedStatusFilter == 1
                                ? AppColor.white
                                : AppColor.black,
                            colorBoder: provider.selectedStatusFilter == 1
                                ? AppColor.gray3d
                                : AppColor.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: Appsize.sizeDistanceM),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}