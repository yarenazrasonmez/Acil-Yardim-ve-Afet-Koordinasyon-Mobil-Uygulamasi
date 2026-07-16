import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'kayit_ol_page_widget.dart' show KayitOlPageWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';

class KayitOlPageModel extends FlutterFlowModel<KayitOlPageWidget> {
  ///  State fields for stateful widgets in this page.

  final unfocusNode = FocusNode();
  // State field(s) for TCKimlikNo widget.
  FocusNode? tCKimlikNoFocusNode;
  TextEditingController? tCKimlikNoController;
  String? Function(BuildContext, String?)? tCKimlikNoControllerValidator;
  // State field(s) for TELEFON widget.
  FocusNode? telefonFocusNode;
  TextEditingController? telefonController;
  final telefonMask = MaskTextInputFormatter(mask: '+# (###) ###-##-##');
  String? Function(BuildContext, String?)? telefonControllerValidator;
  // State field(s) for ACILDURUMTELEFONU widget.
  FocusNode? acildurumtelefonuFocusNode;
  TextEditingController? acildurumtelefonuController;
  final acildurumtelefonuMask =
      MaskTextInputFormatter(mask: '+# (###) ###-##-##');
  String? Function(BuildContext, String?)? acildurumtelefonuControllerValidator;
  // State field(s) for ISIM widget.
  FocusNode? isimFocusNode;
  TextEditingController? isimController;
  String? Function(BuildContext, String?)? isimControllerValidator;
  // State field(s) for SOYISIM widget.
  FocusNode? soyisimFocusNode;
  TextEditingController? soyisimController;
  String? Function(BuildContext, String?)? soyisimControllerValidator;
  // State field(s) for SIFRE widget.
  FocusNode? sifreFocusNode;
  TextEditingController? sifreController;
  late bool sifreVisibility;
  String? Function(BuildContext, String?)? sifreControllerValidator;
  // State field(s) for SIFRETEKRAR widget.
  FocusNode? sifretekrarFocusNode;
  TextEditingController? sifretekrarController;
  late bool sifretekrarVisibility;
  String? Function(BuildContext, String?)? sifretekrarControllerValidator;
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;

  /// Initialization and disposal methods.

  void initState(BuildContext context) {
    sifreVisibility = false;
    sifretekrarVisibility = false;
  }

  void dispose() {
    unfocusNode.dispose();
    tCKimlikNoFocusNode?.dispose();
    tCKimlikNoController?.dispose();

    telefonFocusNode?.dispose();
    telefonController?.dispose();

    acildurumtelefonuFocusNode?.dispose();
    acildurumtelefonuController?.dispose();

    isimFocusNode?.dispose();
    isimController?.dispose();

    soyisimFocusNode?.dispose();
    soyisimController?.dispose();

    sifreFocusNode?.dispose();
    sifreController?.dispose();

    sifretekrarFocusNode?.dispose();
    sifretekrarController?.dispose();
  }

  /// Action blocks are added here.

  /// Additional helper methods are added here.
}
