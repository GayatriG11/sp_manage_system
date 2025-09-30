import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sp_manage_system/API/Apis/api_response.dart';
import 'package:sp_manage_system/API/Repo/auth_repo.dart';
import 'package:sp_manage_system/API/Response%20Model/login_response_model.dart';
import 'package:sp_manage_system/API/Response%20Model/register_response_model.dart';
import 'package:sp_manage_system/API/Service/base_service.dart';
import 'package:sp_manage_system/Screen/Constant/shared_prefs.dart';
import 'package:sp_manage_system/Screen/Utils/app_layout.dart';
import 'package:sp_manage_system/Screen/Utils/extension.dart';
import 'package:sp_manage_system/Screen/View/Auth%20Screen/oneSignal_service.dart';
import 'package:sp_manage_system/home_screen.dart';

class AuthController extends GetxController {
  final loginEmailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final mobileNOController = TextEditingController();
  final userTypeController = TextEditingController();
  final passWordController = TextEditingController();

  String selectType = 'Select Type';
  bool isVisible = false;
  bool isResVisible = false;

  ApiResponse _loginApiResponse =
      ApiResponse.initial(message: 'Initialization');
  ApiResponse get loginApiResponse => _loginApiResponse;

  void changeUserType(String value) {
    selectType = value;
    update();
  }

  void isObSecure() {
    isVisible = !isVisible;
    update();
  }

  void resIsObSecure() {
    isResVisible = !isResVisible;
    update();
  }

  Future<void> userLogin({String? screen}) async {
    hideKeyBoard(Get.overlayContext!);

    if (screen == "change_password") {
      if (preferences.getString(SharedPreference.userName)?.isEmpty ?? true) {
        errorSnackBar("आवश्यक माहिती", 'कृपया लॉगिन तपशील भरा');
        return;
      } else if (preferences
              .getString(SharedPreference.userPassword)
              ?.isEmpty ??
          true) {
        errorSnackBar("आवश्यक माहिती", 'कृपया पासवर्ड भरा');
        return;
      } else {
        _loginApiResponse = ApiResponse.loading(message: 'लोड होत आहे...');
        update();

        try {
          // Get OneSignal Player ID
          String? playerId = await OneSignalService().getPlayerId();
          log('OneSignal Player ID for login: $playerId');

          Map<String, dynamic> body = {
            "db": ApiRouts.databaseName,
            "login": preferences.getString(SharedPreference.userName),
            "password": preferences.getString(SharedPreference.userPassword),
            "player_id": playerId ?? "", // Send player_id to backend
            "device_type": "android",
            "app_version": "1.0.0",
          };

          log('Login body with Player ID: $body');

          LoginResponseModel response = await AuthRepo().loginRepo(body: body);
          _loginApiResponse = ApiResponse.complete(response);
          log('Login response: $response');

          if (response.uid != null) {
            preferences.putString(
                SharedPreference.userLoginData, jsonEncode(response));
            preferences.putString(
                SharedPreference.userId, response.uid.toString());
            preferences.putString(
                SharedPreference.userType, response.userType ?? "");
            preferences.putString(
                SharedPreference.userName, response.username ?? '');
          } else {
            errorSnackBar(
                "लॉगिन अयशस्वी", 'कृपया योग्य वापरकर्तानाव आणि पासवर्ड टाका');
            preferences.logOut();
          }
        } catch (e) {
          _loginApiResponse = ApiResponse.error(message: e.toString());
          if (e.toString().contains("No Internet access")) {
            errorSnackBar("लॉगिन अयशस्वी", "कृपया इंटरनेट सुरू करा!");
          }
          preferences.logOut();
          log("Login API Error: $e");
        }

        update();
        return;
      }
    }

    // Default login flow
    if (loginEmailController.text.isEmpty && passwordController.text.isEmpty) {
      errorSnackBar("आवश्यक माहिती", 'कृपया लॉगिन तपशील भरा');
    } else if (loginEmailController.text.isEmpty) {
      errorSnackBar("आवश्यक माहिती", 'कृपया ई-मेल पत्ता भरा');
    } else if (passwordController.text.isEmpty) {
      errorSnackBar("आवश्यक माहिती", 'कृपया पासवर्ड भरा');
    } else {
      _loginApiResponse = ApiResponse.loading(message: 'लोड होत आहे...');
      update();

      try {
        // Get OneSignal Player ID
        String? playerId = await OneSignalService().getPlayerId();
        log('OneSignal Player ID for login: $playerId');

        Map<String, dynamic> body = {
          "db": ApiRouts.databaseName,
          "login": loginEmailController.text.trim(),
          "password": passwordController.text.trim(),
          "player_id": playerId ?? "", // Send player_id to backend
          "device_type": "android",
          "app_version": "1.0.0",
        };

        log('Login body with Player ID: $body');

        LoginResponseModel response = await AuthRepo().loginRepo(body: body);
        _loginApiResponse = ApiResponse.complete(response);

        log('Login response: $response');

        if (response.uid != null) {
          preferences.putString(SharedPreference.isLogin, "true");
          preferences.putBool(
              SharedPreference.isAdmin, response.isAdmin ?? false);
          preferences.putString(
              SharedPreference.userLoginData, jsonEncode(response));
          preferences.putString(
              SharedPreference.userId, response.uid.toString());
          preferences.putString(
              SharedPreference.userType, response.userType ?? "");
          preferences.putString(
              SharedPreference.userPassword, passwordController.text.trim());
          preferences.putString(
              SharedPreference.userName, response.username ?? '');
          preferences.putBool(SharedPreference.del_activity_users,
              response.del_activity_users ?? false);

          String userType = response.userType ?? "";

          if (userType == 'pi_officer' ||
              userType == 'sp_officer' ||
              userType == 'officer' ||
              userType == 'admin') {
            Get.offAll(() => HomeScreen(userType: userType));
          } else {
            errorSnackBar("लॉगिन अयशस्वी", 'वापरकर्ता प्रकार ओळखला गेला नाही');
          }

          Future.delayed(const Duration(milliseconds: 500)).then((_) =>
              successSnackBar("यशस्वी", 'स्वागत आहे, लॉगिन यशस्वी झाले'));
        } else {
          errorSnackBar(
              "लॉगिन अयशस्वी", 'कृपया योग्य वापरकर्तानाव आणि पासवर्ड टाका');
        }
      } catch (e) {
        _loginApiResponse = ApiResponse.error(message: e.toString());
        if (e.toString().contains("No Internet access")) {
          errorSnackBar("लॉगिन अयशस्वी", "कृपया इंटरनेट सुरू करा!");
        }
        log("Login API Error: $e");
      }

      update();
    }
  }

  ApiResponse _signupApiResponse =
      ApiResponse.initial(message: 'Initialization');

  ApiResponse get signupApiResponse => _signupApiResponse;

  Future<SignupResponseModel?> userSignup(SignupRequestModel data) async {
    hideKeyBoard(Get.overlayContext!);

    if (data.name.isEmpty || data.email.isEmpty || data.password.isEmpty) {
      errorSnackBar("आवश्यक माहिती", 'कृपया सर्व फील्ड भरा');
      return null;
    } else {
      _signupApiResponse = ApiResponse.loading(message: 'नोंदणी सुरू आहे...');
      update();

      try {
        // Get OneSignal Player ID for signup if needed
        String? playerId = await OneSignalService().getPlayerId();

        Map<String, dynamic> body = {
          "name": data.name.trim(),
          "email": data.email.trim(),
          "password": data.password.trim(),
          "citizen": data.citizen,
          "officer": data.officer,
          "admin": data.admin,
          "player_id": playerId ?? "", // Send player_id for signup too
          "device_type": "android",
          "app_version": "1.0.0",
        };

        log('Signup body with Player ID: $body');

        SignupResponseModel response = await AuthRepo().signupRepo(body: body);
        _signupApiResponse = ApiResponse.complete(response);

        return response;
      } catch (e) {
        _signupApiResponse = ApiResponse.error(message: e.toString());
        log("Signup API Error: $e");
        return null;
      } finally {
        update();
      }
    }
  }
}













// import 'dart:convert';
// import 'dart:developer';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:sp_manage_system/API/Apis/api_response.dart';
// import 'package:sp_manage_system/API/Repo/auth_repo.dart';
// import 'package:sp_manage_system/API/Response%20Model/login_response_model.dart';
// import 'package:sp_manage_system/API/Response%20Model/register_response_model.dart';
// import 'package:sp_manage_system/API/Service/base_service.dart';
// import 'package:sp_manage_system/Screen/Constant/shared_prefs.dart';
// import 'package:sp_manage_system/Screen/Utils/app_layout.dart';
// import 'package:sp_manage_system/Screen/Utils/extension.dart';
// import 'package:sp_manage_system/Screen/View/Auth%20Screen/oneSignal_service.dart';
// import 'package:sp_manage_system/home_screen.dart';

// class AuthController extends GetxController {
//   final OneSignalService _oneSignalService = OneSignalService();
  
//   final loginEmailController = TextEditingController();
//   final passwordController = TextEditingController();
//   final nameController = TextEditingController();
//   final emailController = TextEditingController();
//   final mobileNOController = TextEditingController();
//   final userTypeController = TextEditingController();
//   final passWordController = TextEditingController();

//   String selectType = 'Select Type';
//   bool isVisible = false;
//   bool isResVisible = false;

//   ApiResponse _loginApiResponse = ApiResponse.initial(message: 'Initialization');
//   ApiResponse get loginApiResponse => _loginApiResponse;

//   @override
//   void onInit() {
//     super.onInit();
//     // Initialize OneSignal when controller is created
//     _oneSignalService.initOneSignal();
//   }

//   void changeUserType(String value) {
//     selectType = value;
//     update();
//   }

//   void isObSecure() {
//     isVisible = !isVisible;
//     update();
//   }

//   void resIsObSecure() {
//     isResVisible = !isResVisible;
//     update();
//   }

//   Future<void> userLogin({String? screen}) async {
//     hideKeyBoard(Get.overlayContext!);

//     if (screen == "change_password") {
//       if (preferences.getString(SharedPreference.userName)?.isEmpty ?? true) {
//         errorSnackBar("आवश्यक माहिती", 'कृपया लॉगिन तपशील भरा');
//         return;
//       } else if (preferences.getString(SharedPreference.userPassword)?.isEmpty ?? true) {
//         errorSnackBar("आवश्यक माहिती", 'कृपया पासवर्ड भरा');
//         return;
//       } else {
//         await _performLogin(
//           login: preferences.getString(SharedPreference.userName)!,
//           password: preferences.getString(SharedPreference.userPassword)!,
//           isChangePassword: true,
//         );
//       }
//     } else {
//       // Default login flow
//       if (loginEmailController.text.isEmpty && passwordController.text.isEmpty) {
//         errorSnackBar("आवश्यक माहिती", 'कृपया लॉगिन तपशील भरा');
//       } else if (loginEmailController.text.isEmpty) {
//         errorSnackBar("आवश्यक माहिती", 'कृपया ई-मेल पत्ता भरा');
//       } else if (passwordController.text.isEmpty) {
//         errorSnackBar("आवश्यक माहिती", 'कृपया पासवर्ड भरा');
//       } else {
//         await _performLogin(
//           login: loginEmailController.text.trim(),
//           password: passwordController.text.trim(),
//         );
//       }
//     }
//   }

//   Future<void> _performLogin({
//     required String login,
//     required String password,
//     bool isChangePassword = false,
//   }) async {
//     _loginApiResponse = ApiResponse.loading(message: 'लोड होत आहे...');
//     update();

//     try {
//       // Get playerId from OneSignal with retry mechanism
//       String? playerId = await _oneSignalService.getPlayerId(retries: 5);
      
//       if (playerId == null) {
//         debugPrint("⚠️ Player ID is null, trying to initialize OneSignal again...");
//         await _oneSignalService.initOneSignal();
//         await Future.delayed(const Duration(seconds: 2));
//         playerId = await _oneSignalService.getPlayerId();
//       }

//       debugPrint("📲 Player ID for login: $playerId");

//       // Prepare login body with player_id
//       Map<String, dynamic> body = {
//         "db": ApiRouts.databaseName,
//         "login": login,
//         "password": password,
//         "player_id": playerId ?? "", // Send empty string if null
//         "device_type": "android", // You can make this dynamic if needed
//       };

//       log('Login Request Body: $body');

//       // Call login API through your existing AuthRepo
//       LoginResponseModel response = await AuthRepo().loginRepo(body: body);
//       _loginApiResponse = ApiResponse.complete(response);

//       log('Login Response: $response');

//       if (response.uid != null) {
//         await _handleSuccessfulLogin(response, login, password, isChangePassword);
//       } else {
//         _handleFailedLogin(isChangePassword);
//       }
//     } catch (e) {
//       _loginApiResponse = ApiResponse.error(message: e.toString());
//       log("Login Error: $e");
      
//       if (e.toString().contains("No Internet access") || e.toString().contains("SocketException")) {
//         errorSnackBar("लॉगिन अयशस्वी", "कृपया इंटरनेट सुरू करा!");
//       } else if (e.toString().contains("Timeout")) {
//         errorSnackBar("लॉगिन अयशस्वी", "सर्व्हर संपर्कात अयशस्वी, कृपया पुन्हा प्रयत्न करा");
//       } else {
//         errorSnackBar("लॉगिन अयशस्वी", "काहीतरी चूक झाली, कृपया पुन्हा प्रयत्न करा");
//       }
      
//       if (!isChangePassword) {
//         await preferences.logOut();
//       }
//     }

//     update();
//   }

//   Future<void> _handleSuccessfulLogin(
//     LoginResponseModel response,
//     String login,
//     String password,
//     bool isChangePassword,
//   ) async {
//     // Save user data to shared preferences
//     await preferences.putString(SharedPreference.isLogin, "true");
//     await preferences.putBool(SharedPreference.isAdmin, response.isAdmin ?? false);
//     await preferences.putString(SharedPreference.userLoginData, jsonEncode(response));
//     await preferences.putString(SharedPreference.userId, response.uid.toString());
//     await preferences.putString(SharedPreference.userType, response.userType ?? "");
//     await preferences.putString(SharedPreference.userPassword, password);
//     await preferences.putString(SharedPreference.userName, response.username ?? '');
//     await preferences.putBool(
//       SharedPreference.del_activity_users,
//       response.del_activity_users ?? false,
//     );

//     // Save session ID if available
//     if (response.session != null && response.session!.sid != null) {
//       await preferences.putString(SharedPreference.sessionId, response.session!.sid!);
//     }

//     // Save playerId to shared preferences for future use
//     String? playerId = _oneSignalService.playerId;
//     if (playerId != null) {
//       await preferences.putString(SharedPreference.playerId, playerId);
//       debugPrint("💾 Player ID saved to shared preferences: $playerId");
//     }

//     String userType = response.userType ?? "";

//     // Navigate based on user type
//     if (userType == 'pi_officer' || userType == 'sp_officer' || userType == 'officer' || userType == 'admin') {
//       if (!isChangePassword) {
//         Get.offAll(() => HomeScreen(userType: userType));
//       }
//       Future.delayed(const Duration(milliseconds: 500)).then(
//         (_) => successSnackBar("यशस्वी", 'स्वागत आहे, लॉगिन यशस्वी झाले'),
//       );
//     } else {
//       errorSnackBar("लॉगिन अयशस्वी", 'वापरकर्ता प्रकार ओळखला गेला नाही');
//       if (!isChangePassword) {
//         await preferences.logOut();
//       }
//     }
//   }

//   void _handleFailedLogin(bool isChangePassword) {
//     errorSnackBar("लॉगिन अयशस्वी", 'कृपया योग्य वापरकर्तानाव आणि पासवर्ड टाका');
//     if (!isChangePassword) {
//       preferences.logOut();
//     }
//   }

//   ApiResponse _signupApiResponse = ApiResponse.initial(message: 'Initialization');
//   ApiResponse get signupApiResponse => _signupApiResponse;

//   Future<SignupResponseModel?> userSignup(SignupRequestModel data) async {
//     hideKeyBoard(Get.overlayContext!);

//     if (data.name.isEmpty || data.email.isEmpty || data.password.isEmpty) {
//       errorSnackBar("आवश्यक माहिती", 'कृपया सर्व फील्ड भरा');
//       return null;
//     } else {
//       _signupApiResponse = ApiResponse.loading(message: 'नोंदणी सुरू आहे...');
//       update();

//       try {
//         Map<String, dynamic> body = {
//           "name": data.name.trim(),
//           "email": data.email.trim(),
//           "password": data.password.trim(),
//           "citizen": data.citizen,
//           "officer": data.officer,
//           "admin": data.admin,
//         };

//         log('Signup body: $body');

//         SignupResponseModel response = await AuthRepo().signupRepo(body: body);
//         _signupApiResponse = ApiResponse.complete(response);

//         return response;
//       } catch (e) {
//         _signupApiResponse = ApiResponse.error(message: e.toString());
//         log("Signup Error: $e");
//         return null;
//       } finally {
//         update();
//       }
//     }
//   }

//   // Method to get current player ID (for debugging or other uses)
//   String? getCurrentPlayerId() {
//     return _oneSignalService.playerId ?? preferences.getString(SharedPreference.playerId);
//   }
// }











// import 'dart:convert';
// import 'dart:developer';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:sp_manage_system/API/Apis/api_response.dart';
// import 'package:sp_manage_system/API/Repo/auth_repo.dart';
// import 'package:sp_manage_system/API/Response%20Model/login_response_model.dart';
// import 'package:sp_manage_system/API/Response%20Model/register_response_model.dart';
// import 'package:sp_manage_system/API/Service/base_service.dart';
// import 'package:sp_manage_system/Screen/Constant/shared_prefs.dart';
// import 'package:sp_manage_system/Screen/Utils/app_layout.dart';
// import 'package:sp_manage_system/Screen/Utils/extension.dart';
// import 'package:sp_manage_system/Screen/View/Auth%20Screen/oneSignal_service.dart';
// import 'package:sp_manage_system/home_screen.dart';

// class AuthController extends GetxController {
//   final loginEmailController = TextEditingController();
//   final passwordController = TextEditingController();
//   final nameController = TextEditingController();
//   final emailController = TextEditingController();
//   final mobileNOController = TextEditingController();
//   final userTypeController = TextEditingController();
//   final passWordController = TextEditingController();

//   String selectType = 'Select Type';
//   bool isVisible = false;
//   bool isResVisible = false;

//   ApiResponse _loginApiResponse =
//       ApiResponse.initial(message: 'Initialization');
//   ApiResponse get loginApiResponse => _loginApiResponse;

//   void changeUserType(String value) {
//     selectType = value;
//     update();
//   }

//   void isObSecure() {
//     isVisible = !isVisible;
//     update();
//   }

//   void resIsObSecure() {
//     isResVisible = !isResVisible;
//     update();
//   }

//   // Future<void> userLogin({String? screen}) async {
//   //   hideKeyBoard(Get.overlayContext!);

//   //   if (screen == "change_password") {
//   //     if (preferences.getString(SharedPreference.userName)?.isEmpty ?? true) {
//   //       errorSnackBar("आवश्यक माहिती", 'कृपया लॉगिन तपशील भरा');
//   //       return;
//   //     } else if (preferences
//   //             .getString(SharedPreference.userPassword)
//   //             ?.isEmpty ??
//   //         true) {
//   //       errorSnackBar("आवश्यक माहिती", 'कृपया पासवर्ड भरा');
//   //       return;
//   //     } else {
//   //       _loginApiResponse = ApiResponse.loading(message: 'लोड होत आहे...');
//   //       update();

//   //       try {
//   //         Map<String, dynamic> body = {
//   //           "db": ApiRouts.databaseName,
//   //           "login": preferences.getString(SharedPreference.userName),
//   //           "password": preferences.getString(SharedPreference.userPassword),
//   //         };

//   //         log('body==========>>>>>> $body');

//   //         LoginResponseModel response = await AuthRepo().loginRepo(body: body);
//   //         _loginApiResponse = ApiResponse.complete(response);
//   //         log('response==========>>>>>> $response');

//   //         if (response.uid != null) {
//   //           preferences.putString(
//   //               SharedPreference.userLoginData, jsonEncode(response));
//   //           preferences.putString(
//   //               SharedPreference.userId, response.uid.toString());
//   //           preferences.putString(
//   //               SharedPreference.userType, response.userType ?? "");
//   //           preferences.putString(
//   //               SharedPreference.userName, response.username ?? '');
//   //         } else {
//   //           errorSnackBar(
//   //               "लॉगिन अयशस्वी", 'कृपया योग्य वापरकर्तानाव आणि पासवर्ड टाका');
//   //           preferences.logOut();
//   //         }
//   //       } catch (e) {
//   //         _loginApiResponse = ApiResponse.error(message: e.toString());
//   //         if (e.toString().contains("No Internet access")) {
//   //           errorSnackBar("लॉगिन अयशस्वी", "कृपया इंटरनेट सुरू करा!");
//   //         }
//   //         preferences.logOut();
//   //         log("_loginApiResponse=ERROR=>$e");
//   //       }

//   //       update();
//   //       return;
//   //     }
//   //   }

//   //   // Default login flow
//   //   if (loginEmailController.text.isEmpty && passwordController.text.isEmpty) {
//   //     errorSnackBar("आवश्यक माहिती", 'कृपया लॉगिन तपशील भरा');
//   //   } else if (loginEmailController.text.isEmpty) {
//   //     errorSnackBar("आवश्यक माहिती", 'कृपया ई-मेल पत्ता भरा');
//   //   } else if (passwordController.text.isEmpty) {
//   //     errorSnackBar("आवश्यक माहिती", 'कृपया पासवर्ड भरा');
//   //   } else {
//   //     _loginApiResponse = ApiResponse.loading(message: 'लोड होत आहे...');
//   //     update();

//   //     try {
//   //       Map<String, dynamic> body = {
//   //         "db": ApiRouts.databaseName,
//   //         "login": loginEmailController.text.trim(),
//   //         "password": passwordController.text.trim(),
//   //       };

//   //       log('body==========>>>>>> $body');

//   //       LoginResponseModel response = await AuthRepo().loginRepo(body: body);
//   //       _loginApiResponse = ApiResponse.complete(response);

//   //       log('response==========>>>>>> $response');

//   //       if (response.uid != null) {
//   //         preferences.putString(SharedPreference.isLogin, "true");
//   //         preferences.putBool(
//   //             SharedPreference.isAdmin, response.isAdmin ?? false);
//   //         preferences.putString(
//   //             SharedPreference.userLoginData, jsonEncode(response));
//   //         preferences.putString(
//   //             SharedPreference.userId, response.uid.toString());
//   //         preferences.putString(
//   //             SharedPreference.userType, response.userType ?? "");
//   //         preferences.putString(
//   //             SharedPreference.userPassword, passwordController.text.trim());
//   //         preferences.putString(
//   //             SharedPreference.userName, response.username ?? '');
//   //         preferences.putBool(SharedPreference.del_activity_users,
//   //             response.del_activity_users ?? false);

//   //         String userType = response.userType ?? "";

//   //         if (userType == 'pi_officer' ||
//   //             userType == 'sp_officer' ||
//   //             userType == 'officer' ||
//   //             userType == 'admin') {
//   //           Get.offAll(() => HomeScreen(userType: userType));
//   //         } else {
//   //           errorSnackBar("लॉगिन अयशस्वी", 'वापरकर्ता प्रकार ओळखला गेला नाही');
//   //         }

//   //         Future.delayed(const Duration(milliseconds: 500)).then((_) =>
//   //             successSnackBar("यशस्वी", 'स्वागत आहे, लॉगिन यशस्वी झाले'));
//   //       } else {
//   //         errorSnackBar(
//   //             "लॉगिन अयशस्वी", 'कृपया योग्य वापरकर्तानाव आणि पासवर्ड टाका');
//   //       }
//   //     } catch (e) {
//   //       _loginApiResponse = ApiResponse.error(message: e.toString());
//   //       if (e.toString().contains("No Internet access")) {
//   //         errorSnackBar("लॉगिन अयशस्वी", "कृपया इंटरनेट सुरू करा!");
//   //       }
//   //       log("_loginApiResponse=ERROR=>$e");
//   //     }

//   //     update();
//   //   }
//   // }
//   Future<void> userLogin() async {
//     hideKeyBoard(Get.overlayContext!);

//     if (loginEmailController.text.isEmpty || passwordController.text.isEmpty) {
//       errorSnackBar("आवश्यक माहिती", "कृपया लॉगिन तपशील भरा");
//       return;
//     }

//     try {
//       // ✅ Get OneSignal Player ID
//       String? playerId = await OneSignalService().getPlayerId();
//       log("📲 Player ID: $playerId");

//       // Prepare login body
//       Map<String, dynamic> body = {
//         "db": ApiRouts.databaseName,
//         "login": loginEmailController.text.trim(),
//         "password": passwordController.text.trim(),
//         "player_id": playerId ?? "",
//       };

//       log('Login Body: $body');

//       LoginResponseModel response = await AuthRepo().loginRepo(body: body);
//       if (response.uid != null) {
//         // Save login details in shared preferences
//         preferences.putString(SharedPreference.isLogin, "true");
//         preferences.putString(SharedPreference.userId, response.uid.toString());
//         preferences.putString(SharedPreference.userType, response.userType ?? "");
//         preferences.putString(SharedPreference.userName, response.username ?? "");
//         preferences.putString(SharedPreference.userPassword, passwordController.text.trim());

//         // Navigate to HomeScreen based on user type
//         String userType = response.userType ?? "";
//         Get.offAll(() => HomeScreen(userType: userType));

//         Future.delayed(const Duration(milliseconds: 500)).then(
//             (_) => successSnackBar("यशस्वी", "स्वागत आहे, लॉगिन यशस्वी झाले"));
//       } else {
//         errorSnackBar("लॉगिन अयशस्वी", "कृपया योग्य वापरकर्तानाव आणि पासवर्ड टाका");
//       }
//     } catch (e) {
//       log("Login Error: $e");
//       errorSnackBar("लॉगिन अयशस्वी", "काहीतरी चूक झाली: $e");
//     }
//   }

//   ApiResponse _signupApiResponse =
//       ApiResponse.initial(message: 'Initialization');

//   ApiResponse get signupApiResponse => _signupApiResponse;

//   Future<SignupResponseModel?> userSignup(SignupRequestModel data) async {
//     hideKeyBoard(Get.overlayContext!);

//     if (data.name.isEmpty || data.email.isEmpty || data.password.isEmpty) {
//       errorSnackBar("आवश्यक माहिती", 'कृपया सर्व फील्ड भरा');
//       return null;
//     } else {
//       _signupApiResponse = ApiResponse.loading(message: 'नोंदणी सुरू आहे...');
//       update();

//       try {
//         Map<String, dynamic> body = {
//           "name": data.name.trim(),
//           "email": data.email.trim(),
//           "password": data.password.trim(),
//           "citizen": data.citizen,
//           "officer": data.officer,
//           "admin": data.admin,
//         };

//         log('Signup body==========>>>>>> $body');

//         SignupResponseModel response = await AuthRepo().signupRepo(body: body);
//         _signupApiResponse = ApiResponse.complete(response);

//         return response;
//       } catch (e) {
//         _signupApiResponse = ApiResponse.error(message: e.toString());
//         log("_signupApiResponse=ERROR=>$e");
//         return null;
//       } finally {
//         update();
//       }
//     }
//   }
// }

