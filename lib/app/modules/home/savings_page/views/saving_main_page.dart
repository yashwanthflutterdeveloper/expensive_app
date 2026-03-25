import 'package:espensive_manager/app/modules/home/savings_page/widgets/saving_display.dart';
import 'package:flutter/material.dart';
class SavingMainPage extends StatefulWidget {
  const SavingMainPage({super.key});

  @override
  State<SavingMainPage> createState() => _SavingMainPageState();
}

class _SavingMainPageState extends State<SavingMainPage> {
  @override
  Widget build(BuildContext context) {
    return SavingDisplayPage();
  }
}
