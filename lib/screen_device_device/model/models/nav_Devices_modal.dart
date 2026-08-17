import 'package:flutter/material.dart';

class NavDevicesModal {
  final IconData iconData;
  final bool isOnOff;
  final String textTile;
  final String textBody;
  final bool changgedStatus;
  const NavDevicesModal({
    required this.iconData,
    required this.isOnOff,
    required this.textTile,
    required this.textBody,
    required this.changgedStatus,
  });
}
