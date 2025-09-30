
//corrected code----------------------------------------------------------------------------------
import 'dart:developer';

import 'package:sp_manage_system/API/Response%20Model/count_res_model.dart';
import 'package:sp_manage_system/API/Response%20Model/police_station_res_model.dart';
import 'package:sp_manage_system/API/Response%20Model/sp_res_model.dart';
import 'package:sp_manage_system/API/Response%20Model/time_slot_res_model.dart';
import 'package:sp_manage_system/API/Service/api_service.dart';
import 'package:sp_manage_system/API/Service/base_service.dart';
import 'package:sp_manage_system/Screen/Constant/shared_prefs.dart';

class ProjectRepo {
  Map<String, String> header = {
    'Cookie':
        'Cookie_1=value; ${preferences.getString(SharedPreference.sessionId)}'
  };
  Map<String, String> header1 = {
    'Content-Type': 'application/json',
    'Cookie':
        'Cookie_1=value; ${preferences.getString(SharedPreference.sessionId)}'
  };

  /// citizen complaint form submit ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::

  Future<dynamic> spList({Map<String, dynamic>? body}) async {
    var response = await APIService().getResponse(
      url: ApiRouts.spList,
      apiType: APIType.aGet,
      body: body,
      header: header,
    );

    log('spResponseModel --- response>> $response');

    SpResponseModel spResponseModel = SpResponseModel.fromJson(response);

    log('spResponseModel --- response>> $response');

    return spResponseModel;
  }

  Future<dynamic> getPoliceStations({Map<String, dynamic>? body}) async {
    var response = await APIService().getResponse(
      url: ApiRouts.getPoliceStations,
      apiType: APIType.aGet,
      body: body,
      header: header,
    );

    log('policeStationResponseModel --- response>> $response');

    PoliceStationResponseModel policeStationResponseModel =
        PoliceStationResponseModel.fromJson(response);

    log('policeStationResponseModel --- response>> $response');

    return policeStationResponseModel;
  }

  Future<dynamic> getTimeSlot({Map<String, dynamic>? body}) async {
    var response = await APIService().getResponse(
      url: ApiRouts.getTimeSlot,
      apiType: APIType.aGet,
      body: body,
      header: header,
    );

    log('timeSlotResponseModel --- response>> $response');

    TimeSlotResponseModel timeSlotResponseModel =
        TimeSlotResponseModel.fromJson(response);

    log('timeSlotResponseModel --- response>> $response');

    return timeSlotResponseModel;
  }

  Future<dynamic> getStatusCount({Map<String, dynamic>? body, required int policeStationId}) async {
    var response = await APIService().getResponse(
      url: ApiRouts.statusCount,
      apiType: APIType.aGet,
      body: body,
      header: header,
    );

    log('statusCountResponseModel --- response>> $response');

    StatusCountResponseModel statusCountResponseModel =
        StatusCountResponseModel.fromJson(response);

    log('statusCountResponseModel --- response>> $response');

    return statusCountResponseModel;
  }

  
}






















// import 'dart:convert';
// import 'dart:developer';

// import 'package:http/http.dart' as http;
// import 'package:sp_manage_system/API/Response%20Model/count_res_model.dart';
// import 'package:sp_manage_system/API/Response%20Model/police_station_res_model.dart';
// import 'package:sp_manage_system/API/Response%20Model/sp_res_model.dart';
// import 'package:sp_manage_system/API/Response%20Model/time_slot_res_model.dart';
// import 'package:sp_manage_system/API/Service/api_service.dart';
// import 'package:sp_manage_system/API/Service/base_service.dart';
// import 'package:sp_manage_system/Screen/Constant/shared_prefs.dart';

// class ProjectRepo {
//   Map<String, String> header = {
//     'Cookie':
//         'Cookie_1=value; ${preferences.getString(SharedPreference.sessionId)}'
//   };
//   Map<String, String> header1 = {
//     'Content-Type': 'application/json',
//     'Cookie':
//         'Cookie_1=value; ${preferences.getString(SharedPreference.sessionId)}'
//   };

//   /// citizen complaint form submit ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::

//   Future<dynamic> spList({Map<String, dynamic>? body}) async {
//     var response = await APIService().getResponse(
//       url: ApiRouts.spList,
//       apiType: APIType.aGet,
//       body: body,
//       header: header,
//     );

//     log('spResponseModel --- response>> $response');

//     SpResponseModel spResponseModel = SpResponseModel.fromJson(response);

//     log('spResponseModel --- response>> $response');

//     return spResponseModel;
//   }

//   Future<dynamic> getPoliceStations({Map<String, dynamic>? body}) async {
//     var response = await APIService().getResponse(
//       url: ApiRouts.getPoliceStations,
//       apiType: APIType.aGet,
//       body: body,
//       header: header,
//     );

//     log('policeStationResponseModel --- response>> $response');

//     PoliceStationResponseModel policeStationResponseModel =
//         PoliceStationResponseModel.fromJson(response);

//     log('policeStationResponseModel --- response>> $response');

//     return policeStationResponseModel;
//   }

//   Future<dynamic> getTimeSlot({Map<String, dynamic>? body}) async {
//     var response = await APIService().getResponse(
//       url: ApiRouts.getTimeSlot,
//       apiType: APIType.aGet,
//       body: body,
//       header: header,
//     );

//     log('timeSlotResponseModel --- response>> $response');

//     TimeSlotResponseModel timeSlotResponseModel =
//         TimeSlotResponseModel.fromJson(response);

//     log('timeSlotResponseModel --- response>> $response');

//     return timeSlotResponseModel;
//   }

//   Future<dynamic> getStatusCount({Map<String, dynamic>? body}) async {
//     var response = await APIService().getResponse(
//       url: ApiRouts.statusCount,
//       apiType: APIType.aGet,
//       body: body,
//       header: header,
//     );

//     log('statusCountResponseModel --- response>> $response');

//     StatusCountResponseModel statusCountResponseModel =
//         StatusCountResponseModel.fromJson(response);

//     log('statusCountResponseModel --- response>> $response');

//     return statusCountResponseModel;
//   }


//   /// ---------------- Existing dynamic method ----------------
//   Future<dynamic> getPoliceStationsDynamic({Map<String, dynamic>? body}) async {
//     try {
//       final response = await http.post(
//         Uri.parse(ApiRouts.getPoliceStations),
//         headers: header1,
//         body: jsonEncode(body ?? {}),
//       );
//       log("getPoliceStationsDynamic raw response: ${response.body}");

//       if (response.statusCode == 200) {
//         return jsonDecode(response.body);
//       } else {
//         throw Exception("Error: ${response.body}");
//       }
//     } catch (e) {
//       log("getPoliceStationsDynamic error: $e");
//       rethrow;
//     }
//   }

//   /// ---------------- Corrected strongly typed method ----------------
//   Future<PoliceStationResponseModel> fetchPoliceStationsList() async {
//     try {
//       final response = await http.get(
//         Uri.parse(ApiRouts.getPoliceStations),
//         headers: header,
//       );
//       log("fetchPoliceStationsList raw response: ${response.body}");

//       if (response.statusCode == 200) {
//         return policeStationResponseModelFromJson(response.body);
//       } else {
//         throw Exception("Error fetching police stations: ${response.body}");
//       }
//     } catch (e) {
//       log("fetchPoliceStationsList error: $e");
//       rethrow;
//     }
//   }

//   /// ---------------- Example for psStatusCounts ----------------
//  Future<dynamic> getPsStatusCounts({required int psId}) async {
//   try {
//     final response = await http.post(
//       Uri.parse(ApiRouts.getPsStatusCounts),
//       headers: header1,
//       body: jsonEncode({"ps_id": psId}),
//     );
//     log("getPsStatusCounts response: ${response.body}");

//     if (response.statusCode == 200) {
//       return jsonDecode(response.body);
//     } else {
//       throw Exception("Error fetching psStatusCounts: ${response.body}");
//     }
//   } catch (e) {
//     log("getPsStatusCounts error: $e");
//     rethrow;
//   }
// }


  
// }


















//corrected code----------------------------------------------------------------------------------
// import 'dart:developer';

// import 'package:sp_manage_system/API/Response%20Model/count_res_model.dart';
// import 'package:sp_manage_system/API/Response%20Model/police_station_res_model.dart';
// import 'package:sp_manage_system/API/Response%20Model/sp_res_model.dart';
// import 'package:sp_manage_system/API/Response%20Model/time_slot_res_model.dart';
// import 'package:sp_manage_system/API/Service/api_service.dart';
// import 'package:sp_manage_system/API/Service/base_service.dart';
// import 'package:sp_manage_system/Screen/Constant/shared_prefs.dart';

// class ProjectRepo {
//   Map<String, String> header = {
//     'Cookie':
//         'Cookie_1=value; ${preferences.getString(SharedPreference.sessionId)}'
//   };
//   Map<String, String> header1 = {
//     'Content-Type': 'application/json',
//     'Cookie':
//         'Cookie_1=value; ${preferences.getString(SharedPreference.sessionId)}'
//   };

//   /// citizen complaint form submit ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::

//   Future<dynamic> spList({Map<String, dynamic>? body}) async {
//     var response = await APIService().getResponse(
//       url: ApiRouts.spList,
//       apiType: APIType.aGet,
//       body: body,
//       header: header,
//     );

//     log('spResponseModel --- response>> $response');

//     SpResponseModel spResponseModel = SpResponseModel.fromJson(response);

//     log('spResponseModel --- response>> $response');

//     return spResponseModel;
//   }

//   Future<dynamic> getPoliceStations({Map<String, dynamic>? body}) async {
//     var response = await APIService().getResponse(
//       url: ApiRouts.getPoliceStations,
//       apiType: APIType.aGet,
//       body: body,
//       header: header,
//     );

//     log('policeStationResponseModel --- response>> $response');

//     PoliceStationResponseModel policeStationResponseModel =
//         PoliceStationResponseModel.fromJson(response);

//     log('policeStationResponseModel --- response>> $response');

//     return policeStationResponseModel;
//   }

//   Future<dynamic> getTimeSlot({Map<String, dynamic>? body}) async {
//     var response = await APIService().getResponse(
//       url: ApiRouts.getTimeSlot,
//       apiType: APIType.aGet,
//       body: body,
//       header: header,
//     );

//     log('timeSlotResponseModel --- response>> $response');

//     TimeSlotResponseModel timeSlotResponseModel =
//         TimeSlotResponseModel.fromJson(response);

//     log('timeSlotResponseModel --- response>> $response');

//     return timeSlotResponseModel;
//   }

//   Future<dynamic> getStatusCount({Map<String, dynamic>? body}) async {
//     var response = await APIService().getResponse(
//       url: ApiRouts.statusCount,
//       apiType: APIType.aGet,
//       body: body,
//       header: header,
//     );

//     log('statusCountResponseModel --- response>> $response');

//     StatusCountResponseModel statusCountResponseModel =
//         StatusCountResponseModel.fromJson(response);

//     log('statusCountResponseModel --- response>> $response');

//     return statusCountResponseModel;
//   }

  
// }



















// import 'dart:developer';

// import 'package:sp_manage_system/API/Response%20Model/police_station_res_model.dart';
// import 'package:sp_manage_system/API/Response%20Model/sp_res_model.dart';
// import 'package:sp_manage_system/API/Response%20Model/time_slot_res_model.dart';
// import 'package:sp_manage_system/API/Service/api_service.dart';
// import 'package:sp_manage_system/API/Service/base_service.dart';
// import 'package:sp_manage_system/Screen/Constant/shared_prefs.dart';

// class ProjectRepo {
//   Map<String, String> header = {
//     'Cookie':
//         'Cookie_1=value; ${preferences.getString(SharedPreference.sessionId)}'
//   };
//   Map<String, String> header1 = {
//     'Content-Type': 'application/json',
//     'Cookie':
//         'Cookie_1=value; ${preferences.getString(SharedPreference.sessionId)}'
//   };

//   /// citizen complaint form submit ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::

//   Future<dynamic> spList({Map<String, dynamic>? body}) async {
//     var response = await APIService().getResponse(
//       url: ApiRouts.spList,
//       apiType: APIType.aGet,
//       body: body,
//       header: header,
//     );

//     log('spResponseModel --- response>> $response');

//     SpResponseModel spResponseModel = SpResponseModel.fromJson(response);

//     log('spResponseModel --- response>> $response');

//     return spResponseModel;
//   }

//   Future<dynamic> getPoliceStations({Map<String, dynamic>? body}) async {
//     var response = await APIService().getResponse(
//       url: ApiRouts.getPoliceStations,
//       apiType: APIType.aGet,
//       body: body,
//       header: header,
//     );

//     log('policeStationResponseModel --- response>> $response');

//     PoliceStationResponseModel policeStationResponseModel =
//         PoliceStationResponseModel.fromJson(response);

//     log('policeStationResponseModel --- response>> $response');

//     return policeStationResponseModel;
//   }


//  Future<dynamic> getTimeSlot({Map<String, dynamic>? body}) async {
//     var response = await APIService().getResponse(
//       url: ApiRouts.getTimeSlot,
//       apiType: APIType.aGet,
//       body: body,
//       header: header,
//     );

//     log('timeSlotResponseModel --- response>> $response');

//     TimeSlotResponseModel timeSlotResponseModel =
//         TimeSlotResponseModel.fromJson(response);

//     log('timeSlotResponseModel --- response>> $response');

//     return timeSlotResponseModel;
//   }

// }
