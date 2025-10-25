import 'package:bisai_demo/third_page.dart';
import 'package:bisai_demo/viewpager_image.dart';
import 'package:bisai_demo/xy_player.dart';
import 'package:flutter/material.dart';

class SencondPage extends StatelessWidget {
  const SencondPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 单位是dp, 密度是
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    print('screenWidth = $screenWidth, screenHeight=$screenHeight');
    final images = [
      'zhiwei_role_list.jpg',
      'wufeng_role_list.jpg',
      'wenxiang_role_list.jpg',
      'lingyun_role_list.jpg',
      'guanzhi_role_list.jpg',
    ];
    final params =
        ModalRoute.of(context)!.settings.arguments as Map<String, int>;
    final index = params['index']!;
    

    // XYAudioPlayer.playZhongJiangAudio();
    return Scaffold(
      // appBar: AppBar(title: Text('')),
      backgroundColor: Colors.black,
      body: Center(
        child: Stack(
          children: [
            Image.asset(
                'assets/${images[index]}'
            ),

             // 回退
              Positioned(
                top: 150,
                left: 50,
                child: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    color: Colors.transparent,
                    width: 60,
                    height: 60,
                  ),
                ),
              ),

              Positioned(
                top: 150,
                right: 50,
                child: InkWell(
                  onTap: () {
                    jumpThirdPage(context, index);
                  },
                  child: Container(
                    color: Colors.transparent,
                    width: 60,
                    height: 60,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void jumpThirdPage(context, index) {
    String imagePath = '';
    switch (index) {
      case 0:
        imagePath = 'assets/zhiwei_content.jpg';
        break;
      case 1:
        imagePath = 'assets/wufeng_content.jpg';
        break;
      case 2:
        imagePath = 'assets/wenxiang_content.jpg';
        break;
      case 3:
        imagePath = 'assets/lingyun_content.jpg';
        break;
      case 4:
        imagePath = 'assets/guanzhi_content.jpg';
        break;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ThirdPage(imagePath: imagePath, index: index),
        // settings: RouteSettings(arguments: {'index': index}),
      ),
    );
  }
}
