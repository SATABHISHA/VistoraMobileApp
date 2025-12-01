import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import 'dart:ui';
import 'component_approval_widget.dart' show ComponentApprovalWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentApprovalModel extends FlutterFlowModel<ComponentApprovalWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for DropDownApprover widget.
  String? dropDownApproverValue;
  FormFieldController<String>? dropDownApproverValueController;
  // State field(s) for RadioButtonIntimationYN widget.
  FormFieldController<String>? radioButtonIntimationYNValueController;
  // State field(s) for TextFieldDueDay widget.
  FocusNode? textFieldDueDayFocusNode;
  TextEditingController? textFieldDueDayTextController;
  String? Function(BuildContext, String?)?
      textFieldDueDayTextControllerValidator;
  // State field(s) for TextFieldTat widget.
  FocusNode? textFieldTatFocusNode;
  TextEditingController? textFieldTatTextController;
  String? Function(BuildContext, String?)? textFieldTatTextControllerValidator;
  // Stores action output result for [Backend Call - API (AddApprover)] action in Button widget.
  ApiCallResponse? apiResultApprover;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldDueDayFocusNode?.dispose();
    textFieldDueDayTextController?.dispose();

    textFieldTatFocusNode?.dispose();
    textFieldTatTextController?.dispose();
  }

  /// Additional helper methods.
  String? get radioButtonIntimationYNValue =>
      radioButtonIntimationYNValueController?.value;
}
