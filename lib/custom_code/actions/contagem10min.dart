// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future contagem10min() async {
  // start a 10 minute countdown
  int seconds = 30; // 10 minutes in seconds
  while (seconds > 0) {
    await Future.delayed(Duration(seconds: 1));
    seconds--;
    print(seconds); // replace with your desired action
  }
}
