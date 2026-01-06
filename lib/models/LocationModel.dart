class LocationModel {
  String location_name;
  int location_code;

  LocationModel({required this.location_name, required this.location_code});

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
        location_name: json['location_name'] ?? "",
        location_code: json['location_id'] ?? "");
  }
}
