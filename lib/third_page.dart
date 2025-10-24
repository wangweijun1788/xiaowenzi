import 'package:bisai_demo/viewpager_image.dart';
import 'package:bisai_demo/xy_player.dart';
import 'package:flutter/material.dart';

class ThirdPage extends StatelessWidget {
  final String imagePath;

  const ThirdPage({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    // 单位是dp, 密度是
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    // final result =  % images.length;
    // print('index = ${params['index']}, result = $result');
    // 通过 MediaQuery 获取状态栏高度
    final double statusBarHeight = MediaQuery.of(context).padding.top;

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
                imagePath,
                width: screenWidth,
                height: screenHeight - statusBarHeight,
                fit: BoxFit.fill,
              ),

              Positioned(
                top: 65,
                left: 16,
                child: InkWell(
                  onTap: () {
                    Navigator.pop(context);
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
}
