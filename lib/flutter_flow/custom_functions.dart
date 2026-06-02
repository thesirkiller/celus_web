import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:ff_commons/flutter_flow/lat_lng.dart';
import 'package:ff_commons/flutter_flow/place.dart';
import 'package:ff_commons/flutter_flow/uploaded_file.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/auth/custom_auth/auth_util.dart';

bool hasUppercase(String senha) {
  return RegExp(r'[A-Z]').hasMatch(senha);
}

bool hasNumber(String senha) {
  return RegExp(r'[0-9]').hasMatch(senha);
}

bool hasSpecialChar(String senha) {
  return RegExp(r'[!@#\$&*~%_.,;:<>?^=\+\-\(\)\[\]\{\}]').hasMatch(senha);
}

String getDatePlus7Days() {
  return DateFormat('dd/MM/yyyy').format(DateTime.now().add(Duration(days: 7)));
}

dynamic pages(
  int total,
  int pageSize,
) {
  final tp = ((total + pageSize - 1) ~/ pageSize);
  return List.generate(
      tp < 1 ? 1 : tp,
      (i) => {
            "page": i + 1,
          });
}

bool isActivePage(
  dynamic currentPage,
  int page,
) {
  final p = currentPage is int
      ? currentPage
      : int.tryParse(currentPage.toString()) ?? 0;
  return p == page;
}

String formatIsoDateToBr(String date) {
  final parsedDate = DateTime.tryParse(date);
  if (parsedDate == null) return '';
  final localDate = parsedDate.toLocal();
  final day = localDate.day.toString().padLeft(2, '0');
  final month = localDate.month.toString().padLeft(2, '0');
  final year = localDate.year.toString();
  return '$day/$month/$year';
}

String formatPublishedStatus(String status) {
  if (status == "published") {
    return "Publicado";
  } else if (status == "pending") {
    return "Pendente";
  } else if (status == "inactive") {
    return "Inativo";
  } else {
    return "Sem status";
  }
}

String? getFileName(FFUploadedFile file) {
  return file.name ?? 'sem_nome';
}

String translateSpecialty(String value) {
  const map = {
    'cardiology': 'Cardiologia',
    'dermatology': 'Dermatologia',
    'endocrinology': 'Endocrinologia',
    'gastroenterology': 'Gastroenterologia',
    'gynecology': 'Ginecologia',
    'neurology': 'Neurologia',
    'oncology': 'Oncologia',
    'ophthalmology': 'Oftalmologia',
    'orthopedics': 'Ortopedia',
    'pediatrics': 'Pediatria',
    'psychiatry': 'Psiquiatria',
    'pulmonology': 'Pneumologia',
    'radiology': 'Radiologia',
    'urology': 'Urologia',
    'general_medicine': 'Clínica Geral',
    'emergency_medicine': 'Medicina de Emergência',
    'anesthesiology': 'Anestesiologia',
    'pathology': 'Patologia',
    'surgery': 'Cirurgia',
    'internal_medicine': 'Medicina Interna',
  };

  return map[value] ?? value;
}

List<String> translateSpecialtyList(List<String> values) {
  const map = {
    'cardiology': 'Cardiologia',
    'dermatology': 'Dermatologia',
    'endocrinology': 'Endocrinologia',
    'gastroenterology': 'Gastroenterologia',
    'gynecology': 'Ginecologia',
    'neurology': 'Neurologia',
    'oncology': 'Oncologia',
    'ophthalmology': 'Oftalmologia',
    'orthopedics': 'Ortopedia',
    'pediatrics': 'Pediatria',
    'psychiatry': 'Psiquiatria',
    'pulmonology': 'Pneumologia',
    'radiology': 'Radiologia',
    'urology': 'Urologia',
    'general_medicine': 'Clínica Geral',
    'emergency_medicine': 'Medicina de Emergência',
    'anesthesiology': 'Anestesiologia',
    'pathology': 'Patologia',
    'surgery': 'Cirurgia',
    'internal_medicine': 'Medicina Interna',
  };

  return values.map((v) => map[v] ?? v).toList();
}

List<String> getMedicalSpecialties(String returnType) {
  final specialties = [
    {'value': 'cardiology', 'label': 'Cardiologia'},
    {'value': 'dermatology', 'label': 'Dermatologia'},
    {'value': 'endocrinology', 'label': 'Endocrinologia'},
    {'value': 'gastroenterology', 'label': 'Gastroenterologia'},
    {'value': 'gynecology', 'label': 'Ginecologia'},
    {'value': 'neurology', 'label': 'Neurologia'},
    {'value': 'oncology', 'label': 'Oncologia'},
    {'value': 'ophthalmology', 'label': 'Oftalmologia'},
    {'value': 'orthopedics', 'label': 'Ortopedia'},
    {'value': 'pediatrics', 'label': 'Pediatria'},
    {'value': 'psychiatry', 'label': 'Psiquiatria'},
    {'value': 'pulmonology', 'label': 'Pneumologia'},
    {'value': 'radiology', 'label': 'Radiologia'},
    {'value': 'urology', 'label': 'Urologia'},
    {'value': 'general_medicine', 'label': 'Clínica Geral'},
    {'value': 'emergency_medicine', 'label': 'Medicina de Emergência'},
    {'value': 'anesthesiology', 'label': 'Anestesiologia'},
    {'value': 'pathology', 'label': 'Patologia'},
    {'value': 'surgery', 'label': 'Cirurgia'},
    {'value': 'internal_medicine', 'label': 'Medicina Interna'},
  ];

  if (returnType == 'value') {
    return specialties.map((e) => e['value']!).toList();
  } else {
    return specialties.map((e) => e['label']!).toList();
  }
}

String formatActive(bool isActive) {
  return isActive ? 'Ativo' : 'Inativo';
}
