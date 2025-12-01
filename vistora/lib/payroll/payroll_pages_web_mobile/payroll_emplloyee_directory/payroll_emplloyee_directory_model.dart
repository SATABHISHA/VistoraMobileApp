import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/payroll/components_web_mobile/component_initiate_payroll_message_dialogue_box/component_initiate_payroll_message_dialogue_box_widget.dart';
import '/payroll/components_web_mobile/component_release_except_on_hold_payroll_message_dialogue_box/component_release_except_on_hold_payroll_message_dialogue_box_widget.dart';
import '/payroll/components_web_mobile/component_release_payroll_message_dialogue_box/component_release_payroll_message_dialogue_box_widget.dart';
import '/payroll/components_web_mobile/component_salary_report_view_at_a_glance/component_salary_report_view_at_a_glance_widget.dart';
import '/payroll/components_web_mobile/componet_payroll_sub_branch/componet_payroll_sub_branch_widget.dart';
import '/payroll/payroll_pages_web_mobile/component_employee_list/component_employee_list_widget.dart';
import '/payroll/payroll_pages_web_mobile/component_payroll_rollback/component_payroll_rollback_widget.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'payroll_emplloyee_directory_widget.dart'
    show PayrollEmplloyeeDirectoryWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PayrollEmplloyeeDirectoryModel
    extends FlutterFlowModel<PayrollEmplloyeeDirectoryWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextFieldSearchListView widget.
  FocusNode? textFieldSearchListViewFocusNode;
  TextEditingController? textFieldSearchListViewTextController;
  String? Function(BuildContext, String?)?
      textFieldSearchListViewTextControllerValidator;
  // Stores action output result for [Backend Call - API (FetchPayrollEmployeeSpecificSalary)] action in IconButton widget.
  ApiCallResponse? apiResultEmployeeSpecificSalary;
  // Stores action output result for [Backend Call - API (FetchPayrollEmployeeSpecificSalary)] action in IconButton widget.
  ApiCallResponse? apiResultEmployeeSpecificSalaryListView;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldSearchListViewFocusNode?.dispose();
    textFieldSearchListViewTextController?.dispose();
  }
}
