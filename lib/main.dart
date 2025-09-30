import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sp_manage_system/Screen/Constant/shared_prefs.dart';
import 'package:sp_manage_system/Screen/View/Auth%20Screen/oneSignal_service.dart';
import 'package:sp_manage_system/Screen/View/Auth%20Screen/splash_screen.dart';
import 'package:sp_manage_system/Screen/Constant/app_color.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Shared Preferences
  await preferences.init();
  
  // Initialize OneSignal
  await OneSignalService().initOneSignal();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'SP Management System',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: false,
        colorScheme: ColorScheme.fromSeed(seedColor: appColor),
      ),
      home: const SplashScreen(),
    );
  }
}












// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:sp_manage_system/Screen/Constant/shared_prefs.dart';
// import 'package:sp_manage_system/Screen/View/Auth%20Screen/login_screen.dart';
// import 'package:sp_manage_system/Screen/View/Auth%20Screen/oneSignal_service.dart';
// import 'package:sp_manage_system/Screen/View/Auth%20Screen/splash_screen.dart';
// import 'package:sp_manage_system/home_screen.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:sp_manage_system/Screen/Constant/app_color.dart';
// import 'package:sp_manage_system/Screen/Constant/responsive.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
  
//   // Initialize SharedPreferences
//   await preferences.init();
  
//   // Initialize OneSignal before running the app
//   await OneSignalService().initOneSignal();
  
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       title: 'SP Management System',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         useMaterial3: false,
//         colorScheme: ColorScheme.fromSeed(seedColor: appColor),
//       ),
//       home: const SplashScreen(), 
//     );
//   }
// }












// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:sp_manage_system/Screen/Constant/shared_prefs.dart';
// import 'package:sp_manage_system/Screen/View/Auth%20Screen/oneSignal_service.dart';
// import 'package:sp_manage_system/Screen/View/Auth%20Screen/splash_screen.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
  
//   // Initialize SharedPreferences
//   await preferences.init();

//   // Initialize OneSignal
//   await OneSignalService().initOneSignal();

//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       title: 'SP Management System',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         useMaterial3: false,
//       ),
//       home: const SplashScreen(),
//     );
//   }
// }




















// import 'package:flutter/material.dart';//-----------------------------------------------------------
// import 'package:get/get.dart';
// import 'package:sp_manage_system/Screen/Constant/shared_prefs.dart';
// import 'package:sp_manage_system/Screen/View/Auth%20Screen/login_screen.dart';
// import 'package:sp_manage_system/Screen/View/Auth%20Screen/oneSignal_service.dart';
// import 'package:sp_manage_system/Screen/View/Auth%20Screen/splash_screen.dart';
// import 'package:sp_manage_system/home_screen.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:sp_manage_system/Screen/Constant/app_color.dart';
// import 'package:sp_manage_system/Screen/Constant/responsive.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   // Initialize OneSignal before running the app
//   await OneSignalService().initOneSignal();
//   await preferences.init();
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       title: 'SP Management System',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         useMaterial3: false,
//         colorScheme: ColorScheme.fromSeed(seedColor: appColor),
//       ),
//       home: const SplashScreen(), 
//     );
//   }
// }






















// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:onesignal_flutter/onesignal_flutter.dart';
// import 'package:sp_manage_system/Screen/Constant/shared_prefs.dart';
// import 'package:sp_manage_system/Screen/View/Auth%20Screen/splash_screen.dart';
// import 'package:sp_manage_system/Screen/Constant/app_color.dart';
// import 'package:sp_manage_system/Screen/View/NotificationScreen/notification_screen.dart';

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await preferences.init();

//   runApp(const MyApp());

//   // ✅ Initialize OneSignal
//   OneSignal.Debug.setLogLevel(OSLogLevel.verbose);
//   OneSignal.initialize("9a0ef996-9ab2-43ec-a810-e76a3ddce364");
//   OneSignal.Notifications.requestPermission(true);

// //   OneSignal.Notifications.addClickListener((event) {
// //   print("🔔 Notification clicked: ${event.notification.jsonRepresentation()}");

// //   // Navigate to NotificationScreen
// //   Get.to(() => NotificationScreen(callerDashboard: "sp"));
// //   Get.to(() => NotificationScreen(callerDashboard: "pi"));
// // });


  
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       title: 'SP Management System',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         useMaterial3: false,
//         colorScheme: ColorScheme.fromSeed(seedColor: appColor),
//       ),
//       home: const SplashScreen(),
//     );
//   }
// }











