import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => MyApp(), // Wrap your app
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      home: AdaptiveScreen(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    MediaQuery.sizeOf(context).width;

    return Scaffold(
      body: Center(
        child: OrientationBuilder(
          builder: (context, Orientation orientation) {
            if (orientation == Orientation.portrait) {
              return Column(
                children: [
                  Flexible(
                    fit: FlexFit.tight,
                    flex: 4,
                    child: Container(
                      width: size.width * 0.5,
                      height: size.height * 0.5,
                      color: Colors.amber,
                      child: Text("${orientation}"),
                    ),
                  ),
                  Flexible(
                    fit: FlexFit.tight,
                    flex: 1,
                    child: Container(
                      width: size.width * 0.5,
                      height: size.height * 0.5,
                      color: Colors.amberAccent,
                      child: Text("${MediaQuery.of(context).size.width}"),
                    ),
                  ),
                  Spacer(flex: 5),
                  AspectRatio(
                    aspectRatio: 16 / 8,
                    child: Container(
                      width: size.width * 0.5,
                      height: size.height * 0.5,
                      color: Colors.amberAccent,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Spacer(),
                          Text("${MediaQuery.of(context).size.width}"),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            } else {
              return FlutterLogo();
            }
          },
        ),
      ),
    );
  }
}

class AdaptiveScreen extends StatelessWidget {
  const AdaptiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, BoxConstraints constraints) {
          if (constraints.maxWidth < 500) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Spacer(flex: 1),
                  CircleAvatar(radius: size.width * 0.2),
                  Text("name"),
                  Spacer(flex: 2),
                  Container(
                    width: size.width,
                    height: size.height * 0.6,
                    color: Colors.teal,
                  ),
                ],
              ),
            );
          } else if (constraints.maxWidth > 500 && constraints.maxWidth < 700) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Spacer(flex: 1),
                  CircleAvatar(radius: size.width * 0.2),
                  Text("name"),
                  Spacer(flex: 2),
                  Container(
                    alignment: Alignment(0, 0),
                    width: size.width,
                    height: size.height * 0.6,
                    color: Colors.teal,
                    child: ListView.builder(
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.all(size.width * 0.009),
                          child: Center(child: Text("user number $index")),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          } else {
            return FlutterLogo();
          }
        },
      ),
    );
  }
}
