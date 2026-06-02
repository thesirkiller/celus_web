import '/auth/custom_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_charts.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/flutter_flow/random_data_util.dart' as random_data;
import '/index.dart';
import 'analytics_widget.dart' show AnalyticsWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AnalyticsModel extends FlutterFlowModel<AnalyticsWidget> {
  ///  Local state fields for this page.

  String activePage = 'Mapa Pesquisas';

  ///  State fields for stateful widgets in this page.

  // State field(s) for Periodo widget.
  String? periodoValue;
  FormFieldController<String>? periodoValueController;
  // State field(s) for isSection widget.
  String? isSectionValue;
  FormFieldController<String>? isSectionValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
