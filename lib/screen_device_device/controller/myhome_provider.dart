import 'package:flutter/material.dart';
import 'package:homegycreater/core/contants/app_string.dart';

import 'package:homegycreater/screen_device_device/model/models/nav_Connectionstatus.dart';
import 'package:homegycreater/screen_device_device/model/models/nav_Devices_modal.dart';
import 'package:homegycreater/screen_device_device/model/models/nav_item_model.dart';
import 'package:homegycreater/screen_device_device/model/models/nav_snake.dart';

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

  //List bottomNavgator
  final List<NavItemModel> navItems = const [
    NavItemModel(icon: Icons.star_border, label: AppString.favourite),
    NavItemModel(icon: Icons.light_mode, label: AppString.devices),
    NavItemModel(icon: Icons.home, label: AppString.home),
    NavItemModel(icon: Icons.pages_rounded, label: AppString.home),
    NavItemModel(icon: Icons.account_box_sharp, label: AppString.account),
  ];
  // List Devices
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
      iconData: Icons.door_back_door,
      isOnOff: false,
      textTile: 'Main Door Lock',
      textBody: 'Living room ',
      changgedStatus: false,
    ),
    NavDevicesModal(
      iconData: Icons.door_sliding_outlined,
      isOnOff: false,
      textTile: 'Gate 01',
      textBody: 'BedRoom',
      changgedStatus: false,
    ),
    NavDevicesModal(
      iconData: Icons.light_mode_outlined,
      isOnOff: false,
      textTile: 'Main Light',
      textBody: 'Kitchen',
      changgedStatus: false,
    ),
    NavDevicesModal(
      iconData: Icons.door_sliding_outlined,
      isOnOff: true,
      textTile: 'Gate 01',
      textBody: 'Outdoor',
      changgedStatus: true,
    ),
    NavDevicesModal(
      iconData: Icons.door_sliding_outlined,
      isOnOff: true,
      textTile: 'Gate 01',
      textBody: 'BathRoom',
      changgedStatus: true,
    ),
    NavDevicesModal(
      iconData: Icons.door_sliding_outlined,
      isOnOff: true,
      textTile: 'Gate 01',
      textBody: 'Outdoor',
      changgedStatus: true,
    ),
  ];
  // khai báo và thay đỏi trạng thái của list
  void changedStateNavList(int index, {bool? isOnOff, bool? changgedStatus}) {
    final currentDevices = navDevicesList[index];
    navDevicesList[index] = NavDevicesModal(
      iconData: currentDevices.iconData,
      isOnOff: isOnOff ?? currentDevices.isOnOff,
      textTile: currentDevices.textBody,
      textBody: currentDevices.textBody,
      changgedStatus: changgedStatus ?? currentDevices.changgedStatus,
    );
    notifyListeners();
  }

  // Biến lưu từ khoá tìm kiếm
  String _searchQuery = '';
  // hàm cập nhật từ khoá khi người dùng gõ vào ô search
  void onSearchChangged(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  // Tìm trạng thái
  List<NavDevicesModal> get filteredDeviceList {
    List<NavDevicesModal> temp = List.from(navDevicesList);
    if (selectedStatus == 1) {
      temp = temp.where((device) => device.isOnOff == true).toList();
    } else if (selectedStatus == 2) {
      temp = temp.where((device) => device.isOnOff == false).toList();
    }

    if (selectedOperating == 1) {
      temp = temp.where((device) => device.changgedStatus == true).toList();
    } else if (selectedOperating == 2) {
      temp = temp.where((device) => device.changgedStatus == false).toList();
    }
    if (selectedRoom != 0 && selectedRoom < NavRoomList.length) {
      final targetRoomName = NavRoomList[selectedRoom].static
          .trim()
          .toLowerCase();

      temp = temp.where((device) {
        final roomInDevice = device.textBody.trim().toLowerCase();
        return roomInDevice == targetRoomName;
      }).toList();
    }

    return temp;
  }

  List<NavDevicesModal> get findAllList {
    List<NavDevicesModal> tempt = navDevicesList;
    if (selectedStatus != 0 || selectedOperating != 0 || selectedRoom != 0) {
      _selectedStatus = 0;
      _selectedRoom = 0;
      _selectedOperating = 0;
      notifyListeners();
    }
    return tempt;
  }

  // thêm phần tử
  void addDevice({
    required IconData iconPath,
    required String textTile,
    required String textBody,
    required bool changgedStatus,
    required bool isOnOff,
  }) {
    navDevicesList.add(
      NavDevicesModal(
        iconData: iconPath,
        isOnOff: isOnOff,
        textTile: textTile,
        textBody: textBody,
        changgedStatus: changgedStatus,
      ),
    );
    notifyListeners();
  }

  //Connection Status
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

  // Operating Status
  final List<NavOperating> navOperatingList = [
    NavOperating(text: 'All', isOperating: true),
    NavOperating(text: 'On', isOperating: false),
    NavOperating(text: 'Off', isOperating: false),
  ];
  int _selectedOperating = 0;
  int get selectedOperating => _selectedOperating;

  void ChanggedOperating(int index) {
    if (selectedOperating == index) return;
    _selectedOperating = index;
    notifyListeners();
  }

  void ontapOperating(int index) {
    if (selectedOperating == index) return;
    _selectedOperating = index;
    notifyListeners();
  }

  //Room
  final List<NavConnectionstatus> NavRoomList = [
    NavConnectionstatus(static: 'All', isStatus: true),
    NavConnectionstatus(static: 'Living Room', isStatus: false),
    NavConnectionstatus(static: 'Kitchen', isStatus: false),
    NavConnectionstatus(static: 'BedRoom', isStatus: false),
    NavConnectionstatus(static: 'BathRoom', isStatus: false),
    NavConnectionstatus(static: 'Outdoor', isStatus: false),
  ];
  int _selectedRoom = 0;
  int get selectedRoom => _selectedRoom;

  void changgedRoom(int index) {
    if (selectedRoom == index) return;
    _selectedRoom = index;
  }

  void ontapRoom(int index) {
    if (selectedRoom == index) return;
    _selectedRoom = index;
    notifyListeners();
  }

  //bottomfilter
  int _slectedStatusfilter = 0;
  int get selectedStatusFilter => _slectedStatusfilter;
  void ontapButtomFilter(int index) {
    if (selectedStatusFilter == index) return;
    _slectedStatusfilter = index;
    notifyListeners();
  }
}
