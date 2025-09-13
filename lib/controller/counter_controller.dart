import 'package:get/get.dart';
import 'package:getx_secion/main.dart';
import 'package:getx_secion/model/product_model.dart';

// ? Oberver
class CounterController extends GetxController {
  RxInt counter = 2.obs;

  increament() {
    counter.value++;
    if (counter.value > 5) {
      Get.showSnackbar(GetSnackBar(message: "Hello World From GetX"));
    }
    if (counter.value > 9) {
      Get.to(() => TempPage());
    }
  }
}

class ProductController extends GetxController {
  List<ProductModel> products = [];

  @override
  void onInit() {
    getAllProduct();
    super.onInit();
  }

  getAllProduct() async {
    Response response = await GetConnect().get(
      "https://jsonplaceholder.typicode.com/todos",
    );
    if (response.isOk) {
      for (var i = 0; i < response.body.length; i++) {
        products.add(ProductModel.fromMap(response.body[i]));
      }
      update();
    } else {
      Get.snackbar("Error", "Sorry there is no internet");
    }
  }
}
