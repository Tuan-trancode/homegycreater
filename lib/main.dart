import 'package:flutter/material.dart';
import 'package:homegycreater/screen_device_camera/controller/Camera_provider.dart';
import 'package:homegycreater/screen_device_device/controller/myhome_provider.dart';
import 'package:homegycreater/view/myhome.dart';
import 'package:media_kit/media_kit.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  MediaKit.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MyhomeProvider()),
        ChangeNotifierProvider(create: (_) => CameraProvider()),
      ],

      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Myhome());
  }
}
