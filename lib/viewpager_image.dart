import 'package:flutter/material.dart';

class ViewpagerImage extends StatefulWidget {
  ViewpagerImage({super.key});

  @override
  State<ViewpagerImage> createState() => _ViewpagerImageState();
}

class _ViewpagerImageState extends State<ViewpagerImage> {
  final images = ['zhiwei_image_0.png', 'zhiwei_image_1.png', 'zhiwei_image_2.png', 'zhiwei_image_3.png'];

  final PageController _pageController = PageController();

  int pageIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: images.length,
            onPageChanged: (index) {
              pageIndex = index;
            },
            itemBuilder: (context, pageIndex) {
              return Image.asset('assets/${images[pageIndex]}');
            },
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: InkWell(
              child: Image.asset('assets/left_arrow.png', width: 41.5, height: 41),
              onTap: () {
                if (_pageController.hasClients) {
                  if (pageIndex > 0) {
                    pageIndex = pageIndex - 1;
                    _pageController.animateToPage(
                      pageIndex,
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    );
                  }

                }
              },
            ),
          ),


          Align(
            alignment: Alignment.centerRight,
            child: InkWell(
              child: Image.asset('assets/right_arrow.png', width: 41.5, height: 41),
              onTap: () {
                if (_pageController.hasClients) {
                  if (pageIndex < images.length-1) {
                    pageIndex = pageIndex + 1;
                    _pageController.animateToPage(
                      pageIndex,
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    );
                  }
                }
              },
            ),
          ),
        ],
      ),
    );
  }



}
