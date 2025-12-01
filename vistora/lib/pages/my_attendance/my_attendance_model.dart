import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'my_attendance_widget.dart' show MyAttendanceWidget;
import 'package:flutter/material.dart';

class MyAttendanceModel extends FlutterFlowModel<MyAttendanceWidget> {
  // State field(s) for MonthDropDown widget.
  String? monthDropDownValue;
  FormFieldController<String>? monthDropDownValueController;
  // State field(s) for YearDropDown widget.
  String? yearDropDownValue;
  FormFieldController<String>? yearDropDownValueController;
  // Stores API response for holidays
  ApiCallResponse? holidaysApiResult;
  // Stores API response for attendance
  ApiCallResponse? attendanceApiResult;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
