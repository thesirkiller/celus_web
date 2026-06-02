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
import 'edit_protocol_u_s_widget.dart' show EditProtocolUSWidget;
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

class EditProtocolUSModel extends FlutterFlowModel<EditProtocolUSWidget> {
  ///  Local state fields for this page.

  List<String> references = [];
  void addToReferences(String item) => references.add(item);
  void removeFromReferences(String item) => references.remove(item);
  void removeAtIndexFromReferences(int index) => references.removeAt(index);
  void insertAtIndexInReferences(int index, String item) =>
      references.insert(index, item);
  void updateReferencesAtIndex(int index, Function(String) updateFn) =>
      references[index] = updateFn(references[index]);

  List<String> tags = [];
  void addToTags(String item) => tags.add(item);
  void removeFromTags(String item) => tags.remove(item);
  void removeAtIndexFromTags(int index) => tags.removeAt(index);
  void insertAtIndexInTags(int index, String item) => tags.insert(index, item);
  void updateTagsAtIndex(int index, Function(String) updateFn) =>
      tags[index] = updateFn(tags[index]);

  List<FFUploadedFile> images = [];
  void addToImages(FFUploadedFile item) => images.add(item);
  void removeFromImages(FFUploadedFile item) => images.remove(item);
  void removeAtIndexFromImages(int index) => images.removeAt(index);
  void insertAtIndexInImages(int index, FFUploadedFile item) =>
      images.insert(index, item);
  void updateImagesAtIndex(int index, Function(FFUploadedFile) updateFn) =>
      images[index] = updateFn(images[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (GetProtocolUSById)] action in EditProtocolUS widget.
  ApiCallResponse? getProtocolusById;
  bool isDataUploading_uploadDataLvsEdit2 = false;
  FFUploadedFile uploadedLocalFile_uploadDataLvsEdit2 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // State field(s) for Titulo widget.
  FocusNode? tituloFocusNode;
  TextEditingController? tituloTextController;
  String? Function(BuildContext, String?)? tituloTextControllerValidator;
  // State field(s) for Especialidade widget.
  String? especialidadeValue;
  FormFieldController<String>? especialidadeValueController;
  // State field(s) for refences widget.
  FocusNode? refencesFocusNode;
  TextEditingController? refencesTextController;
  String? Function(BuildContext, String?)? refencesTextControllerValidator;
  // State field(s) for tags widget.
  FocusNode? tagsFocusNode;
  TextEditingController? tagsTextController;
  String? Function(BuildContext, String?)? tagsTextControllerValidator;
  // Stores action output result for [Backend Call - API (UpdateProtocolusById)] action in Button widget.
  ApiCallResponse? editProtocolUS;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tituloFocusNode?.dispose();
    tituloTextController?.dispose();

    refencesFocusNode?.dispose();
    refencesTextController?.dispose();

    tagsFocusNode?.dispose();
    tagsTextController?.dispose();
  }
}
