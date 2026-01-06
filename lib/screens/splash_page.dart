import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:gmda_attendance_app_flutter/screens/dashboard_screen.dart';
import 'package:gmda_attendance_app_flutter/screens/login_page.dart';
import 'package:http/http.dart';
import 'package:package_info/package_info.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../app_utils/constants.dart';
import '../network/ApiEndPoints.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late SharedPreferences prefs;
  String version = "";
  bool showProgressBar = false;

  @override
  void initState() {
    super.initState();
    loadSp();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Stack(children: [
            Align(
              alignment: FractionalOffset.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image(
                    image: AssetImage('assets/app_logo.png'),
                    height: 150,
                    width: 150,
                  ),
                  Text(
                    "ATTENDANCE APP",
                    style: TextStyle(
                        fontFamily: 'mono',
                        fontSize: 18,
                        color: Colors.blue,
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "Mark Your Attendance Digitally",
                    style: TextStyle(
                        color: Colors.black,
                        fontFamily: 'mono',
                        fontSize: 14,
                        fontWeight: FontWeight.bold),
                  ),
                  CircularProgressIndicator(
                    strokeWidth: 1.0,
                  )
                ],
              ),
            ),
          ]),
        ));
  }

  void loadSp() async {
    prefs = await SharedPreferences.getInstance();
    await Future.delayed(const Duration(milliseconds: 1500));
    hitAppVersioningApi();
  }

  void hitAppVersioningApi() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    version = packageInfo.version;
    print(version);
    try {
      Response response =
          await post(Uri.parse("$ONE_MAP_DEPTS_URL$appVersion"), headers: {
        "Content-Type": "application/x-www-form-urlencoded",
      }, body: {
        "app_name": "gmda_attendance_app",
      });
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        print(data);
        String responseType = data['responseType'];
        var responsemsg = data['responsemsg'];
        String msg = responsemsg['Msg'];
        if (responseType == "Success") {
          var dataObject = data['responseData'][0];
          String priority_min_version = dataObject['priority_min_version'];
          print(priority_min_version);
          if (int.parse(version.split(".")[0]) <
              int.parse(priority_min_version.split(".")[0])) {
            String app_host_url = dataObject['app_host_url'];
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: Text('Update Available'),
                  content: Text(
                      'A new version of the app is available. Do you want to update now?'),
                  actions: <Widget>[
                    TextButton(
                      child: Text('Update'),
                      onPressed: () {
                        // Add logic to launch the app store or download link for the update
                        // Example: launch('your_app_store_url');
                      },
                    ),
                  ],
                );
              },
            );
          } else {
            showSnackBar("App Is Updated");
            navigateToAnotherScreen();
          }
          showSnackBar(msg);
        } else {
          showSnackBar(msg);
        }
      } else {
        showSnackBar("Check Connection Or Try Later");
      }
    } catch (e) {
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

  void navigateToAnotherScreen() {
    if (prefs.getString("login") == "1") {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => DashboardScreen()));
    } else {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => LoginScreen()));
    }
  }
}
