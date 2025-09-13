import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:getx_secion/controller/counter_controller.dart';

main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(home: TempPage());
  }
}

class CounterPage extends StatelessWidget {
  CounterPage({super.key});

  final controller = Get.put(CounterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Obx(() {
          return Text(controller.counter.value.toString());
        }),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          controller.increament();
        },
      ),
    );
  }
}

class TempPage extends StatelessWidget {
  TempPage({super.key});

  final contoller = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
  
    return Scaffold(
      appBar: AppBar(),

      body: Center(
        child: GetBuilder<ProductController>(
          builder: (controller) {
            if (controller.products.isEmpty) {
              return CircularProgressIndicator();
            } else {
              return ListView.builder(
                itemCount: controller.products.length,
                itemBuilder:
                    (context, index) =>
                        ListTile(title: Text(controller.products[index].title)),
              );
            }
          },
        ),
      ),
    );
  }
}
