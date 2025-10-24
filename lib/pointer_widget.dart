import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PointerWidget extends StatefulWidget {
  final void Function()? onClick;
  const PointerWidget({super.key, this.onClick});

  @override
  State<PointerWidget> createState() => _PointerWidgetState();
}

class _PointerWidgetState extends State<PointerWidget> with SingleTickerProviderStateMixin{
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    // 动画控制器：周期为2秒，不断往复
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);

    // 平滑的上下浮动曲线
    _animation = Tween<double>(begin: 0, end: -10).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }


  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _animation.value),
          child: child,
        );
      },
      child: InkWell(
        onTap: widget.onClick,
        child: Image.asset(
          'assets/indicator.jpg', // 你自己的本地图片路径
          width: 30.w,
          height: 45.w,
        ),
      ),
    );
  }
}
