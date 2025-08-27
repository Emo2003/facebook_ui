
import 'package:facebook_ui/Stories/CreateStory.dart';
import 'package:facebook_ui/Stories/ListOfStories.dart';
import 'package:flutter/material.dart';

class Stories extends StatelessWidget {
  const Stories({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: Padding(
        padding: const EdgeInsets.symmetric(
            vertical: 12,
            horizontal: 11
        ),
        child: ListView(
          scrollDirection: Axis.horizontal,
          children: const [
             CreateStory(),
            SizedBox(
              width: 10,
            ),
            Listofstories(imagePath: "assets/images/story1.jpg",
              storyPath:"assets/images/story_up1.jpg" ,),
            SizedBox(
              width: 10,
            ),
            Listofstories(imagePath: "assets/images/story2.png",
              storyPath:"assets/images/story_up2.jpg" ,),
            SizedBox(
              width: 10,
            ),
            Listofstories(imagePath: "assets/images/story3.jpg",
              storyPath:"assets/images/story_up3.jpg" ,),
            SizedBox(
              width: 10,
            ),
            Listofstories(imagePath: "assets/images/story1.jpg"
              ,storyPath:"assets/images/story_up1.jpg" ,)
          ],
        ),
      ),
    );
  }
}
