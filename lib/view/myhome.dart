import 'package:flutter/material.dart';
import 'package:homegycreater/screen_device_device/controller/myhome_provider.dart';
import 'package:homegycreater/screen_device_device/view/customBodyDevices.dart';

import 'package:homegycreater/view/widgets/customBottomNav.dart';
import 'package:homegycreater/view/widgets/custumAppBar.dart';
import 'package:provider/provider.dart';

class Myhome extends StatelessWidget {
  const Myhome({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MyhomeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: provider.showAppbar ? CustumAppbar() : null,
          body: _buildBodyContextmain(provider.selected),
          bottomNavigationBar: Custombottomnav(),
        );
      },
    );
  }

  Widget _buildBodyContextmain(int selected) {
    switch (selected) {
      case 0:
        return Center(child: Text('Tuan tran'));
      case 1:
        return const Custombodydevices();
      case 2:
        return Center(child: Image.asset('assets/images/bao_lam.png'));
      case 3:
        return Center(child: Text('The anh'));
      case 4:
        return Center(child: Text('Ngoc linh'));
      default:
        return SizedBox.shrink();
    }
  }
}
