import 'package:flutter/material.dart';
import 'package:store_app/views/screens/nav_screens/widget/header_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [HeaderWidget()]
        ),
      )
    );
  }
}