import 'package:flutter/material.dart';

import '../../core/contants/appsize.dart';

class ConnectionStatus extends StatelessWidget {
  final Color colorbackground;
  final String textcenter;
  final VoidCallback ontap;
  final Color colorText;
  final Color colorBoder;
  final double? heightFilter;
  final double? width;
  final double? fontText;

  const ConnectionStatus({
    super.key,
    required this.colorbackground,
    required this.textcenter,
    required this.ontap,
    required this.colorText,
    required this.colorBoder,
    this.heightFilter,
    this.width,
    this.fontText,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: Appsize.paddingS),
        height: heightFilter,
        width: width,

        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Appsize.RadiusM),
          border: Border.all(width: 1, color: colorBoder),
          color: colorbackground,
        ),
        child: Text(
          textcenter,
          style: TextStyle(color: colorText, fontSize: fontText),
        ),
      ),
    );
  }
}
