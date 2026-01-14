import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/auth/firebase_auth/auth_util.dart';

DateTime nextLoginTime() {
  DateTime now = DateTime.now();
  DateTime nextLogin = now.add(Duration(hours: 1));
  return nextLogin;
}

DateTime newCustomFunction() {
  // 2 minutes after clicking the button, lock for 2 hours
  DateTime now = DateTime.now();
  DateTime lockTime = now.add(Duration(minutes: 2)).add(Duration(hours: 2));
  return lockTime;
}

DateTime? newCustomFunction30s() {
  // start a 30 second timer
  DateTime now = DateTime.now();
  DateTime timerEnd = now.add(Duration(seconds: 30));
  return timerEnd;
}
