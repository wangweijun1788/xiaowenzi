import 'package:bisai_demo/xy_player.dart';
import 'package:flutter/material.dart';

class SencondPage extends StatelessWidget {
  const SencondPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 单位是dp, 密度是
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    final images = [
      'zhiwei_role_list.jpg',
      'wufeng_role_list.jpg',
      'wenxiang_role_list.jpg',
      'lingyun_role_list.jpg',
      'guanzhi_role_list.jpg',
    ];
    final params = ModalRoute.of(context)!.settings.arguments as Map<String, int>;
    final result = params['index']! % images.length;
    print('index = ${params['index']}, result = $result');
    // XYAudioPlayer.playZhongJiangAudio();
    return Scaffold(
      // appBar: AppBar(title: Text('')),
      body: Column(
        children: [
          // Container(color: Colors.orange, height: 24, width: double.infinity,),
          Stack(
            children: [
              Center(
                child: Image.asset(
                  'assets/${images[result]}',
                  width: screenWidth,
                  height: screenHeight,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
