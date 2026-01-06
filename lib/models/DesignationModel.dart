class DesignationModel {
  String desgn_name;
  int desgn_id;

  DesignationModel({required this.desgn_name, required this.desgn_id});

  factory DesignationModel.fromJson(Map<String, dynamic> json) {
    return DesignationModel(
        desgn_name: json['desgn_name'] ?? "", desgn_id: json['desgn_id']);
  }
}
