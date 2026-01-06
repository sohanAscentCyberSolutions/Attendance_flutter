import 'dart:convert';

import 'package:animated_flip_counter/animated_flip_counter.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:gmda_attendance_app_flutter/app_utils/ColorFile.dart';
import 'package:gmda_attendance_app_flutter/screens/user_report_screen.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';
import 'package:location/location.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../app_utils/constants.dart';
import '../models/AttendanceHistory.dart';
import 'login_page.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String userName = "Manish";
  String userLocation = "GMDA";
  String userDesignation = "GMDA";
  var baseImage;

  double attendanceLatitude = 0.0;
  double attendanceLongitude = 0.0;
  String attendanceAddress = "";
  late SharedPreferences preferences;
  var punchOutButtonVisible = false;
  var punchInButtonVisible = true;
  var punchInTime = "----";
  var thisMonthPresent = 0;
  var thisMonthAbsent = 0;
  var thisMonthLate = 0;
  var monthRecordLoad = true;
  var punchOutTime = "----";
  var working_hr = "----";
  var a_status = "----";
  List<AttendanceHistory> attendanceHistoryList = [];

  int selectedTool = -1;
  List<dynamic> tools = [
    {
      'image': 'assets/graph.png',
      'selected_image': 'assets/graph.png',
      'name': 'Your Attendance Report',
      'description': "Just one tap & get your all reports"
    }
  ];

  @override
  void initState() {
    // TODO: implement initState
    loadSp();
    getUserCurrentLocation();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  elevation: 2.0,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Welcome $userName".toUpperCase(),
                              style: const TextStyle(
                                  fontSize: 16.0, fontWeight: FontWeight.bold),
                            ),
                            GestureDetector(
                                onTap: () {
                                  removeLogin();
                                },
                                child: const Icon(Icons.logout))
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              baseImage == null
                                  ? Image.asset(
                                      ('assets/app_logo.png'),
                                      height: 80,
                                      width: 90,
                                    )
                                  : Image.memory(base64Decode(baseImage),
                                      width: 80, height: 80, errorBuilder:
                                          (BuildContext context, Object error,
                                              StackTrace? stackTrace) {
                                      return  Image.asset(
                                        ('assets/app_logo.png'),
                                        height: 80,
                                        width: 80,
                                      );
                                    }),

                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    userName,
                                    style: TextStyle(
                                        color: AppColorFile.colorBlue,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14.0),
                                  ),
                                  Text(
                                    userLocation,
                                    style: TextStyle(
                                        color: AppColorFile.colorBlue,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12.0),
                                  ),
                                  Text(
                                    userDesignation,
                                    style: const TextStyle(
                                        color: Colors.grey,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12.0),
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Divider(
                  color: Colors.grey,
                  indent: 5.0,
                  endIndent: 5.0,
                ),
                Text(
                  "Mark Your Today Attendance".toUpperCase(),
                  style: const TextStyle(
                      color: Colors.blue,
                      fontSize: 14.0,
                      fontWeight: FontWeight.bold),
                ),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.login),
                        subtitle: Text(punchInTime),
                        title: const Text(
                          "Punch In",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      ListTile(
                        leading: const Icon(Icons.logout),
                        subtitle: Text(punchOutTime),
                        title: const Text(
                          "Punch Out",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      ListTile(
                        leading: const Icon(Icons.lock_clock),
                        subtitle: Text(working_hr),
                        title: const Text(
                          "Working Hours",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Visibility(
                        visible: punchInButtonVisible,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  primary: Colors.green,
                                  minimumSize: const Size.fromHeight(45)),
                              onPressed: () {
                                punchInAttendance();
                              },
                              child: const Text(
                                "Punch In",
                                style: TextStyle(fontSize: 12.0),
                              )),
                        ),
                      ),
                      Visibility(
                        visible: punchOutButtonVisible,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  primary: Colors.red,
                                  minimumSize: const Size.fromHeight(45)),
                              onPressed: () {
                                punchOutAttendance();
                              },
                              child: const Text(
                                "Punch Out",
                                style: TextStyle(
                                  fontSize: 12.0,
                                ),
                              )),
                        ),
                      )
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Your Current Month Status",
                        style: TextStyle(
                            fontSize: 14.0,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue),
                      ),
                      Visibility(
                        visible: monthRecordLoad,
                        child: const SizedBox(
                          width: 15,
                          height: 15,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.0,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Card(
                          elevation: 5.0,
                          child: SizedBox(
                            height: 80,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                AnimatedFlipCounter(
                                  duration: const Duration(milliseconds: 1000),
                                  value:
                                      thisMonthPresent, // pass in a value like 2014
                                ),
                                const Text(
                                  "Total Present",
                                  style: TextStyle(
                                      fontSize: 12.0,
                                      color: Colors.green,
                                      fontWeight: FontWeight.bold),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Card(
                          elevation: 5.0,
                          child: SizedBox(
                            height: 80,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                AnimatedFlipCounter(
                                  duration: const Duration(milliseconds: 1000),
                                  value:
                                      thisMonthAbsent, // pass in a value like 2014
                                ),
                                const Text(
                                  "Total Absent",
                                  style: TextStyle(
                                      fontSize: 12.0,
                                      color: Colors.red,
                                      fontWeight: FontWeight.bold),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Card(
                          elevation: 5.0,
                          child: SizedBox(
                            height: 80,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AnimatedFlipCounter(
                                  duration: const Duration(milliseconds: 1000),
                                  value:
                                      thisMonthLate, // pass in a value like 2014
                                ),
                                const Text(
                                  "Total Late",
                                  style: TextStyle(
                                      fontSize: 12.0,
                                      color: Colors.purple,
                                      fontWeight: FontWeight.bold),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const UserReportScreen()));
                  },
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Image.asset(
                            tools[0]['image'],
                            width: 50,
                          ),
                          const SizedBox(
                            width: 20,
                          ),
                          Expanded(
                              child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                tools[0]['name'],
                                style: TextStyle(
                                  color: Colors.blue.shade400,
                                  fontSize: 14,
                                  fontFamily: 'mono',
                                ),
                              ),
                              Text(
                                tools[0]['description'],
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontFamily: 'mono',
                                  fontSize: 10,
                                ),
                              )
                            ],
                          )),
                          const Icon(Icons.check_circle, color: Colors.green)
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void loadSp() async {
    preferences = await SharedPreferences.getInstance();
    userName = preferences.getString("emp_name") ?? "";
    userDesignation = preferences.getString("designation") ?? "";
    userLocation = preferences.getString("department") ?? "";
    baseImage = preferences.getString("base_image") ?? "";

    setState(() {});
    getCurrentButtonStatus();
    handleMonthlyAttendanceSection();
  }

  void getCurrentButtonStatus() async {
    var now = DateTime.now();
    var formatter = DateFormat('yyyy-MM-dd');
    String formattedDate = formatter.format(now);
    print(formattedDate);
    showLoadingDialog(context, "Logging You");
    try {
      var token = preferences.getString("user_token");

      Response response = await post(
          Uri.parse("${BASE_URL_STAGGING}employeeAttendenceByDate"),
          headers: {
            "Content-Type": "application/x-www-form-urlencoded",
            'Authorization': 'Bearer $token'
          },
          body: {
            "emp_id": preferences.getString("emp_id"),
            "attendance_date": formattedDate
          });
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        String message = data['responseType'];
        var responseMsg = data['responseMsg'];
        print(data);
        String msg = responseMsg['msg'];
        if (message == "success") {
          var dataObject = data['responseData'][0];

          String punch_in = dataObject['punch_in'] ?? "";
          String punchin_address = dataObject['punchin_address'] ?? "";
          String punch_out = dataObject['punch_out'] ?? "";
          String punchout_address = dataObject['punchout_address'] ?? "";

          working_hr = dataObject['working_hr'] ?? "";
          a_status = dataObject['a_status'] ?? "";

          setState(() {
            if (punch_in.isNotEmpty && punchin_address.isNotEmpty) {
              if (punch_out.isNotEmpty && punchout_address.isNotEmpty) {
                setState(() {
                  punchInTime = punch_in;
                  punchOutTime = punch_out;
                  punchOutButtonVisible = false;
                  punchInButtonVisible = false;
                });
              } else {
                setState(() {
                  punchInTime = punch_in;
                  punchOutTime = "----";
                  punchOutButtonVisible = true;
                  punchInButtonVisible = false;
                });
              }
            }
          });
          if (!mounted) return;
          Navigator.pop(context);
        } else {
          if (!mounted) return;
          Navigator.pop(context);
          setState(() {
            punchInButtonVisible = true;
            punchOutButtonVisible = false;
          });
        }
      } else {
        if (!mounted) return;
        Navigator.pop(context);
        showSnackBar("Check Connection Or Try Later");
      }
    } catch (e) {
      Navigator.pop(context);
      setState(() {
        punchInButtonVisible = true;
        punchOutButtonVisible = false;
      });
      showSnackBar("Something Went Wrong ${e.toString()}");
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

  void showLoadingDialog(BuildContext context, String msg) {
    AlertDialog alertDialog = AlertDialog(
      content: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset('assets/waiting.json', height: 50, width: 50),
          Container(
            margin: const EdgeInsets.only(left: 7),
            child: Text(
              msg,
              style: const TextStyle(
                  fontSize: 12,
                  fontFamily: 'mono',
                  fontWeight: FontWeight.bold),
            ),
          )
        ],
      ),
    );
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (builder) {
          return alertDialog;
        });
  }

  Future<void> getUserCurrentLocation() async {
    await Geolocator.requestPermission()
        .then((value) {})
        .onError((error, stackTrace) async {
      await Geolocator.requestPermission();
    });
    await Geolocator.getCurrentPosition().then((value) async {
      attendanceLongitude = value.longitude;
      attendanceLatitude = value.latitude;
      print(attendanceLongitude);
      print(attendanceLatitude);
    });
  }

  void punchOutAttendance() async {
    showLoadingDialog(context, "Punch Out Marking ");
    String address = await fetchBookingAddress();
    print(address);
    var token = preferences.getString("user_token");
    try {
      Response response = await put(
          Uri.parse("${BASE_URL_STAGGING}punchOutAttendence"),
          headers: {
            "Content-Type": "application/x-www-form-urlencoded",
            'Authorization': 'Bearer $token'
          },
          body: {
            "emp_id": preferences.getString("emp_id"),
            "punchout_latitude": attendanceLatitude.toString(),
            "punchout_longitude": attendanceLongitude.toString(),
            "punchout_address": address,
            "punchout_image": "image"
          });
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());

        String message = data['responseType'];
        var responseMsg = data['responseMsg'];

        String msg = responseMsg['msg'];
        if (message == "success") {
          getCurrentButtonStatus();
          handleMonthlyAttendanceSection();
          showSnackBar(msg);
          if (!mounted) return;
          Navigator.pop(context);
        } else {
          showSnackBar(msg);
          if (!mounted) return;
          Navigator.pop(context);
        }
      } else {
        if (!mounted) return;
        Navigator.pop(context);
        showSnackBar("Check Connection Or Try Later ${response.statusCode}");
      }
    } catch (e) {
      Navigator.pop(context);
      showSnackBar("Something Went Wrong ${e.toString()}");
    }
  }

  void punchInAttendance() async {
    showLoadingDialog(context, "Punch In Marking ");
    String address = await fetchBookingAddress();

    print(address);
    var token = preferences.getString("user_token");
    try {
      Response response = await post(
          Uri.parse("${BASE_URL_STAGGING}punchInAttendence"),
          headers: {
            "Content-Type": "application/x-www-form-urlencoded",
            'Authorization': 'Bearer $token'
          },
          body: {
            "emp_id": preferences.getString("emp_id"),
            "punchin_latitude": attendanceLatitude.toString(),
            "punchin_longitude": attendanceLongitude.toString(),
            "punchin_address": address,
            "punchin_image": "image"
          });
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());

        String message = data['responseType'];
        var responseMsg = data['responseMsg'];

        String msg = responseMsg['msg'];
        if (message == "success") {
          getCurrentButtonStatus();
          handleMonthlyAttendanceSection();
          showSnackBar(msg);

          if (!mounted) return;
          Navigator.pop(context);
        } else {
          showSnackBar(msg);

          if (!mounted) return;
          Navigator.pop(context);
        }
      } else {
        if (!mounted) return;
        Navigator.pop(context);
        showSnackBar("Check Connection Or Try Later ${response.statusCode}");
      }
    } catch (e) {
      Navigator.pop(context);
      showSnackBar("Something Went Wrong ${e.toString()}");
    }
  }

  Future<List<AttendanceHistory>> getMonthlyAttendanceRecord() async {
    DateTime now = DateTime.now();
    int currentMonth = now.month;
    int currentYear = now.year;
    print("Current Month is ${currentMonth} ${currentYear}");
    var token = preferences.getString("user_token");
    try {
      final Response response = await post(
          Uri.parse("${BASE_URL_STAGGING}getMonthlyAttendanceDetail"),
          headers: {
            "Content-Type": "application/x-www-form-urlencoded",
            'Authorization': 'Bearer $token'
          },
          body: {
            "emp_id": preferences.getString("emp_id") ?? "",
            "year": "$currentYear",
            "month": "$currentMonth"
          });

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        var apiBool = data['responseType'];
        var responseMsg = data['responseMsg'];
        var message = responseMsg['msg'];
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

  void removeLogin() async {
    preferences.clear();
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context) => const LoginScreen()));
  }

  void handleMonthlyAttendanceSection() async {
    attendanceHistoryList = await getMonthlyAttendanceRecord();
    thisMonthLate = 0;
    thisMonthPresent = 0;
    thisMonthAbsent = 0;
    for (int i = 0; i < attendanceHistoryList.length; i++) {
      if (attendanceHistoryList[i].a_status == "A") {
        thisMonthAbsent++;
      } else if (attendanceHistoryList[i].a_status == "P") {
        thisMonthPresent;
      } else if (attendanceHistoryList[i].a_status == "LATE") {
        thisMonthLate++;
      }
    }
    setState(() {
      monthRecordLoad = false;
    });
  }

  Future<String> fetchBookingAddress() async {
    print(attendanceLongitude);
    print(attendanceLongitude);

    if (attendanceLatitude != 0.0 && attendanceLongitude != 0.0) {
      List<Placemark> placemarks = await placemarkFromCoordinates(
          attendanceLatitude, attendanceLongitude);
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        return '${place.street}, ${place.subLocality},${place.subAdministrativeArea}, ${place.postalCode} ${place.locality}';
      } else {
        return "";
      }
    } else {
      return "";
    }
  }
}
