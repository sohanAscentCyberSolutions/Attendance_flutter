class DepartmentModel {
  String departmentName;
  int departmentCode;

  DepartmentModel({required this.departmentName, required this.departmentCode});

  factory DepartmentModel.fromJson(Map<String, dynamic> json) {
    return DepartmentModel(
        departmentName: json['dept_name']??"", departmentCode: json['dept_id']);
  }
}
