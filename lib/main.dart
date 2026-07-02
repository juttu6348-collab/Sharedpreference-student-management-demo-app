import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';

void main() {

  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      home: StudentProfileScreen(),
    );
  }
}

class StudentProfileScreen
    extends StatefulWidget {

  @override
  _StudentProfileScreenState
  createState() =>
      _StudentProfileScreenState();
}

class _StudentProfileScreenState
    extends State<StudentProfileScreen> {

  // CONTROLLERS
  TextEditingController
  nameController =
  TextEditingController();

  TextEditingController
  regController =
  TextEditingController();

  TextEditingController
  departmentController =
  TextEditingController();

  // DISPLAY VARIABLES
  String studentName = "";
  String registration = "";
  String department = "";

  // VALIDATION
  bool isValid() {

    if (nameController.text.isEmpty ||
        regController.text.isEmpty ||
        departmentController.text.isEmpty) {

      showMessage(
          "All fields are required");

      return false;
    }

    return true;
  }

  // SAVE DATA
  Future<void> saveData() async {

    if (!isValid()) return;

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    await prefs.setString(
        'name',
        nameController.text);

    await prefs.setString(
        'registration',
        regController.text);

    await prefs.setString(
        'department',
        departmentController.text);

    showMessage(
        "Data saved successfully");
  }

  // READ DATA
  Future<void> readData() async {

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    setState(() {

      studentName =
          prefs.getString('name') ?? "";

      registration =
          prefs.getString(
              'registration') ??
              "";

      department =
          prefs.getString(
              'department') ??
              "";
    });

    if (studentName.isEmpty) {

      showMessage("No data found");

    } else {

      showMessage(
          "Data loaded successfully");
    }
  }

  // UPDATE DATA
  Future<void> updateData() async {

    if (!isValid()) return;

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    await prefs.setString(
        'name',
        nameController.text);

    await prefs.setString(
        'registration',
        regController.text);

    await prefs.setString(
        'department',
        departmentController.text);

    readData();

    showMessage(
        "Data updated successfully");
  }

  // DELETE DATA
  Future<void> deleteData() async {

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    // REMOVE KEYS
    await prefs.remove('name');

    await prefs.remove('registration');

    await prefs.remove('department');

    // OR USE CLEAR()
    // await prefs.clear();

    setState(() {

      studentName = "";
      registration = "";
      department = "";
    });

    nameController.clear();
    regController.clear();
    departmentController.clear();

    showMessage(
        "Data deleted successfully");
  }

  // SNACKBAR
  void showMessage(String message) {

    ScaffoldMessenger.of(context)
        .showSnackBar(

      SnackBar(
        content: Text(message),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title:
        Text("Shared Preferences App"),

        backgroundColor: Colors.blue,
      ),

      body: SingleChildScrollView(

        child: Padding(

          padding:
          const EdgeInsets.all(16.0),

          child: Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              // NAME FIELD
              TextField(

                controller:
                nameController,

                decoration:
                InputDecoration(

                  labelText:
                  "Student Name",

                  border:
                  OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 15),

              // REGISTRATION FIELD
              TextField(

                controller:
                regController,

                decoration:
                InputDecoration(

                  labelText:
                  "Registration Number",

                  border:
                  OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 15),

              // DEPARTMENT FIELD
              TextField(

                controller:
                departmentController,

                decoration:
                InputDecoration(

                  labelText:
                  "Department",

                  border:
                  OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 20),

              // BUTTONS ROW 1
              Row(

                mainAxisAlignment:
                MainAxisAlignment
                    .spaceEvenly,

                children: [

                  ElevatedButton(

                    onPressed: saveData,

                    child:
                    Text("Save Data"),
                  ),

                  ElevatedButton(

                    onPressed: readData,

                    child:
                    Text("Read Data"),
                  ),
                ],
              ),

              SizedBox(height: 15),

              // BUTTONS ROW 2
              Row(

                mainAxisAlignment:
                MainAxisAlignment
                    .spaceEvenly,

                children: [

                  ElevatedButton(

                    onPressed:
                    updateData,

                    child:
                    Text("Update Data"),
                  ),

                  ElevatedButton(

                    onPressed:
                    deleteData,

                    child:
                    Text("Delete Data"),
                  ),
                ],
              ),

              SizedBox(height: 30),

              // DISPLAY CARD
              Card(

                elevation: 5,

                child: Padding(

                  padding:
                  const EdgeInsets.all(16.0),

                  child: Column(

                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                    children: [

                      Text(

                        "Saved Student Profile",

                        style: TextStyle(

                          fontSize: 22,

                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 15),

                      Text(
                        "Name: $studentName",
                        style:
                        TextStyle(
                            fontSize: 18),
                      ),

                      SizedBox(height: 10),

                      Text(
                        "Registration: $registration",
                        style:
                        TextStyle(
                            fontSize: 18),
                      ),

                      SizedBox(height: 10),

                      Text(
                        "Department: $department",
                        style:
                        TextStyle(
                            fontSize: 18),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}