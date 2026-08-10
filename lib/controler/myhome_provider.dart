import 'package:flutter/material.dart';
import 'package:homegycreater/core/contants/app_string.dart';
import 'package:homegycreater/models/nav_Connectionstatus.dart';
import 'package:homegycreater/models/nav_Devices_modal.dart';
import 'package:homegycreater/models/nav_item_model.dart';
import 'package:homegycreater/models/nav_snake.dart';

class MyhomeProvider extends ChangeNotifier {
  int _selected = 0;
  int get selected => _selected;
  bool _showAppbar = true;
  bool get showAppbar => _showAppbar;

  void changged(int index) {
    _selected = index;
    notifyListeners();
  }

  void toggleAppbar() {
    _showAppbar = !_showAppbar;
    notifyListeners();
  }

  final List<NavItemModel> navItems = const [
    NavItemModel(icon: Icons.star_border, label: AppString.favourite),
    NavItemModel(icon: Icons.light_mode, label: AppString.devices),
    NavItemModel(icon: Icons.home, label: AppString.home),
    NavItemModel(icon: Icons.pages_rounded, label: AppString.home),
    NavItemModel(icon: Icons.account_box_sharp, label: AppString.account),
  ];
  final List<NavSnake> navSnakeList = const [
    NavSnake(name: 'Devices'),
    NavSnake(name: 'Group'),
    NavSnake(name: 'Cameras'),
  ];
  // Quản lý đổi body trang
  int _selectedButtomheader = 0;
  int get selectedButtomheader => _selectedButtomheader;

  void ontapPressed(int index) {
    if (_selectedButtomheader == index) return;
    _selectedButtomheader = index;
    notifyListeners();
  }

  // Quản lý body Devices
  int _selectedDevices = 0;
  int get selectedDevices => _selectedDevices;

  void changgedDevices(int index) {
    if (_selectedDevices == index) return;
    _selectedDevices = index;
    notifyListeners();
  }

  //List thiết bị
  final List<NavDevicesModal> navDevicesList = [
    NavDevicesModal(
      IconPath: Icons.door_back_door,
      isOnOff: false,
      TextTile: 'Main Door Lock',
      TextBody: 'Living room ',
      changgedStatus: false,
    ),
    NavDevicesModal(
      IconPath: Icons.door_sliding_outlined,
      isOnOff: false,
      TextTile: 'Gate 01',
      TextBody: 'OutSide',
      changgedStatus: false,
    ),
    NavDevicesModal(
      IconPath: Icons.light_mode_outlined,
      isOnOff: false,
      TextTile: 'Main Light',
      TextBody: 'Living room  ',
      changgedStatus: false,
    ),
    NavDevicesModal(
      IconPath: Icons.door_sliding_outlined,
      isOnOff: true,
      TextTile: 'Gate 01',
      TextBody: 'OutSide',
      changgedStatus: true,
    ),
    NavDevicesModal(
      IconPath: Icons.door_sliding_outlined,
      isOnOff: true,
      TextTile: 'Gate 01',
      TextBody: 'OutSide',
      changgedStatus: true,
    ),
    NavDevicesModal(
      IconPath: Icons.door_sliding_outlined,
      isOnOff: true,
      TextTile: 'Gate 01',
      TextBody: 'OutSide',
      changgedStatus: true,
    ),
  ];
  void changedStateNavList(int index, {bool? isOnOff, bool? changgedStatus}) {
    final currentDevices = navDevicesList[index];
    navDevicesList[index] = NavDevicesModal(
      IconPath: currentDevices.IconPath,
      isOnOff: isOnOff ?? currentDevices.isOnOff,
      TextTile: currentDevices.TextTile,
      TextBody: currentDevices.TextBody,
      changgedStatus: changgedStatus ?? currentDevices.changgedStatus,
    );
    notifyListeners();
  }

  final List<NavConnectionstatus> navConnnectionsList = [
    NavConnectionstatus(static: 'All', isStatus: true),
    NavConnectionstatus(static: 'Online', isStatus: false),
    NavConnectionstatus(static: 'Offline', isStatus: false),
  ];
  int _selectedStatus = 0;
  int get selectedStatus => _selectedStatus;

  void changgedStatus(int index) {
    if (_selectedStatus == index) return;
    _selectedStatus = index;
    notifyListeners();
  }

  void ontapStatus(int index) {
    if (_selectedStatus == index) return;
    _selectedStatus = index;
    notifyListeners();
  }

  // connection Status
}
