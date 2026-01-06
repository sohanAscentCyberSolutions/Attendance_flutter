class DivisionModel {
  int div_code;
  String div_name;

  DivisionModel({required this.div_code, required this.div_name});

  factory DivisionModel.fromJson(Map<String, dynamic> json) {
    return DivisionModel(
        div_code: json['div_id']??"", div_name: json['div_name']??"");
  }
}
