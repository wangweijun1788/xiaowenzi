import 'package:flutter/material.dart';

class ViewpagerImage extends StatelessWidget {
  final images = ['zhiwei_image_0.png', 'zhiwei_image_1.png', 'zhiwei_image_2.png', 'zhiwei_image_3.png'];

  ViewpagerImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        PageView.builder(
          itemCount: images.length,
          onPageChanged: (index) {},
          itemBuilder: (context, pageIndex) {
            return Image.asset('assets/${images[pageIndex]}');
          },
        ),
        Positioned(top: 0, bottom: 0, child: Image.asset('assets/left_arrow.png', width: 41.5, height: 41)),
        Positioned(top: 0, bottom: 0, right: 0, child: Image.asset('assets/right_arrow.png', width: 41.5, height: 41)),
      ],
    );
  }
}
