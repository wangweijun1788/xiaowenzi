import 'dart:io';

import 'package:bisai_demo/pointer_widget.dart';
import 'package:bisai_demo/sencond_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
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
    // 单位是dp, 密度是
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    // 获取屏幕密度
    double density = MediaQuery.of(context).devicePixelRatio;
    // build screenWidth =392.72727272727275, screenHeight=872.7272727272727, density = 2.75
    // 按照你的手机来
    print('build screenWidth =$screenWidth, screenHeight=$screenHeight, density = $density');
    return Scaffold(
      backgroundColor: Colors.black,
      // appBar: AppBar(title: Text('主页')),
      body: Stack(
        children: [
          // 要注意BoxFit.cover
          Image.asset('assets/navigation.jpg', width: screenWidth, height: screenHeight, fit: BoxFit.cover,),

          _buildOverlay(context),

          Positioned(top: 260, left: 85, child: PointerWidget()),
        ],
      ),
    );
  }

  Widget _buildOverlay(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.only(top: 46, bottom: 0, left: 25, right: 25),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, // 每行3个
        childAspectRatio: 1, // 宽高比
      ),
      itemCount: 12,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            print('index = $index');
            jump(index);
          },
          child: Container(color: Colors.transparent),
        );
      },
    );

    /**/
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
