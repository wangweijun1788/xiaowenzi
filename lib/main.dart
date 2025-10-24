import 'dart:io';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bisai_demo/pointer_widget.dart';
import 'package:bisai_demo/sencond_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // 设置背景透明的状态栏，时间, 电量依然存在
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent, // 透明
    statusBarIconBrightness: Brightness.light, // 状态栏图标为深色（适合浅色背景）
    statusBarBrightness: Brightness.light, // iOS 状态栏文字颜色
  ));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      minTextAdapt: true,
      designSize: const Size(412, 915),
      // 设计图的尺寸
      splitScreenMode: true,

      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
          home: child,
        );
      },
      child: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    // 通过 MediaQuery 获取状态栏高度
    final double statusBarHeight = MediaQuery.of(context).padding.top;
    // 单位是dp, 密度是
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    // 获取屏幕密度
    double density = MediaQuery.of(context).devicePixelRatio;
    // build screenWidth =392.72727272727275, screenHeight=872.7272727272727, density = 2.75
    // 按照你的手机来
    // print('build screenWidth =$screenWidth, screenHeight=$screenHeight, density = $density, statusBarHeight=$statusBarHeight');
    return Scaffold(
      backgroundColor: Colors.black,
      // appBar: AppBar(title: Text('主页')),
      body: Stack(
        children: [
          // 要注意BoxFit.cover
          Image.asset('assets/navigation.jpg', width: screenWidth, height: screenHeight, fit: BoxFit.cover),

          // the first one
          Positioned(
            top: 258.w,
            left: 94.w,
            child: PointerWidget(
              onClick: () {
                jump(0);
              },
            ),
          ),

          // the second one
          Positioned(
            top: 250.w,
            right: 88.w,
            child: PointerWidget(
              onClick: () {
                jump(1);
              },
            ),
          ),

          // the third one
          Positioned(
            top: 370.w,
            right: 136.w,
            child: PointerWidget(
              onClick: () {
                jump(2);
              },
            ),
          ),

          // the fourth one
          Positioned(
            top: 478.w,
            left: 96.w,
            child: PointerWidget(
              onClick: () {
                jump(3);
              },
            ),
          ),

          // the five
          Positioned(
            bottom: 236.w,
            right: 160.w,
            child: PointerWidget(
              onClick: () {
                jump(4);
              },
            ),
          ),
        ],
      ),
    );
  }

  void jump(int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SencondPage(),
        settings: RouteSettings(arguments: {'index': index}),
      ),
    );
  }
}
