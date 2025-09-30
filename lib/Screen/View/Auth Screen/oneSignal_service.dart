import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:flutter/foundation.dart';

class OneSignalService {
  static final OneSignalService _instance = OneSignalService._internal();
  factory OneSignalService() => _instance;
  OneSignalService._internal();

  static const String _appId = "6b0ada3a-1709-41de-b400-1ea65a035c08";
  String? _playerId;
  bool _initialized = false;

  /// Initialize OneSignal
  Future<void> initOneSignal() async {
    if (_initialized) return;
    
    try {
      // Enable verbose logging for debug
      //OneSignal.Debug.setLogLevel(OSLogLevel.verbose, OSLogLevel.none);
      OneSignal.Debug.setLogLevel(OSLogLevel.verbose);

      // Initialize SDK
      OneSignal.initialize(_appId);

      // Request permission for notifications
      final permission = await OneSignal.Notifications.requestPermission(true);
      if (!permission) {
        debugPrint('Notification permission denied');
        return;
      }

      // Get current device state and player ID
      final deviceState = await OneSignal.User.pushSubscription;
      _playerId = deviceState.id;
      debugPrint("Initial OneSignal Player ID: $_playerId");

      // Listen for player ID changes
      OneSignal.User.pushSubscription.addObserver((state) {
        _playerId = state.current.id;
        debugPrint("OneSignal Player ID Updated: $_playerId");
      });

      // Set up notification listeners
      _setupNotificationListeners();
      
      _initialized = true;
      debugPrint("OneSignal initialized successfully");
    } catch (e) {
      debugPrint('OneSignal initialization error: $e');
    }
  }

  /// Set up notification listeners
  void _setupNotificationListeners() {
    // Notification click listener
    OneSignal.Notifications.addClickListener((event) {
      debugPrint('Notification clicked: ${event.notification.notificationId}');
      debugPrint('Title: ${event.notification.title}');
      debugPrint('Body: ${event.notification.body}');
    });

    // Foreground notification display listener
    OneSignal.Notifications.addForegroundWillDisplayListener((event) {
      debugPrint('Notification will display: ${event.notification.jsonRepresentation()}');
    });

    // In-app message click listener
    OneSignal.InAppMessages.addClickListener((event) {
      debugPrint("In-app message clicked: ${event.message}");
    });
  }

  /// Get Player ID with retry mechanism
  Future<String?> getPlayerId({int retries = 3}) async {
    if (!_initialized) {
      await initOneSignal();
    }

    // If playerId is still null, wait and retry
    int attempts = 0;
    while (_playerId == null && attempts < retries) {
      await Future.delayed(const Duration(seconds: 1));
      attempts++;
      debugPrint('Waiting for Player ID (attempt $attempts)');
    }

    return _playerId;
  }

  /// Get current Player ID (cached)
  String? get playerId => _playerId;
}














// import 'package:onesignal_flutter/onesignal_flutter.dart';
// import 'package:flutter/foundation.dart';

// class OneSignalService {
//   static final OneSignalService _instance = OneSignalService._internal();
//   factory OneSignalService() => _instance;
//   OneSignalService._internal();

//   String? _playerId;
//   bool _initialized = false;

//   /// Initialize OneSignal
//   Future<void> initOneSignal() async {
//     if (_initialized) return;
    
//     try {
//       // Set verbose logging for debugging
//       await OneSignal.Debug.setLogLevel(OSLogLevel.verbose);
      
//       // Initialize OneSignal with your App ID
//       OneSignal.initialize("6b0ada3a-1709-41de-b400-1ea65a035c08");
      
//       // Request notification permission
//       final permission = await OneSignal.Notifications.requestPermission(true);
//       debugPrint('Notification permission granted: $permission');
      
//       if (!permission) {
//         debugPrint('Notification permission denied');
//         // Continue anyway, as we still want to get playerId
//       }
      
//       // Get initial device state
//       final deviceState = await OneSignal.User.pushSubscription;
//       _playerId = deviceState.id;
//       debugPrint("🎯 Initial OneSignal Player ID: $_playerId");
      
//       // Listen for player ID changes
//       OneSignal.User.pushSubscription.addObserver((state) {
//         final newPlayerId = state.current.id;
//         if (newPlayerId != null && newPlayerId != _playerId) {
//           _playerId = newPlayerId;
//           debugPrint('🔄 Player ID updated: $_playerId');
//         }
//       });
      
//       // Set up notification listeners
//       _setupNotificationListeners();
      
//       _initialized = true;
//       debugPrint('✅ OneSignal initialized successfully');
//     } catch (e) {
//       debugPrint('❌ OneSignal initialization error: $e');
//       _initialized = false;
//     }
//   }

//   /// Set up notification listeners
//   void _setupNotificationListeners() {
//     // Notification click listener
//     OneSignal.Notifications.addClickListener((event) {
//       debugPrint('🔔 Notification clicked:');
//       debugPrint('   ID: ${event.notification.notificationId}');
//       debugPrint('   Title: ${event.notification.title}');
//       debugPrint('   Body: ${event.notification.body}');
//       debugPrint('   Additional data: ${event.notification.additionalData}');
//     });

//     // Notification will display listener (foreground)
//     OneSignal.Notifications.addForegroundWillDisplayListener((event) {
//       debugPrint('📱 Notification will display in foreground:');
//       debugPrint('   ${event.notification.jsonRepresentation()}');
      
//       // You can prevent the notification from showing by:
//       // event.preventDefault();
//       // event.notification.display(); // to display it later
//     });

//     // Notification permission change listener
//     OneSignal.Notifications.addPermissionObserver((state) {
//       debugPrint('🔔 Notification permission changed: ${state}');
//     });

//     // Subscription state change listener
//     OneSignal.User.pushSubscription.addObserver((state) {
//       debugPrint('📱 Push subscription state changed:');
//       debugPrint('   Player ID: ${state.current.id}');
//       debugPrint('   Token: ${state.current.token}');
//       //debugPrint('   Is subscribed: ${!state.current.optedOut}');
//     });
//   }

//   /// Get Player ID with retry mechanism
//   Future<String?> getPlayerId({int retries = 3, int delaySeconds = 1}) async {
//     if (!_initialized) {
//       debugPrint('🔄 OneSignal not initialized, initializing now...');
//       await initOneSignal();
//     }
    
//     // If we already have playerId, return it
//     if (_playerId != null) {
//       return _playerId;
//     }
    
//     // Retry mechanism for getting playerId
//     int attempts = 0;
//     while (_playerId == null && attempts < retries) {
//       debugPrint('⏳ Waiting for Player ID (attempt ${attempts + 1}/$retries)...');
//       await Future.delayed(Duration(seconds: delaySeconds));
      
//       // Try to get current device state again
//       try {
//         final deviceState = await OneSignal.User.pushSubscription;
//         _playerId = deviceState.id;
        
//         if (_playerId != null) {
//           debugPrint('✅ Player ID retrieved after ${attempts + 1} attempts: $_playerId');
//           break;
//         }
//       } catch (e) {
//         debugPrint('❌ Error getting Player ID on attempt ${attempts + 1}: $e');
//       }
      
//       attempts++;
//     }
    
//     if (_playerId == null) {
//       debugPrint('⚠️ Could not retrieve Player ID after $retries attempts');
//     }
    
//     return _playerId;
//   }

//   /// Get Player ID directly (synchronous)
//   String? get playerId => _playerId;

//   /// Check if OneSignal is initialized
//   bool get isInitialized => _initialized;

//   /// Send test notification (for debugging)
//   Future<void> sendTestNotification() async {
//     try {
//       await OneSignal.Notifications.requestPermission(true);
//       debugPrint('Test notification permission requested');
//     } catch (e) {
//       debugPrint('Error sending test notification: $e');
//     }
//   }
// }












// import 'package:onesignal_flutter/onesignal_flutter.dart';
// import 'package:flutter/foundation.dart';

// class OneSignalService {
//   static final OneSignalService _instance = OneSignalService._internal();
//   factory OneSignalService() => _instance;
//   OneSignalService._internal();

//   String? _playerId;
//   bool _initialized = false;

//   /// Initialize OneSignal
//   Future<void> initOneSignal() async {
//     if (_initialized) return;
    
//     try {
//       // Set OneSignal App ID
//       await OneSignal.Debug.setLogLevel(OSLogLevel.verbose);
      
//       // Initialize OneSignal
//       OneSignal.initialize("9a0ef996-9ab2-43ec-a810-e76a3ddce364");
      
//       // Request notification permission
//       final permission = await OneSignal.Notifications.requestPermission(true);
//       if (!permission) {
//         debugPrint('Notification permission denied');
//         return;
//       }
      
//       // Get current player state
//       final deviceState = await OneSignal.User.pushSubscription;
//       _playerId = deviceState.id;
//       debugPrint("Initial OneSignal Player ID: $_playerId");
      
//       // Listen for player ID changes
//       OneSignal.User.pushSubscription.addObserver((state) {
//         _playerId = state.current.id;
//         debugPrint('Player ID updated: $_playerId');
//       });
      
//       // Set up notification listeners
//       _setupNotificationListeners();
      
//       _initialized = true;
//     } catch (e) {
//       debugPrint('OneSignal initialization error: $e');
//     }
//   }

//   /// Set up notification listeners
//   void _setupNotificationListeners() {
//     OneSignal.Notifications.addClickListener((event) {
//       debugPrint('Notification clicked: ${event.notification.notificationId}');
//       debugPrint('Title: ${event.notification.title}');
//       debugPrint('Body: ${event.notification.body}');
//     });

//     OneSignal.Notifications.addForegroundWillDisplayListener((event) {
//       debugPrint('Notification will display: ${event.notification.jsonRepresentation()}');
//     });
//   }

//   /// Get Player ID with retry mechanism
//   Future<String?> getPlayerId({int retries = 3}) async {
//     if (!_initialized) {
//       await initOneSignal();
//     }
    
//     // If we don't have ID yet, wait and retry
//     int attempts = 0;
//     while (_playerId == null && attempts < retries) {
//       await Future.delayed(const Duration(seconds: 1));
//       attempts++;
//       debugPrint('Waiting for Player ID (attempt $attempts)');
//     }
    
//     return _playerId;
//   }

//   /// Get Player ID directly
//   String? get playerId => _playerId;
// }














// // lib/Screen/View/Auth Screen/oneSignal_service.dart
// import 'package:onesignal_flutter/onesignal_flutter.dart';
// import 'package:flutter/foundation.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';

// import 'package:sp_manage_system/Screen/Constant/shared_prefs.dart' as OneSignal show SharedPreference;

// class OneSignalService {
//   static final OneSignalService _instance = OneSignalService._internal();
//   factory OneSignalService() => _instance;
//   OneSignalService._internal();

//   String? _playerId;

//   /// Initialize OneSignal
//   Future<void> initOneSignal() async {
//     await OneSignal.SharedPreference.setAppId("9a0ef996-9ab2-43ec-a810-e76a3ddce364");

//     // Optional: verbose logging for debug
//     OneSignal.SharedPreference.setLogLevel(OSLogLevel.verbose, OSLogLevel.none);

//     // Prompt for push notifications (iOS only, harmless on Android)
//     await OneSignal.SharedPreference.promptUserForPushNotificationPermission();

//     // Fetch player ID
//     await _fetchPlayerId();
//   }

//   /// Fetch OneSignal player ID
//   Future<String?> _fetchPlayerId() async {
//     final status = await OneSignal.SharedPreference.getDeviceState();
//     _playerId = status?.userId;
//     debugPrint("OneSignal Player ID: $_playerId");
//     return _playerId;
//   }

//   /// Get Player ID (can be used elsewhere)
//   String? get playerId => _playerId;

//   /// Send Player ID to backend
//   Future<void> sendPlayerIdToBackend(String userId) async {
//     if (_playerId == null) {
//       debugPrint("Player ID is null, fetching now...");
//       await _fetchPlayerId();
//     }

//     if (_playerId != null) {
//       final url = Uri.parse("http://YOUR_BACKEND_API/send-player-id"); // Replace with your API
//       final body = jsonEncode({
//         "user_id": userId,
//         "player_id": _playerId,
//       });

//       try {
//         final response = await http.post(
//           url,
//           headers: {"Content-Type": "application/json"},
//           body: body,
//         );

//         if (response.statusCode == 200) {
//           debugPrint("Player ID sent to backend successfully");
//         } else {
//           debugPrint(
//               "Failed to send Player ID. Status: ${response.statusCode}");
//         }
//       } catch (e) {
//         debugPrint("Error sending Player ID: $e");
//       }
//     } else {
//       debugPrint("Player ID is still null. Cannot send to backend.");
//     }
//   }

//   getPlayerId() {}
// }












// import 'package:onesignal_flutter/onesignal_flutter.dart';
// import 'dart:developer';

// import 'package:sp_manage_system/Screen/Constant/shared_prefs.dart';
// import 'package:sp_manage_system/Screen/Constant/shared_prefs.dart' as OneSignal show SharedPreference;

// class OneSignalService {
//   static final OneSignalService _instance = OneSignalService._internal();
//   factory OneSignalService() => _instance;
//   OneSignalService._internal();

//   /// Initialize OneSignal
//   Future<void> initOneSignal() async {
//     try {
//       // Set App ID
//       await OneSignal.SharedPreference.setAppId("9a0ef996-9ab2-43ec-a810-e76a3ddce364");

//       // Prompt permission (iOS & Android 13+)
//       await OneSignal.SharedPreference.promptUserForPushNotificationPermission();

//       log("[OneSignal] Initialized successfully");
//     } catch (e) {
//       log("[OneSignal] Initialization error: $e");
//     }
//   }

//   /// Get Player ID
//   Future<String?> getPlayerId() async {
//     try {
//       final deviceState = await OneSignal.SharedPreference.getDeviceState();
//       return deviceState?.userId;
//     } catch (e) {
//       log("[OneSignal] Error getting Player ID: $e");
//       return null;
//     }
//   }

//   /// Logout (disable push)
//   Future<void> logout() async {
//     try {
//       await OneSignal.SharedPreference.disablePush(false);
//       log("[OneSignal] User unsubscribed from notifications");
//     } catch (e) {
//       log("[OneSignal] Logout error: $e");
//     }
//   }
// }
