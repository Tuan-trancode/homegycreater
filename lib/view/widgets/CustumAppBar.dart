import 'package:flutter/material.dart';
import 'package:homegycreater/core/contants/app_color.dart';
import 'package:homegycreater/core/contants/app_assets.dart';
import 'package:homegycreater/core/contants/app_string.dart';
import 'package:homegycreater/core/contants/appsize.dart';

class CustumAppbar extends StatelessWidget implements PreferredSizeWidget {
  const CustumAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColor.white,
      scrolledUnderElevation: 0, //kéo màn hình không đổi màu appbar
      leading: Image.asset(AppAssets.homeIcon),
      title: Row(
        children: [
          Text(AppString.myhome),
          IconButton(onPressed: () {}, icon: Icon(Icons.keyboard_arrow_down)),
        ],
      ),
      actions: [
        IconButton(onPressed: () {}, icon: Icon(Icons.add)),
        IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
      ],
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(Appsize.appBarBottomHeight),
        child: _buildSearchBar(context),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.only(
          bottomLeft: Radius.circular(Appsize.RadiusM),
          bottomRight: Radius.circular(Appsize.RadiusM),
        ),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Container(
      height: Appsize.searchBarheight,
      width: double.infinity,
      margin: EdgeInsets.symmetric(
        horizontal: Appsize.paddingM,
        vertical: Appsize.paddingS,
      ),
      decoration: BoxDecoration(
        color: AppColor.grayf6,
        borderRadius: BorderRadius.circular(Appsize.RadiusM),
      ),
      child: Row(
        children: [
          Expanded(flex: 1, child: Image.asset(AppAssets.finIcon)),
          Expanded(
            flex: 5,
            child: TextField(
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: AppString.searchHint,
                hintStyle: TextStyle(color: AppColor.gray5d),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static const double appFontSizeBody = Appsize.fontSizeBody;

  @override
  Size get preferredSize => const Size.fromHeight(130.0);
}
