import 'package:bisai_demo/image_util.dart';
import 'package:flutter/material.dart';

class ViewpagerImage extends StatefulWidget {
  final List<String> images;
  final int imageIndex;

  ViewpagerImage({super.key, required this.images, required this.imageIndex});

  @override
  State<ViewpagerImage> createState() => _ViewpagerImageState();
}

class _ViewpagerImageState extends State<ViewpagerImage> {
  late PageController _pageController;

  int pageIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.imageIndex);
    pageIndex = widget.imageIndex;
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent, // 可改成你想要的颜色
        elevation: 0,
        iconTheme: const IconThemeData(
          color: Colors.white, // 返回按钮白色
        ),
      ),
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: widget.images.length,
            onPageChanged: (index) {
              pageIndex = index;
            },
            itemBuilder: (context, pageIndex) {
              return Image.asset('assets/${widget.images[pageIndex]}');
            },
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: InkWell(
              child: Image.asset(
                'assets/left_arrow.png',
                width: 41.5,
                height: 41,
              ),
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
              child: Image.asset(
                'assets/right_arrow.png',
                width: 41.5,
                height: 41,
              ),
              onTap: () {
                if (_pageController.hasClients) {
                  if (pageIndex < widget.images.length - 1) {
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

          //
          Positioned(
            bottom: 100, // 距离底部 30
            left: 0,
            right: 0,
            child: Center(
              child: InkWell(
                child: Image.asset(
                  'assets/download_button.png',
                  width: 60,
                  height: 60,
                ),
                onTap: () {
                  /*saveAssetImageToGallery(
                    context,
                    'assets/${widget.images[pageIndex]}',
                  );*/

                  saveAssetImageToGallery(context, 'assets/${widget.images[pageIndex]}');
                },
              ), // 替换为你自己的组件
            ),
          ),
        ],
      ),
    );
  }
}
