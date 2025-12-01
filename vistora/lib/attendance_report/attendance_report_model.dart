import '/attendance_report/component_attendance_report_dialogue_box/component_attendance_report_dialogue_box_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'attendance_report_widget.dart' show AttendanceReportWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AttendanceReportModel extends FlutterFlowModel<AttendanceReportWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for ComponentAttendanceReportDialogueBox component.
  late ComponentAttendanceReportDialogueBoxModel
      componentAttendanceReportDialogueBoxModel;

  @override
  void initState(BuildContext context) {
    componentAttendanceReportDialogueBoxModel =
        createModel(context, () => ComponentAttendanceReportDialogueBoxModel());
  }

  @override
  void dispose() {
    componentAttendanceReportDialogueBoxModel.dispose();
  }
}
