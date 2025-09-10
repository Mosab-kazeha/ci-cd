import 'dart:io';

import 'package:animation_secion/model/chat_model.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  await Supabase.initialize(
    url: 'https://jrfxacblrydbetbtjqls.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImpyZnhhY2JscnlkYmV0YnRqcWxzIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTc1MTYzMTUsImV4cCI6MjA3MzA5MjMxNX0.qGC4_yBBPLuxdjAk7T0zSsmdBEAV5ue9eZCPk_jw0GY',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Chatpage());
  }
}

class Chatpage extends StatefulWidget {
  const Chatpage({super.key});

  @override
  State<Chatpage> createState() => _ChatpageState();
}

class _ChatpageState extends State<Chatpage> {
  late TextEditingController message;

  @override
  void initState() {
    message = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: StreamBuilder(
          stream: Supabase.instance.client.from('chat').select().asStream(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              List<ChatModel> chats = List.generate(
                snapshot.data!.length,
                (index) => ChatModel.fromMap(snapshot.data![index]),
              );
              return Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: chats.length,
                      itemBuilder:
                          (context, index) =>
                              !chats[index].is_me
                                  ? Align(
                                    alignment: Alignment.centerLeft,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.red,
                                        borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(20),
                                          bottomRight: Radius.circular(20),
                                          topLeft: Radius.circular(20),
                                        ),
                                      ),
                                      width: 100,
                                      height: 50,
                                      child: Center(
                                        child: Text(
                                          chats[index].message,
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      ),
                                    ),
                                  )
                                  : Align(
                                    alignment: Alignment.centerRight,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.green,
                                        borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(20),
                                          bottomRight: Radius.circular(20),
                                          topLeft: Radius.circular(20),
                                        ),
                                      ),
                                      width: 100,
                                      height: 50,
                                      child: Center(
                                        child: Text(
                                          chats[index].message,
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      ),
                                    ),
                                  ),
                    ),
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextField(
                            controller: message,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () async {
                          await Supabase.instance.client.from('chat').insert({
                            "message": message.text,
                            "is_me": true,
                          });
                        },
                        icon: Icon(Icons.send),
                      ),
                    ],
                  ),
                ],
              );
            } else if (snapshot.hasError) {
              return Text(snapshot.error.toString());
            } else {
              return CircularProgressIndicator();
            }
          },
        ), 
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          FilePickerResult? result = await FilePicker.platform.pickFiles();

          if (result != null) {
            File file = File(result.files.single.path!);
            Supabase.instance.client.storage
                .from('image')
                .upload(file.path, file);
          } else {
            // User canceled the picker
          }
        },
      ),
    );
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
