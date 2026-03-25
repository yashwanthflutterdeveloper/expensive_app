import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget onboardingLogo(){
  return Center(
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset("assets/logo/logo.png", height: 70,width: 70,),
        Text("monex",
          style: TextStyle(
            color: Colors.black,
            fontSize: 45,
            fontWeight: FontWeight.bold
          ),
        )
      ],
    ),
  );
}
