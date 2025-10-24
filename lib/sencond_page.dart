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
    // final result =  % images.length;
    // print('index = ${params['index']}, result = $result');
    // 通过 MediaQuery 获取状态栏高度
    final double statusBarHeight = MediaQuery.of(context).padding.top;

    // XYAudioPlayer.playZhongJiangAudio();
    return Scaffold(
      // appBar: AppBar(title: Text('')),
      body: Column(
        children: [
          // 状态栏背景
          Container(
            color: Colors.orange,
            height: statusBarHeight,
            width: double.infinity,
          ),
          Stack(
            children: [
              Image.asset(
                'assets/${images[index]}',
                width: screenWidth,
                height: screenHeight - statusBarHeight,
                fit: BoxFit.fill,
              ),

              // 回退
              Positioned(
                top: 195,
                left: 80,
                child: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(color: Colors.transparent, width: 60, height: 60),
                ),
              ),

              Positioned(
                top: 195,
                right: 80,
                child: InkWell(
                  onTap: () {
                    jumpThirdPage(context, index);
                  },
                  child: Container(color: Colors.transparent, width: 60, height: 60),
                ),
              ),
            ],
          ),
        ],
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
        builder: (context) => ThirdPage(imagePath: imagePath),
        // settings: RouteSettings(arguments: {'index': index}),
      ),
    );
  }

  void jumpViewpage(BuildContext context, int index) {
    List<String> images = [];
    switch (index) {
      case 0:
        images.addAll([
          'zhiwei_image_0.png',
          'zhiwei_image_1.png',
          'zhiwei_image_2.png',
          'zhiwei_image_3.png',
        ]);
        break;
      case 1:
        images.addAll([
          'wuheng_imag_0.png',
          'wuheng_imag_1.png',
          'wuheng_imag_2.png',
          'wuheng_imag_3.png',
        ]);
        break;
      case 2:
        images.addAll([
          'wenxiang_image_0.png',
          'wenxiang_image_1.png',
          'wenxiang_image_2.png',
          'wenxiang_image_3.png',
        ]);
        break;
      case 3:
        images.addAll([
          'lingyun_image_0.png',
          'lingyun_image_1.png',
          'lingyun_image_2.png',
          'lingyun_image_3.png',
        ]);
        break;
      case 4:
        images.addAll([
          'guanzhi_image_0.png',
          'guanzhi_image_1.png',
          'guanzhi_image_2.png',
          'guanzhi_image_3.png',
        ]);
        break;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ViewpagerImage(
          images: images,
        ),
        // settings: RouteSettings(arguments: {'index': index}),
      ),
    );
  }
}
