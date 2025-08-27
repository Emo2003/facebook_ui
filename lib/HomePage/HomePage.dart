
import 'package:flutter/material.dart';
import 'HomePageContent.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return   Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Facebook" , style: TextStyle(fontSize: 30 ,
            fontWeight:  FontWeight.w800 ,
            color: Color(0xff1877F2)),),
        actions: [
          Image.asset("assets/images/Plus.png"),
         const  SizedBox(
            width: 12,
          ),
          Image.asset("assets/images/Search.png"),
         const  SizedBox(
              width: 12,
          ),
         Image.asset("assets/images/Messenger.png"),
         const SizedBox(
            width: 20,
          ),
        ],
      ),
      body:const HomePageContent() ,
    );
  }
}
