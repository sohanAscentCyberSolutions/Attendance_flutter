// ignore_for_file: non_constant_identifier_names

import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gmda_attendance_app_flutter/screens/dashboard_screen.dart';
import 'package:gmda_attendance_app_flutter/screens/forget_password_screen.dart';
import 'package:gmda_attendance_app_flutter/screens/user_register_screen.dart';
import 'package:http/http.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../app_utils/constants.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  int selectedTool = -1;
  List<dynamic> tools = [
    {
      'image': 'assets/register.png',
      'selected_image': 'assets/register.png',
      'name': 'NEW USER',
      'description': "Create Account And Mark Your Attendance"
    }
  ];
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  late SharedPreferences prefs;


  @override
  void initState() {
    // TODO: implement initState
    loadSP();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
          child: SingleChildScrollView(
            child: Stack(
        children: [
            Align(
              alignment: FractionalOffset.center,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/app_logo.png',
                      height: 100,
                    ),
                    const Text(
                      "Welcome Back ",
                      style: TextStyle(
                        color: Colors.blue,
                        fontFamily: 'mono',
                        fontWeight: FontWeight.bold,
                        fontSize: 24.0,
                      ),
                    ),
                    const Text(
                      "LOGIN TO CONTINUE ",
                      style: TextStyle(
                        fontStyle: FontStyle.normal,
                        color: Colors.grey,
                        fontFamily: 'mono',
                        fontSize: 14.0,
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Card(
                      elevation: 2.0,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              TextFormField(

                                controller: nameController,
                                decoration: const InputDecoration(
                                    labelText: "Enter ID",
                                    hintText: "Enter Your ID",
                                    icon: Icon(Icons.person)),
                              ),
                              TextFormField(
                                obscureText: true,
                                controller: passwordController,
                                decoration: const InputDecoration(
                                    labelText: "Password",
                                    hintText: "Enter Your Key",
                                    icon: Icon(Icons.lock)),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                           GestureDetector(
                             onTap: (){
                               Navigator.push(context,
                                   MaterialPageRoute(builder: (context) => const ForgetPasswordScreen()));
                             },
                             child: const Row(
                               mainAxisAlignment: MainAxisAlignment.end,
                               children: [
                                 Padding(
                                   padding: EdgeInsets.all(8.0),
                                   child: Text("Forget Password",
                                     style: TextStyle(
                                         fontWeight: FontWeight.bold,
                                         fontSize: 14.0
                                     ),
                                   ),
                                 ),
                               ],
                             ),
                           ),
                              SizedBox(
                                width: 180,
                                child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                        primary: Colors.blue),
                                    onPressed: () {
                                      if (nameController.text
                                          .toString()
                                          .isEmpty) {
                                        showSnackBar("Enter Registered No");
                                      } else if (passwordController.text
                                          .toString()
                                          .isEmpty) {
                                        showSnackBar("Enter Password");
                                      } else {
                                        login_check(
                                            nameController.text.toString(),
                                            passwordController.text.toString());
                                      }
                                    },
                                    child: const Text(
                                      "Login",
                                      style: TextStyle(
                                          fontFamily: 'mono', fontSize: 15.0),
                                    )),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10.0,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          SizedBox(
                            height: MediaQuery.of(context).size.height * 0.4,
                            child: ListView.builder(
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      selectedTool = index;
                                      if (selectedTool == 0) {
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    const UserRegisterScreen()));
                                      }
                                    });
                                  },
                                  child: AnimatedContainer(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20, vertical: 10),
                                    margin: const EdgeInsets.only(bottom: 20),
                                    duration: const Duration(milliseconds: 500),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                          color: selectedTool == index
                                              ? Colors.blue
                                              : Colors.white.withOpacity(0),
                                          width: 1),
                                      boxShadow: [
                                        selectedTool == index
                                            ? BoxShadow(
                                                color: Colors.green.shade100,
                                                offset: const Offset(0, 3),
                                                blurRadius: 10)
                                            : BoxShadow(
                                                color: Colors.grey.shade200,
                                                offset: const Offset(0, 3),
                                                blurRadius: 10)
                                      ],
                                    ),
                                    child: Row(
                                      children: [
                                        selectedTool == index
                                            ? Image.asset(
                                                tools[index]['selected_image'],
                                                width: 50,
                                              )
                                            : Image.asset(
                                                tools[index]['image'],
                                                width: 50,
                                              ),
                                        const SizedBox(
                                          width: 20,
                                        ),
                                        Expanded(
                                            child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              tools[index]['name'],
                                              style: TextStyle(
                                                color: Colors.blue.shade400,
                                                fontSize: 14,
                                                fontFamily: 'mono',
                                              ),
                                            ),
                                            Text(
                                              tools[index]['description'],
                                              style: TextStyle(
                                                color: Colors.grey.shade600,
                                                fontFamily: 'mono',
                                                fontSize: 10,
                                              ),
                                            )
                                          ],
                                        )),
                                        Icon(
                                          Icons.check_circle,
                                          color: selectedTool == index
                                              ? Colors.green
                                              : Colors.white,
                                        )
                                      ],
                                    ),
                                  ),
                                );
                              },
                              itemCount: tools.length,
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            )
        ],
      ),
          )),
    );
  }

  void loadSP() async {
    prefs = await SharedPreferences.getInstance();
  }

  void login_check(String mobile, String pass) async {
    showLoadingDialog(context, "Logging You");
    try {
      Response response =
          await post(Uri.parse("${BASE_URL_STAGGING}loginUser"), headers: {
        "Content-Type": "application/x-www-form-urlencoded",
      }, body: {
        "emp_id": mobile,
        "emp_pwd": pass
      });
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());

        String message = data['responseType'];
        var responseMsg = data['responseMsg'];

        String msg = responseMsg['msg'];
        if (message == "success") {
          var dataObject = data['responseData'];
          prefs.setString("emp_id", dataObject['emp_id'] ?? "");
          prefs.setString("emp_name", dataObject['emp_name'] ?? "");
          prefs.setString("division", dataObject['division'] ?? "");
          prefs.setString("department", dataObject['department'] ?? "");
          prefs.setString("designation", dataObject['designation'] ?? "");
          prefs.setString("emp_role", dataObject['emp_role'] ?? "");
          prefs.setString("base_image", dataObject['image'] ?? "");
          prefs.setString("login", "1");
          prefs.setString("user_token", data['token']);
          showSnackBar(msg);
          if(!mounted)return;
          Navigator.pop(context);
          Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (context) => const DashboardScreen()));
        } else {
          showSnackBar(msg);
          if(!mounted)return;
          Navigator.pop(context);
        }
      } else {
        if(!mounted)return;
        Navigator.pop(context);
        showSnackBar("Check Connection Or Try Later");
      }
    } catch (e) {
      Navigator.pop(context);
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
}
