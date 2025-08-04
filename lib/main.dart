import 'package:flutter/cupertino.dart';
import 'package:widget_zoom/widget_zoom.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text('Zoom Widget')),
      child: Center(
        child: WidgetZoom(
          heroAnimationTag: 'myZoomTag',
          minScaleEmbeddedView: 2.0,
          maxScaleEmbeddedView: 5.0,
          minScaleFullscreen: 2.0,
          maxScaleFullscreen: 4.0,
          fullScreenDoubleTapZoomScale: 4.0,
          closeFullScreenImageOnDispose: false,

          zoomWidget: Image.network(
            'https://www.investopedia.com/thmb/T2DdeU_VWQIq2kX-fqCZa8qTUFU=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/Sample-Final-blue-6d294ab8024a4cdca8050cc58ab20c42.jpg',
            width: 150,
            height: 150,
          ),
        ),
      ),
    );
  }
}
