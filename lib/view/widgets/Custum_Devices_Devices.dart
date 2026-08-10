import 'package:flutter/material.dart';
import 'package:homegycreater/controler/myhome_provider.dart';
import 'package:homegycreater/core/contants/app_assets.dart';
import 'package:homegycreater/core/contants/app_color.dart';
import 'package:homegycreater/core/contants/app_string.dart';
import 'package:homegycreater/core/contants/appsize.dart';
import 'package:homegycreater/core/extensions/resposive_exp.dart';
import 'package:provider/provider.dart';

class CustumDevicesMain extends StatelessWidget {
  const CustumDevicesMain({super.key});

  @override
  Widget build(BuildContext context) {
    int Scale = 1;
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

  //logic trong man
  Widget _builDeviceBody(BuildContext context, int selected) {
    switch (selected) {
      case 0:
        return const _bodyBuil0();
      case 1:
        return _builDevicesDeteil(
          ontapfilter: () {
            showModalBottomSheet(
              context: context,
              builder: ((context) {
                return showModalfilter(onPressed: () {});
              }),
            );
          },
        );
      default:
        return const SizedBox.shrink();
    }
  }
}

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

class _bodyBuil0 extends StatelessWidget {
  const _bodyBuil0({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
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
          SizedBox(height: Appsize.sizeDistanceM),
          Text(textTilte, style: TextStyle(color: AppColor.black)),
          SizedBox(height: Appsize.sizeDistanceM),
          Text(textDetail, style: TextStyle(color: AppColor.gray8)),
          GestureDetector(
            onTap: ontap,
            child: Container(
              height: Appsize.hBottomDevices,
              width: Appsize.wbottomDevices,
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

class _builDevicesDeteil extends StatelessWidget {
  final VoidCallback ontapfilter;
  const _builDevicesDeteil({super.key, required this.ontapfilter});

  @override
  Widget build(BuildContext context) {
    return Consumer<MyhomeProvider>(
      builder: (context, provider, child) {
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
                    Text('${provider.navDevicesList.length}  devices'),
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
              Expanded(
                child: GridView.builder(
                  shrinkWrap: true,

                  padding: EdgeInsets.symmetric(horizontal: Appsize.RadiusM),
                  itemCount: provider.navDevicesList.length,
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
                    final device = provider.navDevicesList[index];
                    return _builDevices(
                      ontap: () {
                        context.read<MyhomeProvider>().changedStateNavList(
                          index,
                          changgedStatus: !device.changgedStatus,
                        );
                      },
                      ontapStack: () {
                        context.read<MyhomeProvider>().changedStateNavList(
                          index,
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
                      textTilte: device.TextTile,
                      textDetail: device.TextBody,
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

class showModalfilter extends StatelessWidget {
  final VoidCallback onPressed;
  const showModalfilter({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Consumer<MyhomeProvider>(
      builder: (context, provider, child) {
        return Container(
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
                          child: _ConnectionStatus(
                            colorbackground: provider.selectedStatus == index
                                ? AppColor.orangeM
                                : AppColor.grayf6,
                            colorText: provider.selectedStatus == index
                                ? AppColor.white
                                : AppColor.black,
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
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ConnectionStatus extends StatelessWidget {
  final Color colorbackground;
  final String textcenter;
  final VoidCallback ontap;
  final Color colorText;
  const _ConnectionStatus({
    super.key,
    required this.colorbackground,
    required this.textcenter,
    required this.ontap,
    required this.colorText,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        height: Appsize.bottomConnectStatus,
        width: Appsize.sizewidth,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Appsize.RadiusM),
          border: Border.all(width: 1, color: AppColor.gray5d),
          color: colorbackground,
        ),
        child: Text(textcenter, style: TextStyle(color: colorText)),
      ),
    );
  }
}
