import 'package:flutter/material.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  String _Timer = '';
  String get Timer => _Timer;
  set Timer(String value) {
    _Timer = value;
  }

  String _Litter = '';
  String get Litter => _Litter;
  set Litter(String value) {
    _Litter = value;
  }

  String _Number = '';
  String get Number => _Number;
  set Number(String value) {
    _Number = value;
  }

  String _City = '';
  String get City => _City;
  set City(String value) {
    _City = value;
  }

  String _Stops = '';
  String get Stops => _Stops;
  set Stops(String value) {
    _Stops = value;
  }

  String _Station = '';
  String get Station => _Station;
  set Station(String value) {
    _Station = value;
  }

  String _Springfield = '';
  String get Springfield => _Springfield;
  set Springfield(String value) {
    _Springfield = value;
  }

  String _Elkridge = '';
  String get Elkridge => _Elkridge;
  set Elkridge(String value) {
    _Elkridge = value;
  }
}
