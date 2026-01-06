import 'dart:convert';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gmda_attendance_app_flutter/models/DepartmentModel.dart';
import 'package:gmda_attendance_app_flutter/models/DivisionModel.dart';
import 'package:gmda_attendance_app_flutter/models/LocationModel.dart';
import 'package:http/http.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';

import '../app_utils/ColorFile.dart';
import '../app_utils/constants.dart';
import '../models/DesignationModel.dart';

class UserRegisterScreen extends StatefulWidget {
  const UserRegisterScreen({Key? key}) : super(key: key);

  @override
  State<UserRegisterScreen> createState() => _UserRegisterScreenState();
}

class _UserRegisterScreenState extends State<UserRegisterScreen> {
  int activeStepIndex = 0;
  bool whatsappBool = false;
  TextEditingController fullNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController employeeIDController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  List<DepartmentModel> listOfAllDepartment = [];
  List<DivisionModel> listOfAllDivision = [];
  List<LocationModel> listOfAllLocation = [];
  List<DesignationModel> listOfDesignation = [];
  var _selectedDepartment;

  var _selectedDivison;

  var _selectedLocation;
  var _selectedDesignation;
  bool divisonVisible = false;
  File? _image;
  final picker = ImagePicker();
  String _base64String = "";
  bool employeeIdCheck = false;
  File? _video;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    manageRequiredData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Card(
                  color: Colors.blueAccent,
                  child: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            Text(
                              "Register",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: Colors.white),
                            ),
                            Text(
                              "Fill Your Proper Details For Registration",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  fontFamily: 'mono',
                                  color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: GestureDetector(
                              onTap: () {
                                showOptions();
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    borderRadius: BorderRadius.circular(8.0)),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Center(
                                        child: _image == null
                                            ? const Image(
                                                image: AssetImage(
                                                    'assets/user.png'),
                                                height: 90,
                                                width: 100,
                                              )
                                            : Image.file(
                                                _image!,
                                                width: 90,
                                                height: 100,
                                              ),
                                      ),
                                      const Padding(
                                        padding: EdgeInsets.all(8.0),
                                        child: Text(
                                          "Your Profile *",
                                          style: TextStyle(
                                              color: Colors.blue,
                                              fontSize: 10.0,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'mono'),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Text(
                        "Full Name *",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12.0,
                            fontFamily: 'mono',
                            color: Colors.blue),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: TextField(
                          controller: fullNameController,
                          decoration: const InputDecoration(
                              labelStyle:
                                  TextStyle(fontSize: 13, fontFamily: 'mono'),
                              hintText: "Enter Full Name",
                              labelText: "Full Name",
                              border: OutlineInputBorder()),
                        ),
                      ),
                      const Text(
                        "📧 Email ID*",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12.0,
                            fontFamily: 'mono',
                            color: Colors.blue),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: TextField(
                          controller: emailController,
                          decoration: const InputDecoration(
                              labelStyle:
                                  TextStyle(fontSize: 13, fontFamily: 'mono'),
                              hintText: "Enter Email",
                              labelText: "Email",
                              border: OutlineInputBorder()),
                        ),
                      ),
                      Text(
                        "📅 Date Of Birth *",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12.0,
                            fontFamily: 'mono',
                            color: AppColorFile.colorGreen),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextField(
                          controller: dateController,
                          onTap: () async {
                            DateTime? pickupDate = await showDatePicker(
                                context: context,
                                firstDate: DateTime(1950),
                                lastDate: DateTime.now(),
                                initialDate: DateTime.now());
                            if (pickupDate != null) {
                              String formattedDate =
                                  DateFormat('MM/dd/yyyy').format(pickupDate);
                              print(formattedDate);
                              setState(() {
                                dateController.text = formattedDate;
                              });
                            }
                          },
                          readOnly: true,
                          decoration: const InputDecoration(
                              labelText: "DOB",
                              labelStyle:
                                  TextStyle(fontSize: 12, fontFamily: 'mono'),
                              border: OutlineInputBorder()),
                        ),
                      ),
                      const Text(
                        "📱 Phone Number *",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12.0,
                            fontFamily: 'mono',
                            color: Colors.blue),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: TextField(
                          maxLength: 10,
                          keyboardType: TextInputType.phone,
                          controller: phoneController,
                          decoration: const InputDecoration(
                              labelStyle:
                                  TextStyle(fontSize: 13, fontFamily: 'mono'),
                              hintText: "Enter Mobile No",
                              labelText: "Mobile No",
                              border: OutlineInputBorder()),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Employee ID *",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 12.0,
                                fontFamily: 'mono',
                                color: Colors.blue),
                          ),
                          Row(
                            children: [
                              Checkbox(
                                  checkColor: Colors.white,
                                  value: whatsappBool,
                                  onChanged: (value) {
                                    setState(() {
                                      whatsappBool = value!;
                                      if (whatsappBool) {
                                        employeeIDController.text =
                                            phoneController.text;
                                      } else {
                                        employeeIDController.text = "";
                                      }
                                    });
                                  }),
                              const Text(
                                "No Employee ID",
                                style: TextStyle(
                                    fontFamily: 'mono',
                                    fontSize: 10.0,
                                    fontWeight: FontWeight.bold),
                              )
                            ],
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: TextField(
                          controller: employeeIDController,
                          decoration: const InputDecoration(
                              labelStyle:
                                  TextStyle(fontSize: 13, fontFamily: 'mono'),
                              hintText: "Enter Employee ID",
                              labelText: "Enter Employee ID",
                              border: OutlineInputBorder()),
                        ),
                      ),
                      const Text(
                        "🔐 Your Password *",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12.0,
                            fontFamily: 'mono',
                            color: Colors.blue),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: TextField(
                          controller: passwordController,
                          decoration: const InputDecoration(
                              labelStyle:
                                  TextStyle(fontSize: 13, fontFamily: 'mono'),
                              hintText: "Create Password",
                              labelText: "Password",
                              border: OutlineInputBorder()),
                        ),
                      ),
                      const Text(
                        "Select Your Department *",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12.0,
                            fontFamily: 'mono',
                            color: Colors.blue),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: DropdownButton<String>(
                                  hint: const Text("Select Department Name"),
                                  value: _selectedDepartment,
                                  isExpanded: true,
                                  icon: const Icon(Icons.arrow_downward),
                                  elevation: 16,
                                  style: const TextStyle(
                                      color: Colors.deepPurple,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'mono'),
                                  onChanged: (String? value) async {
                                    // This is called when the user selects an item.
                                    listOfAllDivision =
                                        await getDivisonNameAccordingToDepartment(
                                            value!);
                                    setState(() {
                                      _selectedDepartment = value;
                                      _selectedDivison = null;
                                      divisonVisible = true;
                                    });
                                  },
                                  items: listOfAllDepartment.map((value) {
                                    return DropdownMenuItem<String>(
                                      value: value.departmentCode.toString(),
                                      child: Text(value.departmentName),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Visibility(
                          visible: divisonVisible,
                          child: Container(
                            color: Colors.grey.shade100,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                const Text(
                                  "Select Your Division *",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12.0,
                                      fontFamily: 'mono',
                                      color: Colors.blue),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Container(
                                    height: 50,
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade50,
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: DropdownButton<String>(
                                            hint: const Text(
                                                "Select Division Name"),
                                            value: _selectedDivison,
                                            isExpanded: true,
                                            icon: const Icon(
                                                Icons.arrow_downward),
                                            elevation: 16,
                                            style: const TextStyle(
                                                color: Colors.deepPurple,
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: 'mono'),
                                            onChanged: (String? value) async {
                                              // This is called when the user selects an item.
                                              setState(() {
                                                _selectedDivison = value;
                                              });
                                            },
                                            items:
                                                listOfAllDivision.map((value) {
                                              return DropdownMenuItem<String>(
                                                value: value.div_code.toString(),
                                                child: Text(value.div_name),
                                              );
                                            }).toList(),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const Text(
                        "Select Working Location *",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12.0,
                            fontFamily: 'mono',
                            color: Colors.blue),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: DropdownButton<String>(
                                  hint: const Text("Select Working Location"),
                                  value: _selectedLocation,
                                  isExpanded: true,
                                  icon: const Icon(Icons.arrow_downward),
                                  elevation: 16,
                                  style: const TextStyle(
                                      color: Colors.deepPurple,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'mono'),
                                  onChanged: (String? value) async {
                                    // This is called when the user selects an item.
                                    setState(() {
                                      _selectedLocation = value;
                                    });
                                  },
                                  items: listOfAllLocation.map((value) {
                                    return DropdownMenuItem<String>(
                                      value: value.location_code.toString(),
                                      child: Text(value.location_name),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const Text(
                        "Select Designation *",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12.0,
                            fontFamily: 'mono',
                            color: Colors.blue),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: DropdownButton<String>(
                                  hint: const Text("Select Designation"),
                                  value: _selectedDesignation,
                                  isExpanded: true,
                                  icon: const Icon(Icons.arrow_downward),
                                  elevation: 16,
                                  style: const TextStyle(
                                      color: Colors.deepPurple,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'mono'),
                                  onChanged: (String? value) async {
                                    // This is called when the user selects an item.
                                    setState(() {
                                      _selectedDesignation = value;
                                    });
                                  },
                                  items: listOfDesignation.map((value) {
                                    return DropdownMenuItem<String>(
                                      value: value.desgn_id.toString(),
                                      child: Text(value.desgn_name),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              minimumSize: const Size.fromHeight(50)),
                          onPressed: () {
                            if (_image == null) {
                              showSnackBar("Image is required");
                            } else if (fullNameController.text.isEmpty) {
                              showSnackBar("Full Name is required");
                            } else if (emailController.text.isEmpty) {
                              showSnackBar("Email Id is required");
                            } else if (phoneController.text.isEmpty) {
                              showSnackBar("Phone Number is required");
                            } else if (dateController.text.isEmpty) {
                              showSnackBar("Date of Birth Required");
                            } else if (employeeIDController.text.isEmpty) {
                              showSnackBar("Employee Id is required");
                            } else if (_selectedDesignation==null) {
                              showSnackBar("Designation is required");
                            } else if (passwordController.text.isEmpty) {
                              showSnackBar("Password is required");
                            } else if (passwordController.text.length < 6) {
                              showSnackBar("Minimum 6 character required");
                            } else if (_selectedDepartment == null) {
                              showSnackBar("Department Name is Required");
                            } else if (_selectedDivison == null) {
                              showSnackBar("Division Name is required");
                            } else if (_selectedLocation == null) {
                              showSnackBar("Location Is Required");
                            } else {
                              registerUser();
                            }
                          },
                          child: const Text(
                            "Register",
                            style: TextStyle(
                                fontSize: 14.0, fontWeight: FontWeight.bold),
                          ))
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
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

  void showLoadingDialog(BuildContext context, String msg) {
    AlertDialog alertDialog = AlertDialog(
      content: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset('assets/waiting.json', height: 70, width: 70),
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

  Future<List<DepartmentModel>> getDepartmentNameList() async {
    try {
      final Response response = await get(
        Uri.parse("${BASE_URL_STAGGING}getDepartmentName"),
        headers: {
          "Content-Type": "application/x-www-form-urlencoded",
        },
      );
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        var apiBool = data['responseType'];
        if (apiBool == "success") {
          List categoryList = data['responseData'];
          if (categoryList.isNotEmpty) {
            return categoryList
                .map((e) => DepartmentModel.fromJson(e))
                .toList();
          } else {
            return [];
          }
        } else {
          return [];
        }
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }

  Future<List<DesignationModel>> getDesignationList() async {
    try {
      final Response response = await post(
        Uri.parse("${BASE_URL_STAGGING}getDesignationName"),
        headers: {
          "Content-Type": "application/x-www-form-urlencoded",
        },
      );
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        var apiBool = data['responseType'];
        if (apiBool == "success") {
          List categoryList = data['responseData'];
          if (categoryList.isNotEmpty) {
            return categoryList
                .map((e) => DesignationModel.fromJson(e))
                .toList();
          } else {
            return [];
          }
        } else {
          return [];
        }
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }

  Future<List<LocationModel>> getLocationNameList() async {
    try {
      final Response response = await get(
        Uri.parse("${BASE_URL_STAGGING}getWorkingLocation"),
        headers: {
          "Content-Type": "application/x-www-form-urlencoded",
        },
      );
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        var apiBool = data['responseType'];
        if (apiBool=="success") {
          List categoryList = data['responseData'];
          if (categoryList.isNotEmpty) {
            return categoryList.map((e) => LocationModel.fromJson(e)).toList();
          } else {
            return [];
          }
        } else {
          return [];
        }
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }

  void manageRequiredData() async {
    listOfAllDepartment = await getDepartmentNameList();
    listOfAllLocation = await getLocationNameList();
    listOfDesignation = await getDesignationList();
    setState(() {});
  }

  Future<List<DivisionModel>> getDivisonNameAccordingToDepartment(
      String _selectedDepartment) async {
    try {
      final Response response = await post(
          Uri.parse("${BASE_URL_STAGGING}getDivisionName"),
          headers: {
            "Content-Type": "application/x-www-form-urlencoded",
          },
          body: {
            "dept_id": _selectedDepartment
          });
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        var apiBool = data['responseType'];
        if (apiBool == "success") {
          List categoryList = data['responseData'];
          if (categoryList.isNotEmpty) {
            return categoryList.map((e) => DivisionModel.fromJson(e)).toList();
          } else {
            return [];
          }
        } else {
          return [];
        }
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }


  Future showOptions() async {
    showCupertinoModalPopup(
      context: context,
      builder: (context) => CupertinoActionSheet(
        actions: [
          CupertinoActionSheetAction(
            child: const Text('Photo Gallery'),
            onPressed: () {
              // close the options modal
              Navigator.of(context).pop();
              // get image from gallery
              getImageFromGallery();
            },
          ),
          CupertinoActionSheetAction(
            child: const Text('Camera'),
            onPressed: () {
              // close the options modal
              Navigator.of(context).pop();
              // get image from camera
              getImageFromCamera();
            },
          ),
        ],
      ),
    );
  }

  //Image Picker function to get image from gallery
  Future getImageFromGallery() async {
    final XFile? pickedFile = await picker.pickImage(
        source: ImageSource.gallery,
        maxHeight: 480,
        maxWidth: 640,
        imageQuality: 50);
    if (pickedFile != null) {
      _image = File(pickedFile.path);
    }
    setState(() {});
  }

  //Image Picker function to get image from camera
  Future getImageFromCamera() async {
    final XFile? pickedFile = await picker.pickImage(
        source: ImageSource.camera,
        maxHeight: 480,
        maxWidth: 640,
        imageQuality: 50);
    if (pickedFile != null) {
      _image = File(pickedFile.path);
    }

    setState(() {});
  }

  void registerUser() async {
    showLoadingDialog(context, "Register Your Profile");

    //
    // print("emp_id${employeeIDController.text}");
    // print("fullNameController ${fullNameController.text}");
    // print("phoneController ${phoneController.text}");
    // print("passwordController ${passwordController.text}");
    // print("dateController ${dateController.text}");
    // print("emailController ${emailController.text}");
    // print("_selectedLocation ${_selectedLocation}");
    // print("_selectedDepartment ${_selectedDepartment}");
    // print("_selectedDivison ${_selectedDivison}");
    // print("_selectedDesignation ${_selectedDesignation}");
    try {
      final bytes = File(_image!.path).readAsBytesSync();
      String base64Image = base64Encode(bytes);

      Response response =
          await post(Uri.parse("${BASE_URL_STAGGING}registerUser"), headers: {
        "Content-Type": "application/x-www-form-urlencoded",
      }, body: {
        "emp_id": employeeIDController.text,
        "name": fullNameController.text,
        "mobile": phoneController.text,
        "work_location_code": _selectedLocation,
        "dept_id": _selectedDepartment,
        "div_id": _selectedDivison,
        "designation": _selectedDesignation,
        "password": passwordController.text,
        "dob": dateController.text,
        "image": base64Image,
        "email_id": emailController.text,
      });
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
print(data);
        String message = data['responseType'];
        var responseMsg = data['responseMsg'];

        String msg = responseMsg['msg'];
        if (message == "success") {
          showSnackBar(msg);
          if (!mounted) return;
          Navigator.pop(context);
          Navigator.pop(context);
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
}
