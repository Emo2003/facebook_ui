
import 'package:facebook_ui/HomePage/HomePage.dart';
import 'TextFormFields.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Form(
              key: _formKey,
              child: Column(

                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 78),
                    child: Center(
                      child: Image.asset(
                        "assets/images/App_Rounded_Logo.png",
                        width: 100,
                      ),
                    ),
                  ),
              
                   const TextFormFields(
                    hintText: "Mobile Number or Email Address",
                    padding: EdgeInsets.only(top: 50),
                  ),
              
                   const TextFormFields(
                    hintText: "Password",
                    isPassword: true,
                    padding: EdgeInsets.only(top: 24),
                  ),
              
                  Padding(
                    padding: const EdgeInsets.only(top: 25),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff1877F2),
                          minimumSize:const  Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16))),
                      onPressed: () {
                        if(_formKey.currentState!.validate()){
                          Navigator.of(context).pushReplacement(MaterialPageRoute(builder:(context)=> const HomePage()));
                        }
                      },
                      child: const Text(
                        "Login",
                        style: TextStyle(
                            color: Color(0xffFFFFFF),
                            fontSize: 16,
                            fontWeight: FontWeight.w400),
                      ),
                    ),
                  ),
              
                  Padding(
                    padding: const EdgeInsets.only(top: 20 , bottom: 100),
                    child: TextButton(

                      onPressed: () {
                      },
                      child:const Text(
                        "Forgotten Password ?",
                        style: TextStyle(
                            color: Color(0xff898F9C),
                            fontWeight: FontWeight.w500,
                            fontSize: 16),
                      ),
                    ),
                  ),
              
              
              
                  Padding(
                    padding: const EdgeInsets.only(top: 150),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          minimumSize: Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                              side: BorderSide(color: Color(0xff1877F2)))),
                      onPressed: () {},
                      child: Text(
                        "Create Account",
                        style: TextStyle(
                            color: Color(0xff1877F2),
                            fontSize: 16,
                            fontWeight: FontWeight.w400),
                      ),
                    ),
                  ),
              
                  SizedBox(height: 10),
              
                  Padding(
                    padding: const EdgeInsets.only(bottom: 30),
                    child: Image.asset(
                      "assets/images/Meta_Logo.png",
                      width: 98,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
