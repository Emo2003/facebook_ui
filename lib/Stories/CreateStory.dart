import 'package:flutter/material.dart';

class CreateStory extends StatelessWidget {
  const CreateStory({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.bottomCenter,
          children: [
            Container(
              height: 190,
              width: 115,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                    child: Image.asset(
                      "assets/images/player.jpg",
                      fit: BoxFit.cover,
                      height: 130,
                      width: 115,
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              bottom: 45,
              child: Container(
                padding:const  EdgeInsets.all(1),
                decoration:const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child:const Icon(
                  Icons.add_circle_sharp,
                  color: Color(0xff1877F2),
                  size: 30,
                ),
              ),
            ),

            const Text(
              "Create a \n Story",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
