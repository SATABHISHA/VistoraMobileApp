import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'employee_profile_access_component_widget.dart'
    show EmployeeProfileAccessComponentWidget;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EmployeeProfileAccessComponentModel
    extends FlutterFlowModel<EmployeeProfileAccessComponentWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextFieldProfileTabName widget.
  FocusNode? textFieldProfileTabNameFocusNode;
  TextEditingController? textFieldProfileTabNameTextController;
  String? Function(BuildContext, String?)?
      textFieldProfileTabNameTextControllerValidator;
  String? _textFieldProfileTabNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for Switch widget.
  bool? switchValue1;
  // State field(s) for Switch widget.
  bool? switchValue2;
  // State field(s) for Switch widget.
  bool? switchValue3;
  // Stores action output result for [Backend Call - API (AddEmployeeProfileAccess)] action in ButtonAdd widget.
  ApiCallResponse? apiResulte4c;
  // Stores action output result for [Backend Call - API (UpdateEmployeeProfileAccess)] action in ButtonUpdate widget.
  ApiCallResponse? apiResultznu;

  @override
  void initState(BuildContext context) {
    textFieldProfileTabNameTextControllerValidator =
        _textFieldProfileTabNameTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldProfileTabNameFocusNode?.dispose();
    textFieldProfileTabNameTextController?.dispose();
  }
}
