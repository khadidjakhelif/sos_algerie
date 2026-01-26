import 'package:flutter/material.dart';
import 'dart:async';

import 'package:sos_algerie/views/home_page.dart';

import 'controllers/home_controller.dart';
import 'controllers/settings_controller.dart';

class SOSAlgerieApp extends StatelessWidget {
  const SOSAlgerieApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    // Initialize controllers
    final homeController = HomeController();
    final settingsController = SettingsController();

    // Load initial data
    settingsController.loadSettings();

    return MaterialApp(
      title: 'SOS Algérie',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0a0505),
        fontFamily: 'Lexend',
      ),
      home: SOSHomePage(),
    );
  }
}

void main() {
  runApp(const SOSAlgerieApp());
}

