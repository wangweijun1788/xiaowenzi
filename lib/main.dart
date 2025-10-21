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
    final double contentHeight = 523;
    // width = 392
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: double.infinity,
          height: contentHeight,
          child: Stack(children: [Image.asset('assets/navigation_01.jpg'), _buildOverlay(context)]),
        ),
      ),
    );
  }

  Widget _buildOverlay(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.only(top: 46,bottom: 0, left: 25, right: 25),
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
