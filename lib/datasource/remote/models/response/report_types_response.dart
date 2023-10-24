import 'dart:convert';

ReportTypesResponse reportTypesResponseFromJson(String str) => ReportTypesResponse.fromJson(json.decode(str));


class ReportTypesResponse {
  final String? message;
  final List<ReportTypes>? data;

  ReportTypesResponse({
    this.message,
    this.data,
  });

  factory ReportTypesResponse.fromJson(Map<String, dynamic> json) => ReportTypesResponse(
    message: json["message"],
    data: json["data"] == null ? [] : List<ReportTypes>.from(json["data"]!.map((x) => ReportTypes.fromJson(x))),
  );

}

class ReportTypes {
  final String? key;
  final String? name;

  ReportTypes({
    this.key,
    this.name,
  });

  factory ReportTypes.fromJson(Map<String, dynamic> json) => ReportTypes(
    key: json["key"],
    name: json["name"],
  );

}
