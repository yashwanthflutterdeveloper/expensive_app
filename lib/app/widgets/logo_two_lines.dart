import 'package:flutter/cupertino.dart';

Widget logoTwoLines(){
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset("assets/logo/logo.png",
          height: 100,
          width: 100,
        ),
        Text("monex",
          style: TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
          ),
        )
      ],
    ),
  );
}