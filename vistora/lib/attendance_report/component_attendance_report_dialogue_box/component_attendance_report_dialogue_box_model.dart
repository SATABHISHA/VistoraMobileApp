import '/backend/api_requests/api_calls.dart';
import '/common_components/component_sucessful_parameterised/component_sucessful_parameterised_widget.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'component_attendance_report_dialogue_box_widget.dart'
    show ComponentAttendanceReportDialogueBoxWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentAttendanceReportDialogueBoxModel
    extends FlutterFlowModel<ComponentAttendanceReportDialogueBoxWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for DropDownYear widget.
  String? dropDownYearValue;
  FormFieldController<String>? dropDownYearValueController;
  // State field(s) for DropDownMonth widget.
  String? dropDownMonthValue;
  FormFieldController<String>? dropDownMonthValueController;
  // State field(s) for DropDownCompany widget.
  String? dropDownCompanyValue;
  FormFieldController<String>? dropDownCompanyValueController;
  // Stores action output result for [Backend Call - API (AttendanceSummaryBulkInsert)] action in ButtonGenerate widget.
  ApiCallResponse? apiResultbk4;
  // Stores action output result for [Backend Call - API (CheckAttendanceSummaryExistance)] action in ButtonGenerate widget.
  ApiCallResponse? checkAttendanceSummaryExistenceResponseData;
  // Stores action output result for [Backend Call - API (AttendanceSummaryBulkInsertShiftPolicyFallback)] action in ButtonGenerateWithoutShiftPolicy widget.
  ApiCallResponse? apiResultbk4Copy;
  // Stores action output result for [Backend Call - API (CheckAttendanceSummaryExistance)] action in ButtonGenerateWithoutShiftPolicy widget.
  ApiCallResponse?
      checkAttendanceSummaryWithoutShiftPolicyExistenceResponseData;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
