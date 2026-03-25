import 'package:espensive_manager/app/modules/bottom_nav/widgets/bottom_nav_widgets.dart';
import 'package:flutter/material.dart';
class BottomNavPage extends StatefulWidget {
  const BottomNavPage({super.key});

  @override
  State<BottomNavPage> createState() => _BottomNavPageState();
}

class _BottomNavPageState extends State<BottomNavPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: BottomNavScreen(),
      ),
    );
  }
}
