import 'dart:ui';

import 'package:flutter/material.dart';

import 'package:homegycreater/core/contants/app_assets.dart';
import 'package:homegycreater/core/contants/app_color.dart';
import 'package:homegycreater/core/contants/app_string.dart';
import 'package:homegycreater/core/contants/appsize.dart';
import 'package:homegycreater/core/extensions/resposive_exp.dart';
import 'package:homegycreater/screen_device_device/controller/myhome_provider.dart';
import 'package:provider/provider.dart';

import '../../view/widgets/show_Filter.dart';

class CustumDevicesMain extends StatelessWidget {
  const CustumDevicesMain({super.key});

  @override
  // main
  Widget build(BuildContext context) {
    return Consumer<MyhomeProvider>(
      builder: (context, provider, child) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(child: _builDeviceBody(context, provider.selectedDevices)),
          ],
        );
      },
    );
  }

  //logic in displays
  Widget _builDeviceBody(BuildContext context, int selected) {
    switch (selected) {
      case 0:
        return const _bodyBuil0();
      case 1:
        return _builDevicesDeteil(
          ontapfilter: () {
            showModalBottomSheet(
              isScrollControlled: true,
              context: context,
              builder: ((context) {
                return showModalfilter(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                );
              }),
            );
          },
        );
      default:
        return const SizedBox.shrink();
    }
  }
}

//nut add
class _bottomAddDevices extends StatelessWidget {
  final VoidCallback ontap;
  const _bottomAddDevices({super.key, required this.ontap});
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
                AppString.buttonDevices,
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

// display zero
class _bodyBuil0 extends StatelessWidget {
  const _bodyBuil0({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(AppAssets.mainDevices),
        SizedBox(height: 16 * context.h),
        Text(
          AppString.titileDevices,
          style: TextStyle(
            fontSize: Appsize.fontSizeBody,
            color: AppColor.gray8,
          ),
        ),
        SizedBox(height: 16 * context.h),
        _bottomAddDevices(
          ontap: () {
            context.read<MyhomeProvider>().changgedDevices(1);
          },
        ),
      ],
    );
  }
}

// buttom devices
class _builDevices extends StatelessWidget {
  final Color backgroundColor;
  final Color backgroundStack;
  final IconData iconpath;
  final Color colorIcon;
  final Color topState;
  final String textTilte;
  final String textDetail;
  final String textButtom;
  final Color colorButtom;
  final Color colortextButtom;
  final Color colorBoderStack;
  final VoidCallback ontap;
  final VoidCallback ontapStack;

  const _builDevices({
    super.key,
    required this.backgroundColor,
    required this.iconpath,
    required this.backgroundStack,
    required this.colorIcon,
    required this.topState,
    required this.textTilte,
    required this.textDetail,
    required this.textButtom,
    required this.colorButtom,
    required this.colortextButtom,
    required this.colorBoderStack,
    required this.ontap,
    required this.ontapStack,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Appsize.paddingM,
        vertical: Appsize.paddingS,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Appsize.RadiusM),
        color: backgroundColor,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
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
          ),
          SizedBox(height: Appsize.sizeDistanceM * context.h),
          Text(textTilte, style: TextStyle(color: AppColor.black)),
          SizedBox(height: Appsize.sizeDistanceM * context.h),
          Text(textDetail, style: TextStyle(color: AppColor.gray8)),
          GestureDetector(
            onTap: ontap,
            child: Container(
              height: Appsize.hBottomDevices * context.h,
              width: Appsize.wbottomDevices * context.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Appsize.RadiusM),
                color: colorButtom,
              ),
              child: Text(textButtom, style: TextStyle(color: colortextButtom)),
            ),
          ),
        ],
      ),
    );
  }
}

//Seconds Display
class _builDevicesDeteil extends StatelessWidget {
  final VoidCallback ontapfilter;
  const _builDevicesDeteil({super.key, required this.ontapfilter});

  @override
  Widget build(BuildContext context) {
    return Consumer<MyhomeProvider>(
      builder: (context, provider, child) {
        final displayList = provider.filteredDeviceList;
        return Container(
          color: AppColor.grayf6,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: Appsize.paddingM),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${displayList.length}  devices'),
                    GestureDetector(
                      onTap: ontapfilter,
                      child: Container(
                        height: Appsize.hBottomfilter * context.h,
                        width: Appsize.wbottomDevices * 2 * context.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(Appsize.RadiusM),
                          color: AppColor.gray8,
                        ),
                        alignment: Alignment.center,
                        child: Row(
                          children: [
                            Expanded(
                              child: Icon(
                                Icons.filter_alt_outlined,
                                color: AppColor.white,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                AppString.bottomFilter_Devices,
                                style: TextStyle(color: AppColor.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: Appsize.sizeDistanceM * context.h),
              //Liệt kê số lượng phần tử trong mảng
              Expanded(
                child: GridView.builder(
                  shrinkWrap: true,

                  padding: EdgeInsets.symmetric(horizontal: Appsize.RadiusM),
                  itemCount: displayList.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // số lượng cột trong Girdview
                    crossAxisSpacing:
                        12 * context.w, // khoảng cách chiều ngang giữa 2 cột
                    mainAxisSpacing:
                        16 * context.h, //khoảng cách chiều dọc giữa 2 hàng
                    childAspectRatio:
                        1, //tỉ lệ chiều rộng/tỉ lệ chiều cao của cái thẻ
                  ),
                  itemBuilder: (context, index) {
                    final device = displayList[index];
                    final originalIndex = provider.navDevicesList.indexOf(
                      device,
                    );
                    return _builDevices(
                      ontap: () {
                        context.read<MyhomeProvider>().changedStateNavList(
                          originalIndex,
                          changgedStatus: !device.changgedStatus,
                        );
                      },
                      ontapStack: () {
                        context.read<MyhomeProvider>().changedStateNavList(
                          originalIndex,
                          isOnOff: !device.isOnOff,
                        );
                      },
                      backgroundColor: AppColor.white,
                      iconpath: Icons.door_back_door,
                      backgroundStack: device.changgedStatus
                          ? AppColor.orangeM
                          : AppColor.white,
                      colorBoderStack: device.changgedStatus
                          ? AppColor.orangeM
                          : AppColor.gray8,
                      colorIcon: device.changgedStatus
                          ? AppColor.white
                          : AppColor.black,
                      topState: device.isOnOff
                          ? AppColor.green
                          : AppColor.gray8,
                      textTilte: device.textTile,
                      textDetail: device.textBody,
                      textButtom: device.changgedStatus ? 'open' : 'close',
                      colorButtom: device.changgedStatus
                          ? AppColor.orangeS
                          : AppColor.graye8,
                      colortextButtom: device.changgedStatus
                          ? AppColor.orangeM
                          : AppColor.gray8,
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
