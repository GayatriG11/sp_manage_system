import 'dart:convert';

StatusCountResponseModel statusCountResponseModelFromJson(String str) =>
    StatusCountResponseModel.fromJson(json.decode(str));

String statusCountResponseModelToJson(StatusCountResponseModel data) =>
    json.encode(data.toJson());

class StatusCountResponseModel {
  final String status;
  final Map<String, int> data;
  final String? message;

  StatusCountResponseModel({
    required this.status,
    required this.data,
    this.message,
  });

  factory StatusCountResponseModel.fromJson(Map<String, dynamic> json) {
    return StatusCountResponseModel(
      status: json['status'] ?? '',
      data: json['data'] != null
          ? Map<String, int>.from(
              (json['data'] as Map).map(
                (key, value) => MapEntry(key.toString(), value ?? 0),
              ),
            )
          : {},
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data,
        "message": message,
      };
}
