import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import 'dart:ui';
import 'employees_child_component_widget.dart'
    show EmployeesChildComponentWidget;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EmployeesChildComponentModel
    extends FlutterFlowModel<EmployeesChildComponentWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextFieldChildName widget.
  FocusNode? textFieldChildNameFocusNode;
  TextEditingController? textFieldChildNameTextController;
  String? Function(BuildContext, String?)?
      textFieldChildNameTextControllerValidator;
  String? _textFieldChildNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter child\'s name is required';
    }

    return null;
  }

  // State field(s) for TextFieldDob widget.
  FocusNode? textFieldDobFocusNode;
  TextEditingController? textFieldDobTextController;
  String? Function(BuildContext, String?)? textFieldDobTextControllerValidator;
  String? _textFieldDobTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Select date of birth is required';
    }

    return null;
  }

  DateTime? datePicked;
  // State field(s) for DropDownGender widget.
  String? dropDownGenderValue;
  FormFieldController<String>? dropDownGenderValueController;
  // State field(s) for CheckboxDependent widget.
  bool? checkboxDependentValue;
  // State field(s) for CheckboxGoesToSchool widget.
  bool? checkboxGoesToSchoolValue;
  // State field(s) for CheckboxStayingHostel widget.
  bool? checkboxStayingHostelValue;
  // Stores action output result for [Backend Call - API (AddEmployeeChild)] action in Button widget.
  ApiCallResponse? apiResultvy6;

  @override
  void initState(BuildContext context) {
    textFieldChildNameTextControllerValidator =
        _textFieldChildNameTextControllerValidator;
    textFieldDobTextControllerValidator = _textFieldDobTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldChildNameFocusNode?.dispose();
    textFieldChildNameTextController?.dispose();

    textFieldDobFocusNode?.dispose();
    textFieldDobTextController?.dispose();
  }
}
