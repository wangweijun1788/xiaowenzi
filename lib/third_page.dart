import 'package:bisai_demo/viewpager_image.dart';
import 'package:bisai_demo/xy_player.dart';
import 'package:flutter/material.dart';

class ThirdPage extends StatelessWidget {
  final String imagePath;
  final int index;

  const ThirdPage({super.key, required this.imagePath, required this.index});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Stack(
          children: [
            Image.asset(
                imagePath
            ),

            Positioned(
              top: 46,
              left: 6,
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
              top: 136,
              child: SizedBox(
                width: 308,
                height: 174,
                child: Column(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            child: InkWell(
                              child: Container(color: Colors.transparent),
                              onTap: () {
                                jumpViewpage(context, index, 0);
                              },
                            ),
                          ),
                          Expanded(
                            child: InkWell(
                              child: Container(color: Colors.transparent),
                              onTap: () {
                                jumpViewpage(context, index, 1);
                              },
                            ),
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            child: InkWell(
                              child: Container(color: Colors.transparent),
                              onTap: () {
                                jumpViewpage(context, index, 2);
                              },
                            ),
                          ),
                          Expanded(
                            child: InkWell(
                              child: Container(color: Colors.transparent),
                              onTap: () {
                                jumpViewpage(context, index, 3);
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  //

  void jumpViewpage(BuildContext context, int index, int imageIndex) {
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
        builder: (context) => ViewpagerImage(images: images, imageIndex: imageIndex),
        // settings: RouteSettings(arguments: {'index': index}),
      ),
    );
  }
}
