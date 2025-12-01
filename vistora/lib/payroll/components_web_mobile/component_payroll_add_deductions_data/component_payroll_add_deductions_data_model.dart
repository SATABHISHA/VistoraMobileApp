import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'component_payroll_add_deductions_data_widget.dart'
    show ComponentPayrollAddDeductionsDataWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentPayrollAddDeductionsDataModel
    extends FlutterFlowModel<ComponentPayrollAddDeductionsDataWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextFieldComponentName widget.
  FocusNode? textFieldComponentNameFocusNode;
  TextEditingController? textFieldComponentNameTextController;
  String? Function(BuildContext, String?)?
      textFieldComponentNameTextControllerValidator;
  String? _textFieldComponentNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter component name is required';
    }

    return null;
  }

  // State field(s) for TextFieldAmount widget.
  FocusNode? textFieldAmountFocusNode;
  TextEditingController? textFieldAmountTextController;
  String? Function(BuildContext, String?)?
      textFieldAmountTextControllerValidator;
  String? _textFieldAmountTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter amount is required';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    textFieldComponentNameTextControllerValidator =
        _textFieldComponentNameTextControllerValidator;
    textFieldAmountTextControllerValidator =
        _textFieldAmountTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldComponentNameFocusNode?.dispose();
    textFieldComponentNameTextController?.dispose();

    textFieldAmountFocusNode?.dispose();
    textFieldAmountTextController?.dispose();
  }
}
