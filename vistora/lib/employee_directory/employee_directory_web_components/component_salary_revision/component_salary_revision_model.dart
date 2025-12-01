import '/backend/api_requests/api_calls.dart';
import '/common_components/component_sucessful_parameterised/component_sucessful_parameterised_widget.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'component_salary_revision_widget.dart'
    show ComponentSalaryRevisionWidget;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentSalaryRevisionModel
    extends FlutterFlowModel<ComponentSalaryRevisionWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for TextFieldSalaryRevisionMonth widget.
  FocusNode? textFieldSalaryRevisionMonthFocusNode;
  TextEditingController? textFieldSalaryRevisionMonthTextController;
  String? Function(BuildContext, String?)?
      textFieldSalaryRevisionMonthTextControllerValidator;
  String? _textFieldSalaryRevisionMonthTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Select Date is required';
    }

    return null;
  }

  DateTime? datePicked1;
  DateTime? datePicked2;
  // State field(s) for TextFieldArrears widget.
  FocusNode? textFieldArrearsFocusNode;
  TextEditingController? textFieldArrearsTextController;
  String? Function(BuildContext, String?)?
      textFieldArrearsTextControllerValidator;
  String? _textFieldArrearsTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Select date is required';
    }

    return null;
  }

  DateTime? datePicked3;
  // State field(s) for TextFieldIncrementAmount widget.
  FocusNode? textFieldIncrementAmountFocusNode;
  TextEditingController? textFieldIncrementAmountTextController;
  String? Function(BuildContext, String?)?
      textFieldIncrementAmountTextControllerValidator;
  String? _textFieldIncrementAmountTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter amount is required';
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (GenerateEmployeeSalaryRevision)] action in Button widget.
  ApiCallResponse? apiResultfSalaryRevision;

  @override
  void initState(BuildContext context) {
    textFieldSalaryRevisionMonthTextControllerValidator =
        _textFieldSalaryRevisionMonthTextControllerValidator;
    textFieldArrearsTextControllerValidator =
        _textFieldArrearsTextControllerValidator;
    textFieldIncrementAmountTextControllerValidator =
        _textFieldIncrementAmountTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldSalaryRevisionMonthFocusNode?.dispose();
    textFieldSalaryRevisionMonthTextController?.dispose();

    textFieldArrearsFocusNode?.dispose();
    textFieldArrearsTextController?.dispose();

    textFieldIncrementAmountFocusNode?.dispose();
    textFieldIncrementAmountTextController?.dispose();
  }
}
