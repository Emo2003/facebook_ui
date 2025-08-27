import 'package:flutter/material.dart';

class Listofstories extends StatelessWidget {
  final String imagePath;
  final String storyPath;
  const Listofstories({super.key , required this.imagePath , required this.storyPath});

  @override
  Widget build(BuildContext context) {
    return  Stack(
      children: [
        ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(imagePath ,
              fit: BoxFit.cover, height:double.infinity ,width: 115,)),
        Positioned(
          top: 6,
          left: 6,
          child: Container(
            padding: EdgeInsets.all(2),
            decoration: BoxDecoration(
                color: Color(0xff1877F2),
                shape: BoxShape.circle
            ),
            child: CircleAvatar(
              backgroundImage: AssetImage(storyPath),
              radius: 20,
            ),
          ),
        )
      ],
    );
  }
}
