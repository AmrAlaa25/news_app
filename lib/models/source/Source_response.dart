import 'Sources.dart';

class SourceResponse {
  SourceResponse({
      this.status, 
      this.error,
      this.message,
      this.sources,
  });

  SourceResponse.fromJson(dynamic json) {
    status = json['status'];
    error = json['error'];
    message = json['message'];
    if (json['sources'] != null) {
      sources = [];
      json['sources'].forEach((v) {
        sources?.add(Sources.fromJson(v));
      });
    }
  }
  String? status;
  String? error;
  String? message;
  List<Sources>? sources;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    if (sources != null) {
      map['sources'] = sources?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}