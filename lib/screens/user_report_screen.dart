import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:gmda_attendance_app_flutter/app_utils/ColorFile.dart';
import 'package:gmda_attendance_app_flutter/app_utils/constants.dart';
import 'package:gmda_attendance_app_flutter/models/AttendanceHistory.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../app_utils/NoDataFound.dart';

class UserReportScreen extends StatefulWidget {
  const UserReportScreen({Key? key}) : super(key: key);

  @override
  State<UserReportScreen> createState() => _UserReportScreenState();
}

class _UserReportScreenState extends State<UserReportScreen> {
  List<AttendanceHistory> attendanceHistoryList = [];
  var isDataLoaded = false;
  late SharedPreferences prefs;

  @override
  void initState() {
    super.initState();
    loadSP("Today");
  }

  int selectedTool = -1;

  List<Widget> filter = <Widget>[
    const Text('Today', style: TextStyle(fontFamily: 'mono', fontSize: 9)),
    const Text(
      'This Month',
      style: TextStyle(fontFamily: 'mono', fontSize: 9),
    ),
    const Text('All', style: TextStyle(fontFamily: 'mono', fontSize: 9)),
  ];
  final List<bool> filterBool = <bool>[true, false, false];

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
        body: SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            "Your Attendance Record",
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontFamily: 'mono',
                fontSize: 14.0),
          ),
          Padding(
            padding: const EdgeInsets.all(4.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ToggleButtons(
                    direction: Axis.horizontal,
                    onPressed: (int index) {
                      setState(() {
                        // The button that is tapped is set to true, and the others to false.
                        for (int i = 0; i < filterBool.length; i++) {
                          filterBool[i] = i == index;
                        }
                        if (index == 0) {
                          loadSP("Today");
                        } else if (index == 1) {
                          loadSP("Month");
                        } else if (index == 2) {
                          loadSP("All");
                        }
                      });
                    },
                    selectedBorderColor: Colors.blue[700],
                    selectedColor: Colors.white,
                    borderRadius: BorderRadius.circular(6.0),
                    fillColor: Colors.blue,
                    color: Colors.blue[400],
                    constraints: BoxConstraints(
                      minHeight: 30.0,
                      minWidth: width * 0.20,
                    ),
                    isSelected: filterBool,
                    children: filter,
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Visibility(
              visible: isDataLoaded,
              replacement: const Center(child: CircularProgressIndicator()),
              child: attendanceHistoryList.isNotEmpty
                  ? ListView.builder(
                      scrollDirection: Axis.vertical,
                      padding: const EdgeInsets.all(8.0),
                      itemCount: attendanceHistoryList.length,
                      itemBuilder: (context, index) {
                        return Card(
                          color: Colors.white,
                          elevation: 5.0,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        const CircleAvatar(
                                          minRadius: 24,
                                          backgroundImage:
                                              AssetImage('assets/app_logo.png'),
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Your Day Summary",
                                                style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 14.0,
                                                    color:
                                                        AppColorFile.colorBlue),
                                              ),
                                              Text(
                                                attendanceHistoryList[index]
                                                    .attendance_date
                                                    .split("T")[0],
                                                style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 14.0,
                                                    color:
                                                        AppColorFile.colorBlue),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Text(
                                          "🟢 Status - ${attendanceHistoryList[index].a_status}",
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontFamily: 'mono',
                                              fontWeight: FontWeight.bold,
                                              color: attendanceHistoryList[
                                                              index]
                                                          .a_status ==
                                                      "Absent"
                                                  ? Colors.red
                                                  : attendanceHistoryList[index]
                                                              .a_status ==
                                                          "Present"|| attendanceHistoryList[index]
                                                  .a_status ==
                                                  "P"
                                                      ? Colors.green
                                                      : Colors.yellow),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    attendanceHistoryList[index]
                                            .punch_in
                                            .isNotEmpty
                                        ? Text(
                                            "🕒  In Time :${attendanceHistoryList[index].punch_in.substring(attendanceHistoryList[index].punch_in.indexOf("T") + 1, attendanceHistoryList[index].punch_in.indexOf("."))}",
                                            style: const TextStyle(
                                              fontSize: 12.0,
                                              fontFamily: 'mono',
                                            ),
                                          )
                                        : const Text(
                                            "🕒  In Time :------",
                                            style: TextStyle(
                                              fontSize: 12.0,
                                              fontFamily: 'mono',
                                            ),
                                          ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(
                                        "📍 In Address :${attendanceHistoryList[index].punchin_address}",
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontFamily: 'mono',
                                            fontWeight: FontWeight.bold,
                                            color: AppColorFile.colorBlue),
                                      ),
                                    ),
                                    attendanceHistoryList[index]
                                            .punch_out
                                            .isNotEmpty
                                        ? Text(
                                            "🕒  Out Time :${attendanceHistoryList[index].punch_out.substring(attendanceHistoryList[index].punch_out.indexOf("T") + 1, attendanceHistoryList[index].punch_out.indexOf("."))}",
                                            style: const TextStyle(
                                              fontSize: 12.0,
                                              fontFamily: 'mono',
                                            ),
                                          )
                                        : const Text(
                                            "🕒  Out Time :-----",
                                            style: TextStyle(
                                              fontSize: 12.0,
                                              fontFamily: 'mono',
                                            ),
                                          ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(
                                        "📍 Out Address :${attendanceHistoryList[index].punchout_address}",
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'mono',
                                            color: AppColorFile.colorBlue),
                                      ),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        );
                      },
                    )
                  : const NoDataFound(text: "No Attendance Found"),
            ),
          ),
        ],
      ),
    ));
  }

  void loadSP(String filterName) async {
    prefs = await SharedPreferences.getInstance();
    if (mounted) {
      setState(() {
        isDataLoaded = false;
      });
    }
    if (filterName == "Today") {
      attendanceHistoryList = await loadTodayAttendance();
    } else if (filterName == "Month") {
      attendanceHistoryList = await getMonthlyAttendanceDetail();
    } else if (filterName == "All") {
      attendanceHistoryList = await loadAllAttendance();
    }
    if (mounted) {
      setState(() {
        isDataLoaded = true;
      });
    }
  }

  Future<List<AttendanceHistory>> loadAllAttendance() async {
    var token = prefs.getString("user_token");
    try {
      final Response response = await post(
          Uri.parse("${BASE_URL_STAGGING}employeeAllAttendance"),
          headers: {
            "Content-Type": "application/x-www-form-urlencoded",
            'Authorization': 'Bearer $token'
          },
          body: {
            "emp_id": prefs.getString("emp_id") ?? ""
          });

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        var apiBool = data['responseType'];
        print(data);
        var message = data['message'];
        if (apiBool == "success") {
          List categoryList = data['responseData'];
          if (categoryList.isNotEmpty) {
            return categoryList
                .map((e) => AttendanceHistory.fromJson(e))
                .toList();
          } else {
            return [];
          }
        } else {
          showSnackBar(message);
          return [];
        }
      } else {
        showSnackBar(response.body);
        return [];
      }
    } catch (e) {
      showSnackBar(e.toString());
      return [];
    }
  }

  Future<List<AttendanceHistory>> loadTodayAttendance() async {
    var token = prefs.getString("user_token");
    var now = DateTime.now();
    var formatter = DateFormat('yyyy-MM-dd');
    String formattedDate = formatter.format(now);
    try {
      final Response response = await post(
          Uri.parse("${BASE_URL_STAGGING}employeeAttendenceByDate"),
          headers: {
            "Content-Type": "application/x-www-form-urlencoded",
            'Authorization': 'Bearer $token'
          },
          body: {
            "emp_id": prefs.getString("emp_id") ?? "",
            "attendance_date": formattedDate
          });

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        var apiBool = data['responseType'];
        print(data);
        var message = data['message'];
        if (apiBool == "success") {
          List categoryList = data['responseData'];
          if (categoryList.isNotEmpty) {
            return categoryList
                .map((e) => AttendanceHistory.fromJson(e))
                .toList();
          } else {
            return [];
          }
        } else {
          showSnackBar(message);
          return [];
        }
      } else {
        showSnackBar(response.body);
        return [];
      }
    } catch (e) {
      showSnackBar(e.toString());
      return [];
    }
  }

  Future<List<AttendanceHistory>> getMonthlyAttendanceDetail() async {
    var token = prefs.getString("user_token");
    var now = DateTime.now();
    int currentMonth = now.month;
    int currentYear = now.year;
    try {
      final Response response = await post(
          Uri.parse("${BASE_URL_STAGGING}getMonthlyAttendanceDetail"),
          headers: {
            "Content-Type": "application/x-www-form-urlencoded",
            'Authorization': 'Bearer $token'
          },
          body: {
            "emp_id": prefs.getString("emp_id") ?? "",
            "month": currentMonth.toString(),
            "year": currentYear.toString(),
          });

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        var apiBool = data['responseType'];
        print(data);
        var message = data['message'];
        if (apiBool == "success") {
          List categoryList = data['responseData'];
          if (categoryList.isNotEmpty) {
            return categoryList
                .map((e) => AttendanceHistory.fromJson(e))
                .toList();
          } else {
            return [];
          }
        } else {
          showSnackBar(message);
          return [];
        }
      } else {
        showSnackBar(response.body);
        return [];
      }
    } catch (e) {
      showSnackBar(e.toString());
      return [];
    }
  }

  void showSnackBar(String msg) {
    final snackBar = SnackBar(
      content: Text(msg),
      behavior: SnackBarBehavior.floating,
      dismissDirection: DismissDirection.startToEnd,
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
