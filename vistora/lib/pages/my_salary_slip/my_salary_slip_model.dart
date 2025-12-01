import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'my_salary_slip_widget.dart' show MySalarySlipWidget;
import 'package:flutter/material.dart';

class MySalarySlipModel extends FlutterFlowModel<MySalarySlipWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for YearDropDown widget.
  String? yearDropDownValue;
  FormFieldController<String>? yearDropDownValueController;
  // State field(s) for MonthDropDown widget.
  String? monthDropDownValue;
  FormFieldController<String>? monthDropDownValueController;
  // Stores action output result for [Backend Call - API (GetEmployeePayrollStatus)] action in Button widget.
  ApiCallResponse? payrollStatusResult;
  // Stores action output result for [Backend Call - API (DownloadSalarySlipIndividual)] action in Button widget.
  ApiCallResponse? downloadSalarySlipResult;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
