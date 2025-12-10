import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class UserController extends GetxController{
  final storage = GetStorage();

  RxString name = "".obs;
  RxString email = "".obs;
  RxString password = "".obs;

  void signup(String n, String e, String p) {
    name.value = n;
    email.value = e;
    password.value = p;

    storage.write("name", n);
    storage.write("email", e);
    storage.write("password", p);

    Get.offAllNamed('/login');
  }

   bool login(String e, String p) {
    String? savedEmail = storage.read("email");
    String? savedPassword = storage.read("password");

    if (e == savedEmail && p == savedPassword) {
      return true;
    } else {
      return false;
    }
  }
} 