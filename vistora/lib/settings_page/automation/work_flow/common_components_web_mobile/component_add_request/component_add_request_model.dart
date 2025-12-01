import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import 'dart:ui';
import 'component_add_request_widget.dart' show ComponentAddRequestWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentAddRequestModel
    extends FlutterFlowModel<ComponentAddRequestWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextFieldRequestName widget.
  FocusNode? textFieldRequestNameFocusNode;
  TextEditingController? textFieldRequestNameTextController;
  String? Function(BuildContext, String?)?
      textFieldRequestNameTextControllerValidator;
  // Stores action output result for [Backend Call - API (AddRequestType)] action in Button widget.
  ApiCallResponse? apiResult77i;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldRequestNameFocusNode?.dispose();
    textFieldRequestNameTextController?.dispose();
  }
}
