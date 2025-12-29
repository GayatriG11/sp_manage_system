import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
//import 'package:open_file/open_file.dart';
import 'package:sp_manage_system/Screen/Constant/app_color.dart';
import 'package:sp_manage_system/Screen/View/Forms/sp_reports_controller.dart';

class SpReportsScreen extends StatefulWidget {
  const SpReportsScreen({super.key});

  @override
  State<SpReportsScreen> createState() => _SpReportsScreenState();
}

class _SpReportsScreenState extends State<SpReportsScreen> {
  final _formKey = GlobalKey<FormState>();
  final SpReportsController controller = Get.put(SpReportsController());

  DateTime? fromDate;
  DateTime? toDate;

  Future<void> _pickDate(BuildContext context, bool isFromDate) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );

    if (picked != null) {
      setState(() {
        if (isFromDate) {
          fromDate = picked;
        } else {
          toDate = picked;
        }
      });
    }
  }

  Future<void> _downloadPdfReport() async {
    if (_formKey.currentState!.validate()) {
      if (fromDate != null && toDate != null) {
        try {
          // Format date in backend required format
          String fromDateStr = DateFormat('yyyy-MM-dd').format(fromDate!);
          String toDateStr = DateFormat('yyyy-MM-dd').format(toDate!);

          Get.snackbar("कृपया थांबा", "PDF अहवाल तयार होत आहे...",
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.blue.shade50,
              colorText: Colors.black);

          // Call API
          final pdfBytes = await controller.downloadVisitorReport(
            policeStationId: controller.selectedPoliceStationId.value,
            fromDate: fromDateStr,
            toDate: toDateStr,
          );

          if (pdfBytes != null) {
            // Save file locally
            final dir = await getApplicationDocumentsDirectory();
            final filePath =
                '${dir.path}/visitor_report_${fromDateStr}_to_${toDateStr}.pdf';
            final file = File(filePath);
            await file.writeAsBytes(pdfBytes);

            Get.snackbar("यशस्वी", "PDF अहवाल डाउनलोड झाला!",
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.green.shade50,
                colorText: Colors.black);

            // Open file
            var OpenFile;
            await OpenFile.open(file.path);
          } else {
            Get.snackbar("त्रुटी", "PDF डाउनलोड करण्यात अडचण आली");
          }
        } catch (e) {
          Get.snackbar("त्रुटी", "PDF डाउनलोड करण्यात त्रुटी: $e",
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.red.shade50,
              colorText: Colors.black);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("अभ्यागतांचा अहवाल"),
        backgroundColor: backGroundColor,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 5,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: ListView(
                children: [
                  /// Police Station Dropdown
                  Obx(() {
                    return GestureDetector(
                      onTap: () => controller.showPoliceStations(context),
                      child: AbsorbPointer(
                        child: TextFormField(
                          decoration: InputDecoration(
                            labelText: "पोलीस स्टेशन निवडा",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            suffixIcon: const Icon(Icons.arrow_drop_down),
                          ),
                          controller: TextEditingController(
                            text: controller.selectedPoliceStation.value,
                          ),
                          validator: (_) => controller
                                  .selectedPoliceStation.value.isEmpty
                              ? "कृपया पोलीस स्टेशन निवडा"
                              : null,
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 20),

                  /// From Date
                  TextFormField(
                    readOnly: true,
                    validator: (_) => fromDate == null
                        ? "कृपया सुरुवातीचा दिनांक निवडा"
                        : null,
                    decoration: InputDecoration(
                      labelText: "दिनांक पासून",
                      border:
                          OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.calendar_today),
                        onPressed: () => _pickDate(context, true),
                      ),
                    ),
                    controller: TextEditingController(
                      text: fromDate != null
                          ? DateFormat('dd-MM-yyyy').format(fromDate!)
                          : "",
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// To Date
                  TextFormField(
                    readOnly: true,
                    validator: (_) =>
                        toDate == null ? "कृपया शेवटचा दिनांक निवडा" : null,
                    decoration: InputDecoration(
                      labelText: "दिनांक पर्यंत",
                      border:
                          OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.calendar_today),
                        onPressed: () => _pickDate(context, false),
                      ),
                    ),
                    controller: TextEditingController(
                      text: toDate != null
                          ? DateFormat('dd-MM-yyyy').format(toDate!)
                          : "",
                    ),
                  ),

                  const SizedBox(height: 30),

                  /// Download PDF Button
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: _downloadPdfReport,
                      icon: const Icon(Icons.download),
                      label: const Text("PDF अहवाल डाउनलोड करा"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 10, 69, 170),
                        minimumSize: const Size(260, 60),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}










// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
// import 'package:sp_manage_system/Screen/Constant/app_color.dart';
// import 'package:sp_manage_system/Screen/View/Forms/sp_reports_controller.dart';

// class SpReportsScreen extends StatefulWidget {
//   const SpReportsScreen({super.key});

//   @override
//   State<SpReportsScreen> createState() => _SpReportsScreenState();
// }

// class _SpReportsScreenState extends State<SpReportsScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final SpReportsController controller = Get.put(SpReportsController());

//   DateTime? fromDate;
//   DateTime? toDate;

//   /// ✅ Common date picker (same logic as नियुक्तीची तारीख)
//   Future<void> _pickDate(BuildContext context, bool isFromDate) async {
//     DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime(2020),
//       lastDate: DateTime(2035),
//     );

//     if (picked != null) {
//       setState(() {
//         if (isFromDate) {
//           fromDate = picked;
//         } else {
//           toDate = picked;
//         }
//       });
//     }
//   }

//   void _downloadPdfReport() {
//     if (_formKey.currentState!.validate()) {
//       if (fromDate != null && toDate != null) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(
//               'PDF अहवाल डाउनलोड सुरू आहे...\n'
//               'पोलीस स्टेशन: ${controller.selectedPoliceStation.value}\n'
//               'पासून: ${DateFormat('dd-MM-yyyy').format(fromDate!)}\n'
//               'पर्यंत: ${DateFormat('dd-MM-yyyy').format(toDate!)}',
//             ),
//           ),
//         );
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("अभ्यागतांचा अहवाल"),
//         backgroundColor: backGroundColor,
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Card(
//           elevation: 5,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Form(
//               key: _formKey,
//               child: ListView(
//                 children: [
//                   /// 🔹 Police Station Dropdown
//                   Obx(() {
//                     return GestureDetector(
//                       onTap: () {
//                         controller.showPoliceStations(context);
//                       },
//                       child: AbsorbPointer(
//                         child: TextFormField(
//                           decoration: InputDecoration(
//                             labelText: "पोलीस स्टेशन निवडा",
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                             suffixIcon: const Icon(Icons.arrow_drop_down),
//                           ),
//                           controller: TextEditingController(
//                             text: controller.selectedPoliceStation.value,
//                           ),
//                           validator: (_) => controller
//                                   .selectedPoliceStation.value.isEmpty
//                               ? "कृपया पोलीस स्टेशन निवडा"
//                               : null,
//                         ),
//                       ),
//                     );
//                   }),

//                   const SizedBox(height: 20),

//                   /// 🔹 From Date (like नियुक्तीची तारीख)
//                   TextFormField(
//                     readOnly: true,
//                     validator: (_) => fromDate == null ? "कृपया सुरुवातीचा दिनांक निवडा" : null,
//                     decoration: InputDecoration(
//                       labelText: "दिनांक पासून",
//                       border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//                       suffixIcon: IconButton(
//                         icon: const Icon(Icons.calendar_today),
//                         onPressed: () => _pickDate(context, true),
//                       ),
//                     ),
//                     controller: TextEditingController(
//                       text: fromDate != null
//                           ? "${fromDate!.day}-${fromDate!.month}-${fromDate!.year}"
//                           : "",
//                     ),
//                   ),

//                   const SizedBox(height: 20),

//                   /// 🔹 To Date (like नियुक्तीची तारीख)
//                   TextFormField(
//                     readOnly: true,
//                     validator: (_) => toDate == null ? "कृपया शेवटचा दिनांक निवडा" : null,
//                     decoration: InputDecoration(
//                       labelText: "दिनांक पर्यंत",
//                       border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//                       suffixIcon: IconButton(
//                         icon: const Icon(Icons.calendar_today),
//                         onPressed: () => _pickDate(context, false),
//                       ),
//                     ),
//                     controller: TextEditingController(
//                       text: toDate != null
//                           ? "${toDate!.day}-${toDate!.month}-${toDate!.year}"
//                           : "",
//                     ),
//                   ),

//                   const SizedBox(height: 30),

//                   /// 🔹 PDF Download Button
//                   Center(
//                     child: ElevatedButton.icon(
//                       onPressed: _downloadPdfReport,
//                       icon: const Icon(Icons.download),
//                       label: const Text("PDF अहवाल डाउनलोड करा"),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color.fromARGB(255, 10, 69, 170),
//                         minimumSize: const Size(260, 60),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         textStyle: const TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

