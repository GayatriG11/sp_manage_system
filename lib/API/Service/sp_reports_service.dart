// import 'dart:io';
// import 'package:dio/dio.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:open_filex/open_filex.dart';
// import 'package:sp_manage_system/API/Service/base_service.dart';

// class SpReportsService {
//   final Dio _dio = Dio();

//   Future<void> downloadVisitorReport({
//     required String policeStationId,
//     required String fromDate,
//     required String toDate,
//   }) async {
//     try {
//       final response = await _dio.post(
//         ApiRouts.downloadVisitorReport,
//         data: {
//           "police_station_id": policeStationId,
//           "from_date": fromDate,
//           "to_date": toDate,
//         },
//         options: Options(
//           responseType: ResponseType.bytes, // for PDF bytes
//           headers: {"Content-Type": "application/json"},
//         ),
//       );

//       if (response.statusCode == 200) {
//         // ✅ Save PDF to local file
//         final dir = await getApplicationDocumentsDirectory();
//         final filePath = '${dir.path}/visitor_report_${fromDate}_to_${toDate}.pdf';
//         final file = File(filePath);
//         await file.writeAsBytes(response.data);

//         // ✅ Open PDF
//         await OpenFilex.open(filePath);
//       } else {
//         throw Exception("Failed to download report");
//       }
//     } catch (e) {
//       throw Exception("Error downloading report: $e");
//     }
//   }
// }
