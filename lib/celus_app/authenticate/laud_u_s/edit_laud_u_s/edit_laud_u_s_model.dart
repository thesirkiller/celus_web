import '/auth/custom_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/celus_app/components/dialogs/dialog_sucess/dialog_sucess_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:convert';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'edit_laud_u_s_widget.dart' show EditLaudUSWidget;
import 'package:h_t_m_l_editor_h44wrg/app_state.dart'
    as h_t_m_l_editor_h44wrg_app_state;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EditLaudUSModel extends FlutterFlowModel<EditLaudUSWidget> {
  ///  Local state fields for this page.

  List<FFUploadedFile> images = [];
  void addToImages(FFUploadedFile item) => images.add(item);
  void removeFromImages(FFUploadedFile item) => images.remove(item);
  void removeAtIndexFromImages(int index) => images.removeAt(index);
  void insertAtIndexInImages(int index, FFUploadedFile item) =>
      images.insert(index, item);
  void updateImagesAtIndex(int index, Function(FFUploadedFile) updateFn) =>
      images[index] = updateFn(images[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (GetLaudUSById)] action in EditLaudUS widget.
  ApiCallResponse? getById;
  bool isDataUploading_uploadDataLvsEdit = false;
  List<FFUploadedFile> uploadedLocalFiles_uploadDataLvsEdit = [];

  // State field(s) for Titulo widget.
  FocusNode? tituloFocusNode;
  TextEditingController? tituloTextController;
  String? Function(BuildContext, String?)? tituloTextControllerValidator;
  // State field(s) for Especialidade widget.
  String? especialidadeValue;
  FormFieldController<String>? especialidadeValueController;
  // State field(s) for AcessoFreeOrNo widget.
  bool? acessoFreeOrNoValue;
  FormFieldController<bool>? acessoFreeOrNoValueController;
  // Stores action output result for [Backend Call - API (UpdateLaudUSById)] action in Button widget.
  ApiCallResponse? editLaudUS;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tituloFocusNode?.dispose();
    tituloTextController?.dispose();
  }
}
