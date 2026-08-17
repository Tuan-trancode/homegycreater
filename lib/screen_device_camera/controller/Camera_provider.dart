import 'package:flutter/material.dart';
import 'package:homegycreater/screen_device_camera/model/camera_model.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';

class CameraProvider extends ChangeNotifier {
  int _selected = 0;
  int get selected => _selected;
  void changed(int index) {
    _selected = index;
    notifyListeners();
  }

  late final String rtspUrl;
  late final Player _player;
  Player get player => _player;
  late final VideoController _controller;
  VideoController get controller => _controller;
  final List<CameraModel> navCamera = [
    CameraModel(
      id: '01 ',
      name: 'Camera02',
      rstUrl: 'rtsp://admin:admin@192.168.110.50/V_ENC_000',
      status: 1,
      room: 'Living room ',
    ),
  ];
  CameraProvider() {
    _player = Player();
    _controller = VideoController(_player);
    _player.open(Media(navCamera[0].rstUrl), play: true);
  }
  void stateVideo() {
    if (_player.state.playing) {
      _player.pause();
    } else {
      _player.play();
    }
    notifyListeners();
  }

  void rewind() {
    final position = _player.state.position;
    _player.seek(position - const Duration(seconds: 10));
  }

  void forward() {
    final position = _player.state.position;
    _player.seek(position + Duration(seconds: 10));
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }
}
