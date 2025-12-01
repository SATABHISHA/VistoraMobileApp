import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import 'dart:ui';
import 'component_add_condition_type_widget.dart'
    show ComponentAddConditionTypeWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentAddConditionTypeModel
    extends FlutterFlowModel<ComponentAddConditionTypeWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextFieldConditionType widget.
  FocusNode? textFieldConditionTypeFocusNode;
  TextEditingController? textFieldConditionTypeTextController;
  String? Function(BuildContext, String?)?
      textFieldConditionTypeTextControllerValidator;
  // Stores action output result for [Backend Call - API (AddConditionType)] action in ButtonAdd widget.
  ApiCallResponse? apiResult0w0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldConditionTypeFocusNode?.dispose();
    textFieldConditionTypeTextController?.dispose();
  }
}
