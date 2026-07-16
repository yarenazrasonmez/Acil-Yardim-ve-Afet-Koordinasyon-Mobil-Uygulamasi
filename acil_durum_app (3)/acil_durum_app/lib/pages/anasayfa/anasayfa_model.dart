import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'anasayfa_widget.dart' show AnasayfaWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AnasayfaModel extends FlutterFlowModel<AnasayfaWidget> {
  ///  State fields for stateful widgets in this page.

  final unfocusNode = FocusNode();
  // State field(s) for TCKimlikNo widget.
  FocusNode? tCKimlikNoFocusNode;
  TextEditingController? tCKimlikNoController;
  String? Function(BuildContext, String?)? tCKimlikNoControllerValidator;
  // State field(s) for SIFRE widget.
  FocusNode? sifreFocusNode;
  TextEditingController? sifreController;
  late bool sifreVisibility;
  String? Function(BuildContext, String?)? sifreControllerValidator;
  // State field(s) for RadioButton widget.
  FormFieldController<String>? radioButtonValueController;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  UsersRecord? user;

  /// Initialization and disposal methods.

  void initState(BuildContext context) {
    sifreVisibility = false;
  }

  void dispose() {
    unfocusNode.dispose();
    tCKimlikNoFocusNode?.dispose();
    tCKimlikNoController?.dispose();

    sifreFocusNode?.dispose();
    sifreController?.dispose();
  }

  /// Action blocks are added here.

  /// Additional helper methods are added here.

  String? get radioButtonValue => radioButtonValueController?.value;
}
