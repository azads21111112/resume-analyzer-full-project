import 'package:shared_preferences/shared_preferences.dart';

import 'api_service.dart';
import 'main_navigation.dart';
import 'package:flutter/material.dart';



class LoginScreen extends StatefulWidget {

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  TextEditingController emailController =
      TextEditingController();

  TextEditingController passwordController =
      TextEditingController();



  Future<void> login() async {
    try {
      final result = await ApiService.login(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (result["success"] == true) {
        final prefs = await SharedPreferences.getInstance();

        await prefs.setInt("user_id", result["user"]["id"]);
        await prefs.setString("name", result["user"]["name"]);
        await prefs.setString("email", result["user"]["email"]);

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const MainNavigation(),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result["message"]),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Login Failed: $e"),
        ),
      );
    }
  }



  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.white,

      body: SingleChildScrollView(

        child: Column(

          children: [

            Container(

              height: 320,

              width: double.infinity,

              decoration: BoxDecoration(

                gradient: LinearGradient(

                  colors: [

                    Color(0xff0D47A1),

                    Color(0xff2196F3),
                  ],

                  begin: Alignment.topLeft,

                  end: Alignment.bottomRight,
                ),
              ),

              child: Padding(

                padding: EdgeInsets.only(

                  top: 120,
                  left: 30,
                ),

                child: Column(

                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    Text(

                      "Login",

                      style: TextStyle(

                        color: Colors.white,

                        fontSize: 48,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 10),

                    Text(

                      "Welcome back to CareerPilot AI",

                      style: TextStyle(

                        color: Colors.white,

                        fontSize: 20,

                        fontWeight:
                            FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),



            Transform.translate(

              offset: Offset(0, -50),

              child: Container(

                width: double.infinity,

                padding: EdgeInsets.all(30),

                decoration: BoxDecoration(

                  color: Colors.white,

                  borderRadius:
                      BorderRadius.only(

                    topLeft:
                        Radius.circular(50),

                    topRight:
                        Radius.circular(50),
                  ),
                ),

                child: Column(

                  children: [

                    SizedBox(height: 20),

                    Container(

                      padding:
                          EdgeInsets.symmetric(
                        horizontal: 20,
                      ),

                      decoration: BoxDecoration(

                        color:
                            Colors.grey.shade100,

                        borderRadius:
                            BorderRadius.circular(
                          20,
                        ),
                      ),

                      child: TextField(

                        controller:
                            emailController,

                        decoration:
                            InputDecoration(

                          border:
                              InputBorder.none,

                          icon: Icon(

                            Icons.email_outlined,

                            color:
                                Colors.blue,
                          ),

                          hintText: "Email",
                        ),
                      ),
                    ),







                    SizedBox(height: 30),




                    Container(

                      padding:
                          EdgeInsets.symmetric(
                        horizontal: 20,
                      ),

                      decoration: BoxDecoration(

                        color:
                            Colors.grey.shade100,

                        borderRadius:
                            BorderRadius.circular(
                          20,
                        ),
                      ),

                      child: TextField(

                        controller:
                            passwordController,

                        obscureText: true,

                        decoration:
                            InputDecoration(

                          border:
                              InputBorder.none,

                          icon: Icon(

                            Icons.lock_outline,

                            color:
                                Colors.blue,
                          ),

                          hintText:
                              "Password",
                        ),
                      ),
                    ),

                    SizedBox(height: 50),

                    GestureDetector(

                      onTap: login,

                      child: Container(

                        height: 65,

                        width: double.infinity,

                        decoration: BoxDecoration(

                          color:
                              Color(0xff1565C0),

                          borderRadius:
                              BorderRadius.circular(
                            40,
                          ),

                          boxShadow: [

                            BoxShadow(

                              color:
                                  Colors.black12,

                              blurRadius: 8,

                              offset:
                                  Offset(0, 5),
                            ),
                          ],
                        ),

                        child: Center(

                          child: Text(

                            "LOGIN",

                            style: TextStyle(

                              color:
                                  Colors.white,

                              fontSize: 22,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 40),

                    Row(

                      mainAxisAlignment:
                          MainAxisAlignment.center,

                      children: [

                        Text(

                          "Don't have an account? ",

                          style: TextStyle(

                            fontSize: 16,

                            fontWeight:
                                FontWeight.w500,
                          ),
                        ),

                        GestureDetector(

                          onTap: () {

                            Navigator.push(

                              context,

                              MaterialPageRoute(

                                builder:
                                    (context) =>
                                        SignupScreen(),
                              ),
                            );
                          },

                          child: Text(

                            "Sign Up",

                            style: TextStyle(

                              color:
                                  Colors.blue,

                              fontSize: 18,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SignupScreen extends StatefulWidget {

  @override
  State<SignupScreen> createState() =>
      _SignupScreenState();
}



class _SignupScreenState
    extends State<SignupScreen> {

  TextEditingController nameController =
  TextEditingController();

  TextEditingController emailController =
  TextEditingController();

  TextEditingController passwordController =
  TextEditingController();




  Future<void> signup() async {
    try {
      final result = await ApiService.register(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (result["success"] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Registration Successful"),
          ),
        );

        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result["message"]),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Signup Failed: $e"),
        ),
      );
    }
  }






  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.white,

      body: SingleChildScrollView(

        child: Column(

          children: [

            Container(

              height: 320,

              width: double.infinity,

              decoration: BoxDecoration(

                gradient: LinearGradient(

                  colors: [

                    Color(0xff0D47A1),

                    Color(0xff2196F3),
                  ],

                  begin: Alignment.topLeft,

                  end: Alignment.bottomRight,
                ),
              ),

              child: Padding(

                padding: EdgeInsets.only(

                  top: 120,
                  left: 30,
                ),

                child: Column(

                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    Text(

                      "Sign Up",

                      style: TextStyle(

                        color: Colors.white,

                        fontSize: 48,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 10),

                    Text(

                      "Create your CareerLens account",

                      style: TextStyle(

                        color: Colors.white,

                        fontSize: 20,

                        fontWeight:
                            FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Transform.translate(

              offset: Offset(0, -50),

              child: Container(

                width: double.infinity,

                padding: EdgeInsets.all(30),

                decoration: BoxDecoration(

                  color: Colors.white,

                  borderRadius:
                      BorderRadius.only(

                    topLeft:
                        Radius.circular(50),

                    topRight:
                        Radius.circular(50),
                  ),
                ),

                child: Column(

                  children: [



                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: TextField(
                        controller: nameController,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          icon: Icon(
                            Icons.person_outline,
                            color: Colors.blue,
                          ),
                          hintText: "Full Name",
                        ),
                      ),
                    ),

                    SizedBox(height: 30),


                    Container(

                      padding:
                          EdgeInsets.symmetric(
                        horizontal: 20,
                      ),

                      decoration: BoxDecoration(

                        color:
                            Colors.grey.shade100,

                        borderRadius:
                            BorderRadius.circular(
                          20,
                        ),
                      ),

                      child: TextField(

                        controller:
                            emailController,

                        decoration:
                            InputDecoration(

                          border:
                              InputBorder.none,

                          icon: Icon(

                            Icons.email_outlined,

                            color:
                                Colors.blue,
                          ),

                          hintText: "Email",
                        ),
                      ),
                    ),




                    SizedBox(height: 30),

                    Container(

                      padding:
                          EdgeInsets.symmetric(
                        horizontal: 20,
                      ),

                      decoration: BoxDecoration(

                        color:
                            Colors.grey.shade100,

                        borderRadius:
                            BorderRadius.circular(
                          20,
                        ),
                      ),

                      child: TextField(

                        controller:
                            passwordController,

                        obscureText: true,

                        decoration:
                            InputDecoration(

                          border:
                              InputBorder.none,

                          icon: Icon(

                            Icons.lock_outline,

                            color:
                                Colors.blue,
                          ),

                          hintText:
                              "Password",
                        ),
                      ),
                    ),

                    SizedBox(height: 50),

                    GestureDetector(

                      onTap: signup,

                      child: Container(

                        height: 65,

                        width: double.infinity,

                        decoration: BoxDecoration(

                          color:
                              Color(0xff1565C0),

                          borderRadius:
                              BorderRadius.circular(
                            40,
                          ),

                          boxShadow: [

                            BoxShadow(

                              color:
                                  Colors.black12,

                              blurRadius: 8,

                              offset:
                                  Offset(0, 5),
                            ),
                          ],
                        ),

                        child: Center(

                          child: Text(

                            "CREATE ACCOUNT",

                            style: TextStyle(

                              color:
                                  Colors.white,

                              fontSize: 20,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 40),

                    Row(

                      mainAxisAlignment:
                          MainAxisAlignment.center,

                      children: [

                        Text(

                          "Already have an account? ",

                          style: TextStyle(

                            fontSize: 16,

                            fontWeight:
                                FontWeight.w500,
                          ),
                        ),

                        GestureDetector(

                          onTap: () {

                            Navigator.pop(context);
                          },

                          child: Text(

                            "Login",

                            style: TextStyle(

                              color:
                                  Colors.blue,

                              fontSize: 18,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

