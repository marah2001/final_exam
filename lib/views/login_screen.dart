// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../controllers/app_controller.dart';

// class LoginScreen extends StatelessWidget {
//   // استدعاء الكنترولر المسؤول عن الحالة
//   final AppController controller = Get.find();

//   // معرفات حقول الإدخال
//   final TextEditingController userController = TextEditingController();
//   final TextEditingController passController = TextEditingController();

//   LoginScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 80.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 "HI, SIGNIN!", // نص الترحيب المطلوب [cite: 33]
//                 style: TextStyle(
//                   fontSize: 28,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.blue,
//                 ),
//               ),
//               const SizedBox(height: 40),

//               // حقل اسم المستخدم
//               TextField(
//                 controller: userController,
//                 decoration: InputDecoration(
//                   labelText: "User Name", // [cite: 17]
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   prefixIcon: const Icon(Icons.person),
//                 ),
//               ),
//               const SizedBox(height: 20),

//               // حقل كلمة المرور
//               TextField(
//                 controller: passController,
//                 obscureText: true,
//                 decoration: InputDecoration(
//                   labelText: "Password", // [cite: 17]
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   prefixIcon: const Icon(Icons.lock),
//                 ),
//               ),
//               const SizedBox(height: 10),

//               // نسيت كلمة المرور [cite: 41]
//               Align(
//                 alignment: Alignment.centerRight,
//                 child: TextButton(
//                   onPressed: () {},
//                   child: const Text(
//                     "Forgot Password?",
//                     style: TextStyle(color: Colors.grey),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 20),

//               // زر تسجيل الدخول [cite: 43]
//               SizedBox(
//                 width: double.infinity,
//                 height: 50,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blue,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                   onPressed: () {
//                     // تنفيذ منطق التحقق المخزن في Hive/Controller [cite: 36, 37]
//                     controller.login(userController.text, passController.text);
//                   },
//                   child: const Text(
//                     "LOGIN",
//                     style: TextStyle(color: Colors.white, fontSize: 18),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 20),

//               // خيار التخطي (Skip) [cite: 38]
//               Center(
//                 child: TextButton(
//                   onPressed: () {
//                     controller.isAdmin.value =
//                         false; // لا يسمح له بالعمليات داخل التطبيق [cite: 46]
//                     Get.toNamed('/home');
//                   },
//                   child: const Text(
//                     "Skip and Get Start Now →", // [cite: 44]
//                     style: TextStyle(
//                       color: Colors.blue,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 50),
//               // خيار عضو جديد [cite: 42]
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Text("New Member? "),
//                   GestureDetector(
//                     onTap: () {},
//                     child: const Text(
//                       "SIGN UP",
//                       style: TextStyle(
//                         color: Colors.blue,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controller.dart';

class LoginScreen extends StatelessWidget {
  final AppController controller = Get.find();

  final TextEditingController userController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  LoginScreen({super.key});

  static const Color primaryColor = Color(0xFF4A3AFF);
  static const Color secondaryColor = Color(0xFFC0A06D);
  static const Color bgColor = Color(0xFFF7F7F7);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 280,
              width: double.infinity,
              padding: const EdgeInsets.only(top: 60),
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.grid_view_rounded,
                      size: 50,
                      color: secondaryColor,
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    "Test App",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const Text(
                    "for events management",
                    style: TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                ],
              ),
            ),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Test App",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: secondaryColor,
                    ),
                  ),
                  const Text(
                    "HI, SIGNIN!",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 30),

                  TextField(
                    controller: userController,
                    decoration: InputDecoration(
                      hintText: "User Name (admin)",
                      filled: true,
                      fillColor: bgColor,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: const Icon(
                        Icons.person_outline,
                        color: secondaryColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),

                  TextField(
                    controller: passController,
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: "Password (123456789)",
                      filled: true,
                      fillColor: bgColor,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: const Icon(
                        Icons.lock_outline,
                        color: secondaryColor,
                      ),
                      suffixIcon: const Icon(
                        Icons.visibility_off_outlined,
                        color: secondaryColor,
                      ),
                    ),
                  ),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: const Text(
                        "Forgot Password?",
                        style: TextStyle(color: Colors.black54),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),

                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 5,
                      ),
                      onPressed: () {
                        controller.login(
                          userController.text,
                          passController.text,
                        );
                      },
                      child: const Text(
                        "LOGIN",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),

                  Center(
                    child: GestureDetector(
                      onTap: () {
                        controller.isAdmin.value = false;
                        Get.toNamed('/home');
                      },
                      child: const Text(
                        "Get Start Now →",
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("New Member? "),
                      GestureDetector(
                        onTap: () {},
                        child: const Text(
                          "SIGN UP",
                          style: TextStyle(
                            color: secondaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
