import 'package:flutter/material.dart';

class AddingPosts extends StatelessWidget {
  const AddingPosts({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 15
      ),
      child: Row(
        children: [
          const CircleAvatar(maxRadius:20 ,
            backgroundImage: AssetImage("assets/images/player.jpg") , ),
         const  SizedBox(
            width: 10,
          ),
          const Text("What’s in Your Mind?" ,
            style: const TextStyle(fontSize:16 , fontWeight: FontWeight.w500 , color: Color(0xff898F9C) ),),
          const Spacer(),
          Image.asset("assets/images/Photos.png")
        ],
      ),
    );
  }
}
