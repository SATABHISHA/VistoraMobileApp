import '/backend/api_requests/api_calls.dart';
import '/common_components/component_sucessful_parameterised/component_sucessful_parameterised_widget.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/employee_directory/dynamic_text_fields/component_custom_annual_allowances_text_field/component_custom_annual_allowances_text_field_widget.dart';
import '/employee_directory/dynamic_text_fields/component_custom_annual_deductions_text_field/component_custom_annual_deductions_text_field_widget.dart';
import '/employee_directory/dynamic_text_fields/component_custom_annual_gross_text_field/component_custom_annual_gross_text_field_widget.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/payroll/components_web_mobile/component_payroll_add_data/component_payroll_add_data_widget.dart';
import '/payroll/components_web_mobile/component_payroll_add_deductions_data/component_payroll_add_deductions_data_widget.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'payroll_employee_salary_structure_widget.dart'
    show PayrollEmployeeSalaryStructureWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PayrollEmployeeSalaryStructureModel
    extends FlutterFlowModel<PayrollEmployeeSalaryStructureWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for TextFieldAplb widget.
  FocusNode? textFieldAplbFocusNode;
  TextEditingController? textFieldAplbTextController;
  String? Function(BuildContext, String?)? textFieldAplbTextControllerValidator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController3;
  String? Function(BuildContext, String?)? textController3Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode3;
  TextEditingController? textController4;
  String? Function(BuildContext, String?)? textController4Validator;
  // Stores action output result for [Backend Call - API (PayrollSalaryAddUpdate)] action in Button widget.
  ApiCallResponse? apiResult926;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldAplbFocusNode?.dispose();
    textFieldAplbTextController?.dispose();

    textFieldFocusNode2?.dispose();
    textController3?.dispose();

    textFieldFocusNode3?.dispose();
    textController4?.dispose();
  }
}
