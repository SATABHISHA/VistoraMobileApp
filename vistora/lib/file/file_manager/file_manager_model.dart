import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'file_manager_widget.dart' show FileManagerWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class FileManagerModel extends FlutterFlowModel<FileManagerWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextFieldSearchCompanies widget.
  FocusNode? textFieldSearchCompaniesFocusNode;
  TextEditingController? textFieldSearchCompaniesTextController;
  String? Function(BuildContext, String?)?
      textFieldSearchCompaniesTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldSearchCompaniesFocusNode?.dispose();
    textFieldSearchCompaniesTextController?.dispose();
  }
}
