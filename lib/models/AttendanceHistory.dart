class AttendanceHistory {
  String emp_name;
  String emp_id;
  String department;
  String division;
  String attendance_date;
  String punch_in;
  String punch_out;
  String working_hr;

  String a_status;
  String punchin_address;
  String punchout_address;
  String punchin_image;
  String punchout_image;

  AttendanceHistory({
    required this.emp_name,
    required this.emp_id,
    required this.department,
    required this.division,
    required this.attendance_date,
    required this.punch_in,
    required this.punch_out,
    required this.working_hr,
    required this.a_status,
    required this.punchin_address,
    required this.punchout_address,
    required this.punchin_image,
    required this.punchout_image,
  });

  factory AttendanceHistory.fromJson(Map<String, dynamic> json) {
    return AttendanceHistory(
        emp_name: json['emp_name']??"",
        emp_id: json['emp_id']??"",
        department: json['department']??"",
        division: json['division']??"",
        attendance_date: json['attendance_date']??"",
        punch_in: json['punch_in']??"",
        punch_out: json['punch_out']??"",
        working_hr: json['working_hr']??"",
        a_status: json['a_status']??"",
        punchin_address: json['punchin_address']??"",
        punchout_address: json['punchout_address']??"",
        punchin_image: json['punchin_image']??"",
        punchout_image: json['punchout_image']??"");
  }
}
