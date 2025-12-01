import '/attendance_report/component_attendance_report_dialogue_box/component_attendance_report_dialogue_box_widget.dart';
import '/attendance_report/component_attendance_report_edit/component_attendance_report_edit_widget.dart';
import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import '/nav_bar_components/bottom_navbar_web_component/bottom_navbar_web_component_widget.dart';
import 'dart:ui';
import 'attendance_management_widget.dart' show AttendanceManagementWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AttendanceManagementModel
    extends FlutterFlowModel<AttendanceManagementWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (ExportEmployeeAttendanceExcelGetMethod)] action in ButtonExcelExport widget.
  ApiCallResponse? apiResultExportExcelAttendance;
  bool isDataUploading_uploadAttendanceReport = false;
  FFUploadedFile uploadedLocalFile_uploadAttendanceReport =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Backend Call - API (ImportEmployeeAttendanceExcel)] action in ButtonExcelImport widget.
  ApiCallResponse? apiResult7jl;
  // Model for BottomNavbarWebComponent component.
  late BottomNavbarWebComponentModel bottomNavbarWebComponentModel;

  @override
  void initState(BuildContext context) {
    bottomNavbarWebComponentModel =
        createModel(context, () => BottomNavbarWebComponentModel());
  }

  @override
  void dispose() {
    bottomNavbarWebComponentModel.dispose();
  }
}
