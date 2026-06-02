import 'package:flutter/material.dart';
import '/backend/schema/enums/enums.dart';
import 'package:ff_commons/api_requests/api_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';
import 'dart:convert';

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

  String _Token = '';
  String get Token => _Token;
  set Token(String value) {
    _Token = value;
  }

  String _UserName = '';
  String get UserName => _UserName;
  set UserName(String value) {
    _UserName = value;
  }

  String _UserEmail = '';
  String get UserEmail => _UserEmail;
  set UserEmail(String value) {
    _UserEmail = value;
  }

  bool _EmailVerified = false;
  bool get EmailVerified => _EmailVerified;
  set EmailVerified(bool value) {
    _EmailVerified = value;
  }

  String _isAdmin = '';
  String get isAdmin => _isAdmin;
  set isAdmin(String value) {
    _isAdmin = value;
  }

  dynamic _ContentLaudusHtml1;
  dynamic get ContentLaudusHtml1 => _ContentLaudusHtml1;
  set ContentLaudusHtml1(dynamic value) {
    _ContentLaudusHtml1 = value;
  }

  dynamic _ContentLaudusHtml2;
  dynamic get ContentLaudusHtml2 => _ContentLaudusHtml2;
  set ContentLaudusHtml2(dynamic value) {
    _ContentLaudusHtml2 = value;
  }

  dynamic _ContentResumusHtml1;
  dynamic get ContentResumusHtml1 => _ContentResumusHtml1;
  set ContentResumusHtml1(dynamic value) {
    _ContentResumusHtml1 = value;
  }

  dynamic _ContentResumusHtml2;
  dynamic get ContentResumusHtml2 => _ContentResumusHtml2;
  set ContentResumusHtml2(dynamic value) {
    _ContentResumusHtml2 = value;
  }

  dynamic _ContentProtocolUSHtml1;
  dynamic get ContentProtocolUSHtml1 => _ContentProtocolUSHtml1;
  set ContentProtocolUSHtml1(dynamic value) {
    _ContentProtocolUSHtml1 = value;
  }

  dynamic _ContentProtocolUSHtml2;
  dynamic get ContentProtocolUSHtml2 => _ContentProtocolUSHtml2;
  set ContentProtocolUSHtml2(dynamic value) {
    _ContentProtocolUSHtml2 = value;
  }
}
