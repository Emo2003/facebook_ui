
import 'package:facebook_ui/Posts/AddingPosts.dart';
import 'package:facebook_ui/Posts/Posts.dart';
import 'package:flutter/material.dart';
import '../Stories/Stories.dart';

class HomePageContent extends StatelessWidget {
  const HomePageContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 8, left: 18 , right: 18 , bottom:8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                      
                  Image.asset("assets/images/home.png" ,),
                      
                  Image.asset("assets/images/videos.png"),
                  Image.asset("assets/images/Store.png"),
                  Image.asset("assets/images/Profile.png"),
                  Image.asset("assets/images/Notification.png"),
                 const  CircleAvatar(maxRadius:15 ,
                    backgroundImage: AssetImage("assets/images/player.jpg") , ),
                      
                ],
              ),
            ),
            Row(
              children: [
                Container(
                  color: const Color(0xff1877F2),
                  height: 3,
                  width: 60,
                ),
                const Expanded(child: Divider(color:  Color(0xff898F9C) ,height: 1))
              ],
            )
            ,
            const AddingPosts(),
            const Divider(color:  Color(0xff898F9C) ,height:1, thickness: 2,),
            const Stories(),
            const Divider(color:  Color(0xff898F9C) ,height:1, thickness: 2,),
                      
            const Posts(),
           const Posts()
          ]
      ),
    );
  }
}
