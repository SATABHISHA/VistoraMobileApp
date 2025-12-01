import '/backend/api_requests/api_calls.dart';
import '/file/component_file_upload/component_file_upload_widget.dart';
import '/file/component_fms_document_delete_confirmation/component_fms_document_delete_confirmation_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'file_manager_emp_documents_list_widget.dart'
    show FileManagerEmpDocumentsListWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class FileManagerEmpDocumentsListModel
    extends FlutterFlowModel<FileManagerEmpDocumentsListWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextFieldEmpDocumenysSearch widget.
  FocusNode? textFieldEmpDocumenysSearchFocusNode;
  TextEditingController? textFieldEmpDocumenysSearchTextController;
  String? Function(BuildContext, String?)?
      textFieldEmpDocumenysSearchTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldEmpDocumenysSearchFocusNode?.dispose();
    textFieldEmpDocumenysSearchTextController?.dispose();
  }
}
