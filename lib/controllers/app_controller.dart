import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/hall_model.dart';

class AppController extends GetxController {
  var isAdmin = false.obs;
  var isDarkMode = false.obs;
  var discount = 0.0.obs;
  var couponController = TextEditingController();
  var halls = <Hall>[
    Hall(
      name: "Dubai Botek",
      image: "assets/images/image.png",
      rating: 4.5,
      price: 500.0,
    ),
    Hall(
      name: "Riyadh Tower",
      image: "assets/images/image.png",
      rating: 4.0,
      price: 700.0,
    ),
    Hall(
      name: "Palace of Dreams",
      image: "assets/images/image.png",
      rating: 4.8,
      price: 1200.0,
    ),
    Hall(
      name: "Golden Hall",
      image: "assets/images/image.png",
      rating: 3.9,
      price: 450.0,
    ),
    Hall(
      name: "Royal Suite",
      image: "assets/images/image.png",
      rating: 4.2,
      price: 900.0,
    ),
    Hall(
      name: "Sky View Event",
      image: "assets/images/image.png",
      rating: 4.7,
      price: 1500.0,
    ),
  ].obs;
  // var halls = <Hall>[
  //   Hall(name: "Dubai Botek", image: "assets/1.jpg", rating: 4.5, price: 500.0),
  //   Hall(
  //     name: "Riyadh Tower",
  //     image: "assets/2.jpg",
  //     rating: 4.0,
  //     price: 700.0,
  //   ),
  // ].obs;

  @override
  void onInit() {
    super.onInit();
    var box = Hive.box('settings');
    isDarkMode.value = box.get('isDark', defaultValue: false);
  }

  void login(String user, String pass) {
    if (user == "admin" && pass == "123456789") {
      isAdmin.value = true;
      Get.offAllNamed('/home');
    } else {
      Get.snackbar(
        "Error",
        "بيانات غير صحيحة",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  void applyCoupon() {
    String code = couponController.text;
    if (code == "123") {
      discount.value = 0.30;
      Get.snackbar("نجاح", "تم تطبيق خصم 30%");
    } else if (code == "123B") {
      discount.value = 0.20;
      Get.snackbar("نجاح", "تم تطبيق خصم 20%");
    } else if (code == "1234") {
      discount.value = 0.10;
      Get.snackbar("نجاح", "تم تطبيق خصم 10%");
    } else {
      discount.value = 0.0;
      Get.snackbar("خطأ", "كوبون غير صالح", backgroundColor: Colors.orange);
    }
  }
  // void login(String user, String pass) {
  //   if (user == "admin" && pass == "123456789") {
  //     isAdmin.value = true;
  //     Get.offAllNamed('/home');
  //   } else {
  //     Get.snackbar("Error", "بيانات غير صحيحة",
  //       snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
  //   }
  // }

  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    Get.changeTheme(isDarkMode.value ? ThemeData.dark() : ThemeData.light());

    var box = Hive.box('settings');
    box.put('isDark', isDarkMode.value);
  }

  void toggleBooking(int index) {
    if (!isAdmin.value) {
      Get.snackbar("تنبيه", "يجب تسجيل الدخول أولاً للحجز");
      Get.toNamed('/login');
      return;
    }

    halls[index].isBooked = !halls[index].isBooked;
    halls.refresh();
  }

  double get totalPrice {
    double total = halls
        .where((h) => h.isBooked)
        .fold(0, (sum, item) => sum + item.price);
    return total - (total * discount.value);
  }

  // void applyCoupon() {
  //   String code = couponController.text;
  //   if (code == "123") {
  //     discount.value = 0.30;
  //     Get.snackbar("نجاح", "تم تطبيق خصم 30%");
  //   } else if (code == "123B") {
  //     discount.value = 0.20;
  //     Get.snackbar("نجاح", "تم تطبيق خصم 20%");
  //   } else if (code == "1234") {
  //     discount.value = 0.10;
  //     Get.snackbar("نجاح", "تم تطبيق خصم 10%");
  //   } else {
  //     discount.value = 0.0;
  //     Get.snackbar("خطأ", "كوبون غير صالح", backgroundColor: Colors.orange);
  //   }
  // }
}
