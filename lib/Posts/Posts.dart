import 'package:flutter/material.dart';

class Posts extends StatelessWidget {
  const Posts({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(
            vertical: 16,
            horizontal: 13
          ),
          child: Row(
            children: [
              CircleAvatar(backgroundImage:
              AssetImage("assets/images/route.jpg"), maxRadius: 27,),
              SizedBox(width: 10,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Route " , style: TextStyle(fontSize: 16,
                      color: Color(0xff242527),
                      fontWeight: FontWeight.w500), ),
                  SizedBox(height: 10,),
                  Row(
                    children: [
                      Text("8h . " ,style: TextStyle(color: Colors.grey),),
                      Icon(Icons.public , size: 15, color: Colors.grey,)
                    ],
                  ),


                ],
              ),
              Spacer(),
              Icon(Icons.more_horiz_outlined ,size: 32,),
            ],
          ),
        ),
        Image.asset("assets/images/route2.jpg"),
        Padding(
          padding: const EdgeInsets.all(15.0),
          child: Row(
            children: [
              Image.asset("assets/images/heart-2.png"),
             const SizedBox(
                width: 10,
              ),
              Image.asset("assets/images/Chat_Dots.png"),
             const SizedBox(
                width: 10,
              ),
              Image.asset("assets/images/Paper_Plane.png"),

              const Spacer(),
              Image.asset("assets/images/Bookmark.png"),


            ],
          ),
        ),
       const Divider(color:  Color(0xff000000) ,height:1),
      ],
    );
  }
}
