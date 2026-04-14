
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class UserController extends GetxController {
  final box = GetStorage();

  var username = ''.obs;
  var email = ''.obs;

  @override
  void onInit() {
    super.onInit();

    username.value = box.read('username') ?? 'Guest';
    email.value = 'example@email.com';
  }

  void updateUser(String newUsername, String newEmail) {
    username.value = newUsername;
    email.value = newEmail;

    box.write('username', newUsername);
  }
}


