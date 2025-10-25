import 'dart:io';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bisai_demo/pointer_widget.dart';
import 'package:bisai_demo/sencond_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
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
    return Scaffold(
      backgroundColor: Colors.black,
      // appBar: AppBar(title: Text('主页')),
      body: Center(
        child: Stack(
          children: [
            // 要注意BoxFit.cover
            Image.asset('assets/navigation.jpg'),

            // the first one
            Positioned(
              top: 180,
              left: 70,
              child: PointerWidget(
                onClick: () {
                  jump(0);
                },
              ),
            ),

            // the second one
            Positioned(
              top: 176,
              right: 66,
              child: PointerWidget(
                onClick: () {
                  jump(1);
                },
              ),
            ),

            // the third one
            Positioned(
              top: 266,
              right: 94,
              child: PointerWidget(
                onClick: () {
                  jump(2);
                },
              ),
            ),

            // the fourth one
            Positioned(
              top: 350,
              left: 70,
              child: PointerWidget(
                onClick: () {
                  jump(3);
                },
              ),
            ),

            // the five
            Positioned(
              bottom: 180,
              right: 118,
              child: PointerWidget(
                onClick: () {
                  jump(4);
                },
              ),
            ),
          ],
        ),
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
