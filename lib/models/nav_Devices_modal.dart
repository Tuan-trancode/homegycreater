import 'package:flutter/material.dart';

class NavDevicesModal {
  final IconData IconPath;
  final bool isOnOff;
  final String TextTile;
  final String TextBody;
  final bool changgedStatus;
  const NavDevicesModal({
    required this.IconPath,
    required this.isOnOff,
    required this.TextTile,
    required this.TextBody,
    required this.changgedStatus,
  });
}
