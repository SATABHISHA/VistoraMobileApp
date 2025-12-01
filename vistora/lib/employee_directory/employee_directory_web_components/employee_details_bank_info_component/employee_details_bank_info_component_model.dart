import '/backend/api_requests/api_calls.dart';
import '/common_components/component_update_alert/component_update_alert_widget.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/common_components/successful_update_component/successful_update_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import 'dart:ui';
import 'employee_details_bank_info_component_widget.dart'
    show EmployeeDetailsBankInfoComponentWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EmployeeDetailsBankInfoComponentModel
    extends FlutterFlowModel<EmployeeDetailsBankInfoComponentWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for DropDownSalaryPayMode widget.
  String? dropDownSalaryPayModeValue;
  FormFieldController<String>? dropDownSalaryPayModeValueController;
  // State field(s) for TextFieldSalaryBankName widget.
  FocusNode? textFieldSalaryBankNameFocusNode;
  TextEditingController? textFieldSalaryBankNameTextController;
  String? Function(BuildContext, String?)?
      textFieldSalaryBankNameTextControllerValidator;
  // State field(s) for TextFieldSalaryBranchName widget.
  FocusNode? textFieldSalaryBranchNameFocusNode;
  TextEditingController? textFieldSalaryBranchNameTextController;
  String? Function(BuildContext, String?)?
      textFieldSalaryBranchNameTextControllerValidator;
  // State field(s) for TextFieldSalaryIFSCCode widget.
  FocusNode? textFieldSalaryIFSCCodeFocusNode;
  TextEditingController? textFieldSalaryIFSCCodeTextController;
  String? Function(BuildContext, String?)?
      textFieldSalaryIFSCCodeTextControllerValidator;
  // State field(s) for TextFieldSalaryAccountNumber widget.
  FocusNode? textFieldSalaryAccountNumberFocusNode;
  TextEditingController? textFieldSalaryAccountNumberTextController;
  String? Function(BuildContext, String?)?
      textFieldSalaryAccountNumberTextControllerValidator;
  // State field(s) for CheckboxSameAsSalary widget.
  bool? checkboxSameAsSalaryValue;
  // State field(s) for DropDownReimbPayMode widget.
  String? dropDownReimbPayModeValue;
  FormFieldController<String>? dropDownReimbPayModeValueController;
  // State field(s) for TextFieldReimbBankName widget.
  FocusNode? textFieldReimbBankNameFocusNode;
  TextEditingController? textFieldReimbBankNameTextController;
  String? Function(BuildContext, String?)?
      textFieldReimbBankNameTextControllerValidator;
  // State field(s) for TextFieldReimbBranchName widget.
  FocusNode? textFieldReimbBranchNameFocusNode;
  TextEditingController? textFieldReimbBranchNameTextController;
  String? Function(BuildContext, String?)?
      textFieldReimbBranchNameTextControllerValidator;
  // State field(s) for TextFieldReimbIFSCCode widget.
  FocusNode? textFieldReimbIFSCCodeFocusNode;
  TextEditingController? textFieldReimbIFSCCodeTextController;
  String? Function(BuildContext, String?)?
      textFieldReimbIFSCCodeTextControllerValidator;
  // State field(s) for TextFieldReimbAccountNumber widget.
  FocusNode? textFieldReimbAccountNumberFocusNode;
  TextEditingController? textFieldReimbAccountNumberTextController;
  String? Function(BuildContext, String?)?
      textFieldReimbAccountNumberTextControllerValidator;
  // Stores action output result for [Backend Call - API (AddEmployeeBankDetails)] action in ButtonAdd widget.
  ApiCallResponse? apiResulteiu;
  // Stores action output result for [Backend Call - API (UpdateEmployeeBankDetails)] action in Button widget.
  ApiCallResponse? apiResultd1u;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldSalaryBankNameFocusNode?.dispose();
    textFieldSalaryBankNameTextController?.dispose();

    textFieldSalaryBranchNameFocusNode?.dispose();
    textFieldSalaryBranchNameTextController?.dispose();

    textFieldSalaryIFSCCodeFocusNode?.dispose();
    textFieldSalaryIFSCCodeTextController?.dispose();

    textFieldSalaryAccountNumberFocusNode?.dispose();
    textFieldSalaryAccountNumberTextController?.dispose();

    textFieldReimbBankNameFocusNode?.dispose();
    textFieldReimbBankNameTextController?.dispose();

    textFieldReimbBranchNameFocusNode?.dispose();
    textFieldReimbBranchNameTextController?.dispose();

    textFieldReimbIFSCCodeFocusNode?.dispose();
    textFieldReimbIFSCCodeTextController?.dispose();

    textFieldReimbAccountNumberFocusNode?.dispose();
    textFieldReimbAccountNumberTextController?.dispose();
  }
}
