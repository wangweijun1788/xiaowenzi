import 'dart:io';

import 'package:bisai_demo/sencond_page.dart';
import 'package:bisai_demo/third_page.dart';
import 'package:flutter/material.dart';

import 'package:window_size/window_size.dart';

void main() {
  // pc 窗口默认大小(包括顶部栏)
  final double width = 745;
  final double height = 630 + 28;

  // final double width = 800;
  // final double height = 600;

  WidgetsFlutterBinding.ensureInitialized();

  if (Platform.isMacOS || Platform.isWindows) {
    print('do ...');
    final minSize = Size(width, height);
    final maxSize = Size(width, height);

    // 设置窗口标题和固定大小
    setWindowTitle('演示');
    setWindowMinSize(minSize);
    setWindowMaxSize(maxSize);

    // 可选：设置窗口初始位置和大小
    setWindowFrame(Rect.fromLTWH(100, 100, width, height));
  }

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
    final double contentHeight = 523;
    final double contentWidth = 392;
    // width = 392
    return Scaffold(
      // appBar: AppBar(title: Text('主页')),
      body: Center(
        child: SizedBox(
          width: contentWidth,
          height: contentHeight,
          child: Stack(children: [Image.asset('assets/navigation_01.jpg'), _buildOverlay(context)]),
        ),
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
        builder: (context) => ThirdPage(),
        settings: RouteSettings(arguments: {'index': index}),
      ),
    );
  }
}
