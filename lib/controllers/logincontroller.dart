import 'package:get/get.dart';

class Logincontroller extends GetxController {
  // Using Rx types to satisfy strict inference
  RxString username = "".obs;
  RxString password = "".obs;
  RxBool passwordVisible = false.obs;

  // FIXED: Added 'String' return type
  String login(String user, String pass) {
    username.value = user;
    password.value = pass;

    if (username.value == "admin" && password.value == "12345") {
      return "true";
    } else {
      return "false";
    }
  }

  // FIXED: Added 'void' because this function doesn't return anything
  void togglePassword() {
    passwordVisible.value = !passwordVisible.value;
  }
}
