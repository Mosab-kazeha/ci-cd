import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: ExplicitAnimationScreen());
  }
}

// ignore: must_be_immutable
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Color color = Colors.teal;
  double size = 50;
  double sizeBorder = 20;
  double opacity = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Hero(
        tag: "hero",
        child: AnimatedOpacity(
          opacity: opacity,
          duration: Duration(seconds: 1),
          child: AnimatedContainer(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(sizeBorder * 0.2),
            ),
            duration: Duration(seconds: 1),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: "FAB",
        onPressed: () {
          print(color);
          setState(() {});
          size = size + 30;
          opacity = 1;
          sizeBorder = sizeBorder + 100;
          color = Colors.black;
          // Navigator.push(
          //   context,
          //   MaterialPageRoute(builder: (context) => ImplicitAinmationPage()),
          // );
        },
      ),
    );
  }
}

// ignore: must_be_immutable
class ImplicitAinmationPage extends StatelessWidget {
  ImplicitAinmationPage({super.key});

  Tween<double> size = Tween(begin: 50, end: 100);
  ColorTween color = ColorTween(begin: Colors.teal, end: Colors.amber);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Hero(
              tag: "hero",
              child: TweenAnimationBuilder(
                builder: (context, val, child) {
                  return Container(
                    width: 100,
                    height: 100,
                    color: val,
                    child: child,
                  );
                },
                curve: Curves.bounceOut,
                tween: color,
                duration: Duration(seconds: 1),
                child: Text('animated complet'),
              ),
            ),
            FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomePage()),
                );
              },
              heroTag: "FAB",
            ),
          ],
        ),
      ),
    );
  }
}

class ExplicitAnimationScreen extends StatefulWidget {
  const ExplicitAnimationScreen({super.key});

  @override
  State<ExplicitAnimationScreen> createState() =>
      _ExplicitAnimationScreenState();
}

class _ExplicitAnimationScreenState extends State<ExplicitAnimationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> iconSize;
  late Animation<Color?> iconColor;

  @override
  void initState() {
    animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );

    iconSize = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: 30, end: 100), weight: 1),
      TweenSequenceItem(tween: Tween<double>(begin: 100, end: 10), weight: 6),
      TweenSequenceItem(tween: Tween<double>(begin: 10, end: 200), weight: 1),
      TweenSequenceItem(tween: Tween<double>(begin: 200, end: 100), weight: 1),
    ]).animate(animationController);

    iconColor = ColorTween(
      begin: Colors.grey,
      end: Colors.red,
    ).animate(animationController);

    // animationController.addStatusListener((state) {
    //   state.isCompleted
    //       ? animationController.reverse()
    //       : animationController.forward();
    //   print(iconColor.value);
    //   print(state);
    // });

    super.initState();
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AnimatedBuilder(
          animation: animationController,
          builder: (context, _) {
            return InkWell(
              onTap: () {
                animationController.isCompleted
                    ? animationController.reverse()
                    : animationController.forward();
              },
              child: Icon(
                animationController.isCompleted
                    ? Icons.favorite_border_outlined
                    : Icons.favorite,
                size: iconSize.value,
                color: iconColor.value,
              ),
            );
          },
        ),
      ),
    );
  }
}
