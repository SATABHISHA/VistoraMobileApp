import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_checkbox_group.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/payroll/components_web_mobile/component_selected_emp_initiate_payroll_message_dialogue_box/component_selected_emp_initiate_payroll_message_dialogue_box_widget.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'component_employee_list_widget.dart' show ComponentEmployeeListWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentEmployeeListModel
    extends FlutterFlowModel<ComponentEmployeeListWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextFieldEmployeeSearch widget.
  FocusNode? textFieldEmployeeSearchFocusNode;
  TextEditingController? textFieldEmployeeSearchTextController;
  String? Function(BuildContext, String?)?
      textFieldEmployeeSearchTextControllerValidator;
  // State field(s) for CheckboxGroupEmployeeList widget.
  FormFieldController<List<String>>? checkboxGroupEmployeeListValueController;
  List<String>? get checkboxGroupEmployeeListValues =>
      checkboxGroupEmployeeListValueController?.value;
  set checkboxGroupEmployeeListValues(List<String>? v) =>
      checkboxGroupEmployeeListValueController?.value = v;

  // State field(s) for Checkbox widget.
  bool? checkboxValue;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldEmployeeSearchFocusNode?.dispose();
    textFieldEmployeeSearchTextController?.dispose();
  }
}
