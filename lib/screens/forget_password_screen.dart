import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:lottie/lottie.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../app_utils/constants.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({Key? key}) : super(key: key);

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  TextEditingController mobileNumberController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  late SharedPreferences prefs;

  var OtpViewVisible = false;
  var mainViewVisible = true;
  var passwordViewVisible = false;
  var userOtp = "";

  @override
  void initState() {
    // TODO: implement initState
    setUpFunction();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Visibility(
            visible: mainViewVisible,
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    const Text(
                      "OTP VERIFICATION",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.blueAccent,
                          fontFamily: 'mono'),
                    ),
                    const Text(
                      "We are sending OTP on your mobile number for password reset.",
                      style: TextStyle(
                          fontWeight: FontWeight.normal,
                          fontSize: 12,
                          fontFamily: 'mono',
                          color: Colors.blueAccent),
                    ),
                    TextFormField(
                      keyboardType: TextInputType.number,
                      controller: mobileNumberController,
                      decoration: const InputDecoration(
                          labelText: "Enter Mobile Number",
                          hintText: "Enter Mobile Number",
                          icon: Icon(Icons.person)),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    ElevatedButton(
                        style: ElevatedButton.styleFrom(primary: Colors.blue),
                        onPressed: () {
                          if (mobileNumberController.text.isEmpty) {
                            showSnackBar("Mobile Number is Required");
                          } else if (mobileNumberController.text.length < 10) {
                            showSnackBar("Valid Mobile Number is Required");
                          } else {
                            checkUser();
                          }
                        },
                        child: const Text(
                          "Send OTP",
                          style: TextStyle(fontFamily: 'mono', fontSize: 15.0),
                        )),
                  ],
                ),
              ),
            ),
          ),
          Visibility(
            visible: OtpViewVisible,
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text(
                          "OTP VERIFICATION",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const Text(
                      "Your ID",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.blueAccent),
                    ),
                    Text(
                      mobileNumberController.text,
                      style: const TextStyle(
                          fontSize: 13, fontWeight: FontWeight.bold),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: PinCodeTextField(
                        appContext: context,
                        length: 5,
                        keyboardType: TextInputType.number,
                        backgroundColor: Colors.white10,
                        obscureText: false,
                        animationType: AnimationType.slide,
                        pinTheme: PinTheme(
                            errorBorderColor: Colors.grey,
                            activeColor: Colors.blueAccent,
                            shape: PinCodeFieldShape.box,
                            borderRadius: BorderRadius.circular(5),
                            fieldHeight: 50,
                            fieldWidth: 40),
                        enableActiveFill: true,
                        beforeTextPaste: (text) {
                          return true;
                        },
                        onChanged: (String value) {
                          userOtp = value;
                        },
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ElevatedButton(
                            style:
                                ElevatedButton.styleFrom(primary: Colors.blue),
                            onPressed: () {
                              setState(() {
                                mainViewVisible = true;
                                passwordViewVisible = false;
                                OtpViewVisible = false;
                              });
                            },
                            child: const Text(
                              "Back",
                              style:
                                  TextStyle(fontFamily: 'mono', fontSize: 15.0),
                            )),
                        ElevatedButton(
                            style:
                                ElevatedButton.styleFrom(primary: Colors.blue),
                            onPressed: () {
                              if (userOtp.isEmpty) {
                                showSnackBar("OTP Is Required");
                              } else {
                                validOtpAndResetPassword();
                              }
                            },
                            child: const Text(
                              "Verify OTP",
                              style:
                                  TextStyle(fontFamily: 'mono', fontSize: 15.0),
                            ))
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
          Visibility(
            visible: passwordViewVisible,
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text(
                      "RESET PASSWORD ",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.blueAccent),
                    ),
                    const Text(
                      "Please set your new password for login into App",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: Colors.blueAccent),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        controller: passwordController,
                        decoration: const InputDecoration(
                            labelText: "New Password",
                            hintText: "Enter New Password",
                            icon: Icon(Icons.person)),
                      ),
                    ),
                    ElevatedButton(
                        style: ElevatedButton.styleFrom(primary: Colors.blue),
                        onPressed: () {
                          if (passwordController.text.isEmpty) {
                            showSnackBar("New Password is Required");
                          } else if (passwordController.text.length < 6) {
                            showSnackBar("Minimum 6 Character Required");
                          } else {
                            updateNewPassword();
                          }
                        },
                        child: const Text(
                          "RESET PASSWORD",
                          style: TextStyle(fontFamily: 'mono', fontSize: 15.0),
                        )),
                  ],
                ),
              ),
            ),
          )
        ],
      )),
    );
  }

  void showSnackBar(String msg) {
    final snackBar = SnackBar(
      content: Text(msg),
      behavior: SnackBarBehavior.floating,
      dismissDirection: DismissDirection.startToEnd,
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  void checkUser() async {
    showLoadingDialog(context, "Checking You");
    try {
      Response response =
          await post(Uri.parse("${BASE_URL_STAGGING}checkUserExist"), headers: {
        "Content-Type": "application/x-www-form-urlencoded",
      }, body: {
        "mobile": mobileNumberController.text,
      });
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        String message = data['responseType'];
        var responseMsg = data['responseMsg'];
        String msg = responseMsg['msg'];
        if (message == "success") {
          if (msg == "User Exists") {
            var responseData = data['responseData'];
            prefs.setString("emp_id", responseData['emp_id']);
            print(data);
            if (!mounted) return;
            Navigator.pop(context);
            sendOTPToUser();
          }
        } else {
          showSnackBar(msg);
          if (!mounted) return;
          Navigator.pop(context);
        }
      } else {
        if (!mounted) return;
        Navigator.pop(context);
        showSnackBar("Check Connection Or Try Later");
      }
    } catch (e) {
      Navigator.pop(context);
      showSnackBar("Something Went Wrong ${e.toString()}");
    }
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

  void validOtpAndResetPassword() async {
    showLoadingDialog(context, "Verifying OTP");
    try {
      Response response = await post(
          Uri.parse("${ONE_MAP_DEPTS_URL}smsapi/query/verify_otp_nonuser"),
          headers: {
            "Content-Type": "application/x-www-form-urlencoded",
          },
          body: {
            "mobile": mobileNumberController.text,
            "otp": userOtp
          });
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        print(data);
        String message = data['responseType'];
        var responseMsg = data['responseMsg'];
        String msg = responseMsg['msg'];
        if (message == "success") {
          if (msg == "OTP matched") {
            if (!mounted) return;
            Navigator.pop(context);
            setState(() {
              OtpViewVisible = false;
              mainViewVisible = false;
              passwordViewVisible = true;
            });
          }
        } else {
          showSnackBar(msg);
          if (!mounted) return;
          Navigator.pop(context);
        }
      } else {
        if (!mounted) return;
        Navigator.pop(context);
        showSnackBar("Check Connection Or Try Later");
      }
    } catch (e) {
      Navigator.pop(context);
      showSnackBar("Something Went Wrong ${e.toString()}");
    }
  }

  void sendOTPToUser() async {
    showLoadingDialog(context, "Sending OTP");
    try {
      Response response = await post(
          Uri.parse("${ONE_MAP_DEPTS_URL}smsapi/query/send_otp_nonuser"),
          headers: {
            "Content-Type": "application/x-www-form-urlencoded",
          },
          body: {
            "mobile": mobileNumberController.text,
          });
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        print(data);
        String message = data['responseType'];
        var responseMsg = data['responseMsg'];
        String msg = responseMsg['msg'];
        if (message == "success") {
          if (msg == "OTP sent!") {
            if (!mounted) return;
            Navigator.pop(context);
            setState(() {
              OtpViewVisible = true;
              mainViewVisible = false;
            });
          }
        } else {
          showSnackBar(msg);
          if (!mounted) return;
          Navigator.pop(context);
        }
      } else {
        if (!mounted) return;
        Navigator.pop(context);
        showSnackBar("Check Connection Or Try Later");
      }
    } catch (e) {
      Navigator.pop(context);
      showSnackBar("Something Went Wrong ${e.toString()}");
    }
  }

  void updateNewPassword() async {
    showLoadingDialog(context, "Updating Password");
    print(passwordController.text.toString());
    try {
      Response response =
          await put(Uri.parse("${BASE_URL_STAGGING}changePassword"), headers: {
        "Content-Type": "application/x-www-form-urlencoded",
      }, body: {
        "emp_id": prefs.getString("emp_id")??"",
        "password": passwordController.text.toString(),
      });
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        String message = data['responseType'];
        var responseMsg = data['responseMsg'];
        String msg = responseMsg['msg'];
        if (message == "success") {
          if (!mounted) return;
          Navigator.pop(context);
          Navigator.pop(context);
          showSnackBar(msg);
        } else {
          showSnackBar(msg);
          if (!mounted) return;
          Navigator.pop(context);
        }
      } else {
        if (!mounted) return;
        Navigator.pop(context);
        showSnackBar("Check Connection Or Try Later");
      }
    } catch (e) {
      Navigator.pop(context);
      showSnackBar("Something Went Wrong ${e.toString()}");
    }
  }

  void setUpFunction() async {
    prefs = await SharedPreferences.getInstance();
  }
}
