import 'package:collection/collection.dart';
import 'package:ff_commons/flutter_flow/enums.dart';
export 'package:ff_commons/flutter_flow/enums.dart';

enum EnumSvg {
  asset,
  network,
  string,
}

enum FitSvg {
  contain,
  cover,
}

enum Specialtys {
  cardiology,
  dermatology,
  endocrinology,
  gastroenterology,
  gynecology,
  neurology,
  oncology,
  ophthalmology,
  orthopedics,
  pediatrics,
  psychiatry,
  pulmonology,
  radiology,
  urology,
  general_medicine,
  emergency_medicine,
  anesthesiology,
  pathology,
  surgery,
  internal_medicine,
}

enum Especialidades {
  Cardiologia,
  Dermatologia,
  Endocrinologia,
  Gastroenterologia,
  Ginecologia,
  Neurologia,
  Oncologia,
  Oftalmologia,
  Ortopedia,
  Pediatria,
  Psiquiatria,
  Pneumologia,
  Radiologia,
  Urologia,
  ClinicaGeral,
  MedicinadeEmergncia,
  Anestesiologia,
  Patologia,
  Cirurgia,
  MedicinaInterna,
}

T? deserializeEnum<T>(String? value) {
  switch (T) {
    case (EnumSvg):
      return EnumSvg.values.deserialize(value) as T?;
    case (FitSvg):
      return FitSvg.values.deserialize(value) as T?;
    case (Specialtys):
      return Specialtys.values.deserialize(value) as T?;
    case (Especialidades):
      return Especialidades.values.deserialize(value) as T?;
    default:
      return null;
  }
}
