import 'package:bisai_demo/pointer_widget.dart';
import 'package:bisai_demo/xy_player.dart';
import 'package:flutter/material.dart';

class SencondPage extends StatelessWidget {
  const SencondPage({super.key});

  @override
  Widget build(BuildContext context) {
    final images = ['hand_drawn_map.jpg', 'travel_map.jpg', 'virtual_screen.jpg', 'virtual_screen2.jpg', 'virtual_screen3.jpg'];
    final params = ModalRoute.of(context)!.settings.arguments as Map<String, int>;
    final result = params['index']! % images.length;
    XYAudioPlayer.playZhongJiangAudio();
    return Scaffold(
      appBar: AppBar(title: Text('')),
      body: Stack(
        children: [
          Center(child: Image.asset('assets/${images[result]}')),

          Align(child: PointerWidget(),)

          // Positioned(left: 0, right: 0, top: 0, bottom: 0, child: PointerWidget()),
        ],
      ),
    );
  }
}
