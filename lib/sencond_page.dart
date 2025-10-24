import 'package:bisai_demo/xy_player.dart';
import 'package:flutter/material.dart';

class SencondPage extends StatelessWidget {
  const SencondPage({super.key});

  @override
  Widget build(BuildContext context) {
    final images = ['hand_drawn_map.jpg', 'travel_map.jpg', 'virtual_screen.jpg', 'virtual_screen2.jpg', 'virtual_screen3.jpg'];
    final params = ModalRoute.of(context)!.settings.arguments as Map<String, int>;
    final result = params['index']! % images.length;
    print('index = ${params['index']}, result = $result');
    // XYAudioPlayer.playZhongJiangAudio();
    return Scaffold(
      appBar: AppBar(title: Text('')),
      body: Stack(
        children: [
          Center(child: Image.asset('assets/${images[result]}')),
        ],
      ),
    );
  }
}
