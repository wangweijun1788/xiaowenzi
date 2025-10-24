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
    final params = ModalRoute.of(context)!.settings.arguments as Map<String, int>;
    final result = params['index']! % images.length;
    print('index = ${params['index']}, result = $result');
    // 通过 MediaQuery 获取状态栏高度
    final double statusBarHeight = MediaQuery.of(context).padding.top;

    // XYAudioPlayer.playZhongJiangAudio();
    return Scaffold(
      // appBar: AppBar(title: Text('')),
      body: Column(
        children: [
          // 状态栏背景
          Container(color: Colors.orange, height: statusBarHeight, width: double.infinity,),
          Stack(
            children: [
              InkWell(
                onTap: () {
                  jumpViewpage(context);
                },
                child: Center(
                  child: Image.asset(
                    'assets/${images[result]}',
                    width: screenWidth,
                    height: screenHeight-statusBarHeight,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void jumpViewpage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ViewpagerImage(),
        // settings: RouteSettings(arguments: {'index': index}),
      ),
    );
  }
}
