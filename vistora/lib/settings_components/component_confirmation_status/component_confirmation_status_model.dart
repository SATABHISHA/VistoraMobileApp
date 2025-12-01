import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import 'dart:ui';
import 'component_confirmation_status_widget.dart'
    show ComponentConfirmationStatusWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentConfirmationStatusModel
    extends FlutterFlowModel<ComponentConfirmationStatusWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Backend Call - API (AddConfirmationStatus)] action in Button widget.
  ApiCallResponse? apiResultoa9;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
