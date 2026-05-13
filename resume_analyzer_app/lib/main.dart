import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:firebase_core/firebase_core.dart';
import 'login_screen.dart';
import 'firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      home: FirebaseAuth.instance.currentUser == null
    ? LoginScreen()
    : ResumeAnalyzerScreen(),
    );
  }
}

class ResumeAnalyzerScreen extends StatefulWidget {

  @override
  State<ResumeAnalyzerScreen> createState() =>
      _ResumeAnalyzerScreenState();
}

class _ResumeAnalyzerScreenState
    extends State<ResumeAnalyzerScreen> {

  File? selectedFile;

  TextEditingController jobController =
      TextEditingController();

  Map<String, dynamic>? result;

  bool isLoading = false;

  Future pickFile() async {

    try {

      FilePickerResult? result =
          await FilePicker.platform.pickFiles(

        type: FileType.custom,

        allowedExtensions: ['pdf'],
      );

      if (result != null) {

        setState(() {

          selectedFile =
              File(result.files.single.path!);

        });

        ScaffoldMessenger.of(context).showSnackBar(

          SnackBar(
            content: Text("PDF Selected"),
          ),
        );
      }

    } catch (e) {

      print(e);

      ScaffoldMessenger.of(context).showSnackBar(

        SnackBar(
          content: Text("File Picker Error"),
        ),
      );
    }
  }

  Future analyzeResume() async {

    if (selectedFile == null) return;

    setState(() {

      isLoading = true;
    });

    try {

      var request = http.MultipartRequest(

        'POST',

       Uri.parse(
  "https://resume-analyzer-backend-9qnc.onrender.com/analyze",
),
      );

      request.files.add(

        await http.MultipartFile.fromPath(

          'resume',

          selectedFile!.path,
        ),
      );

      request.fields['job_description'] =
          jobController.text;

      var response = await request.send();

      var responseData =
          await response.stream.bytesToString();

      setState(() {

        result = jsonDecode(responseData);

      });

    } catch (e) {

      print(e);
    }

    setState(() {

      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

     appBar: AppBar(

  title: Text(

    "AI Resume Analyzer",

    style: TextStyle(

      fontWeight: FontWeight.bold,

      color: Colors.white,
    ),
  ),

  centerTitle: true,

  backgroundColor: Colors.deepPurple,

  actions: [

    IconButton(

      onPressed: () async {

        await FirebaseAuth.instance.signOut();

        Navigator.pushReplacement(

          context,

          MaterialPageRoute(

            builder: (context) =>
                LoginScreen(),
          ),
        );
      },

      icon: Icon(
        Icons.logout,
        color: Colors.white,
      ),
    ),
  ],
),

      body: Container(

        decoration: BoxDecoration(

          gradient: LinearGradient(

            colors: [

              Colors.deepPurple.shade100,

              Colors.white,
            ],

            begin: Alignment.topCenter,

            end: Alignment.bottomCenter,
          ),
        ),

        child: Padding(

          padding: EdgeInsets.all(16),

          child: SingleChildScrollView(

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment.stretch,

              children: [

                ElevatedButton.icon(

                  onPressed: pickFile,

                  icon: Icon(Icons.upload_file),

                  label: Text("Upload Resume"),

                  style: ElevatedButton.styleFrom(

                    backgroundColor:
                        Colors.deepPurple,

                    foregroundColor:
                        Colors.white,

                    padding:
                        EdgeInsets.symmetric(
                      vertical: 15,
                    ),

                    shape:
                        RoundedRectangleBorder(

                      borderRadius:
                          BorderRadius.circular(15),
                    ),
                  ),
                ),

                SizedBox(height: 20),

                TextField(

                  controller: jobController,

                  maxLines: 6,

                  decoration: InputDecoration(

                    hintText:
                        "Paste Job Description",

                    filled: true,

                    fillColor: Colors.white,

                    border: OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(15),
                    ),
                  ),
                ),

                SizedBox(height: 20),

                ElevatedButton.icon(

                  onPressed: analyzeResume,

                  icon: Icon(Icons.analytics),

                  label:
                      Text("Analyze Resume"),

                  style: ElevatedButton.styleFrom(

                    backgroundColor:
                        Colors.deepPurple,

                    foregroundColor:
                        Colors.white,

                    padding:
                        EdgeInsets.symmetric(
                      vertical: 15,
                    ),

                    shape:
                        RoundedRectangleBorder(

                      borderRadius:
                          BorderRadius.circular(15),
                    ),
                  ),
                ),

                SizedBox(height: 30),

                if (isLoading)

                  Center(

                    child:
                        CircularProgressIndicator(),
                  ),

                if (result != null)

                  Card(

                    elevation: 10,

                    shape:
                        RoundedRectangleBorder(

                      borderRadius:
                          BorderRadius.circular(20),
                    ),

                    child: Padding(

                      padding:
                          EdgeInsets.all(20),

                      child: Column(

                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [

                          Center(

                            child:
                                CircularPercentIndicator(

                              radius: 80,

                              lineWidth: 15,

                              percent:
                                  result![
                                          'match_percentage'] /
                                      100,

                              animation: true,

                              circularStrokeCap:
                                  CircularStrokeCap
                                      .round,

                              progressColor:
                                  Colors.deepPurple,

                              backgroundColor:
                                  Colors.deepPurple
                                      .shade100,

                              center: Column(

                                mainAxisAlignment:
                                    MainAxisAlignment
                                        .center,

                                children: [

                                  Text(

                                    "${result!['match_percentage']}%",

                                    style:
                                        TextStyle(

                                      fontSize: 28,

                                      fontWeight:
                                          FontWeight
                                              .bold,
                                    ),
                                  ),

                                  Text("Job Match"),
                                ],
                              ),
                            ),
                          ),

                          SizedBox(height: 30),

                          Text(

                            "ATS Score",

                            style: TextStyle(

                              fontSize: 20,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 15),

                          Center(

                            child:
                                CircularPercentIndicator(

                              radius: 65,

                              lineWidth: 12,

                              percent:
                                  result![
                                          'ats_score'] /
                                      100,

                              animation: true,

                              circularStrokeCap:
                                  CircularStrokeCap
                                      .round,

                              progressColor:
                                  Colors.green,

                              backgroundColor:
                                  Colors.green
                                      .shade100,

                              center: Column(

                                mainAxisAlignment:
                                    MainAxisAlignment
                                        .center,

                                children: [

                                  Text(

                                    "${result!['ats_score']}%",

                                    style:
                                        TextStyle(

                                      fontSize: 22,

                                      fontWeight:
                                          FontWeight
                                              .bold,
                                    ),
                                  ),

                                  Text("ATS"),
                                ],
                              ),
                            ),
                          ),

                          SizedBox(height: 25),

                          Text(

                            "ATS Checks",

                            style: TextStyle(

                              fontSize: 18,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 10),

                          ...List.generate(

                            result!['ats_checks']
                                .length,

                            (index) => Padding(

                              padding:
                                  EdgeInsets.symmetric(
                                vertical: 4,
                              ),

                              child: Row(

                                children: [

                                  Icon(

                                    Icons
                                        .check_circle,

                                    color:
                                        Colors.green,
                                  ),

                                  SizedBox(width: 10),

                                  Expanded(

                                    child: Text(

                                      result![
                                              'ats_checks']
                                          [index],

                                      style:
                                          TextStyle(
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          SizedBox(height: 25),

                          Text(

                            "Resume Score: ${result!['resume_score']}",

                            style: TextStyle(

                              fontSize: 20,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 25),

                          Text(

                            "Matched Skills",

                            style: TextStyle(

                              fontSize: 18,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 10),

                          Wrap(

                            spacing: 10,

                            runSpacing: 10,

                            children: List.generate(

                              result![
                                      'matched_skills']
                                  .length,

                              (index) => Chip(

                                backgroundColor:
                                    Colors.green
                                        .shade100,

                                label: Text(

                                  result![
                                          'matched_skills']
                                      [index],
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: 25),

                          Text(

                            "Missing Skills",

                            style: TextStyle(

                              fontSize: 18,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 10),

                          Wrap(

                            spacing: 10,

                            runSpacing: 10,

                            children: List.generate(

                              result![
                                      'missing_skills']
                                  .length,

                              (index) => Chip(

                                backgroundColor:
                                    Colors.red
                                        .shade100,

                                label: Text(

                                  result![
                                          'missing_skills']
                                      [index],
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: 25),

                          Text(

                            "AI Summary",

                            style: TextStyle(

                              fontSize: 18,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 10),

                          Container(

                            padding:
                                EdgeInsets.all(15),

                            decoration:
                                BoxDecoration(

                              color: Colors
                                  .deepPurple
                                  .shade50,

                              borderRadius:
                                  BorderRadius
                                      .circular(15),
                            ),

                            child: Text(

                              result!['summary'],

                              style: TextStyle(
                                fontSize: 16,
                              ),
                            ),
                          ),

                          SizedBox(height: 25),

                          Text(

                            "Recommendations",

                            style: TextStyle(

                              fontSize: 18,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 10),

                          ...List.generate(

                            result![
                                    'recommendations']
                                .length,

                            (index) => Padding(

                              padding:
                                  EdgeInsets.symmetric(
                                vertical: 4,
                              ),

                              child: Text(

                                "• ${result!['recommendations'][index]}",

                                style: TextStyle(
                                  fontSize: 16,
                                ),
                              ),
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
    );
  }
}