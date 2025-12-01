import '/backend/api_requests/api_calls.dart';
import '/common_components/component_sucessful_parameterised/component_sucessful_parameterised_widget.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'component_attendance_report_edit_widget.dart'
    show ComponentAttendanceReportEditWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentAttendanceReportEditModel
    extends FlutterFlowModel<ComponentAttendanceReportEditWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextFieldTotalPresent widget.
  FocusNode? textFieldTotalPresentFocusNode;
  TextEditingController? textFieldTotalPresentTextController;
  String? Function(BuildContext, String?)?
      textFieldTotalPresentTextControllerValidator;
  String? _textFieldTotalPresentTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Total Present is required';
    }

    return null;
  }

  // State field(s) for TextFieldHolidays widget.
  FocusNode? textFieldHolidaysFocusNode;
  TextEditingController? textFieldHolidaysTextController;
  String? Function(BuildContext, String?)?
      textFieldHolidaysTextControllerValidator;
  String? _textFieldHolidaysTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'holidays is required';
    }

    return null;
  }

  // State field(s) for TextFieldWeekOff widget.
  FocusNode? textFieldWeekOffFocusNode;
  TextEditingController? textFieldWeekOffTextController;
  String? Function(BuildContext, String?)?
      textFieldWeekOffTextControllerValidator;
  String? _textFieldWeekOffTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'weekOff is required';
    }

    return null;
  }

  // State field(s) for TextFieldLeave widget.
  FocusNode? textFieldLeaveFocusNode;
  TextEditingController? textFieldLeaveTextController;
  String? Function(BuildContext, String?)?
      textFieldLeaveTextControllerValidator;
  String? _textFieldLeaveTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'leave is required';
    }

    return null;
  }

  // State field(s) for TextFieldWrkngDays widget.
  FocusNode? textFieldWrkngDaysFocusNode;
  TextEditingController? textFieldWrkngDaysTextController;
  String? Function(BuildContext, String?)?
      textFieldWrkngDaysTextControllerValidator;
  String? _textFieldWrkngDaysTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'workingDays is required';
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (AttendanceSummaryUpdate)] action in Button widget.
  ApiCallResponse? apiResultUpdateResponse;

  @override
  void initState(BuildContext context) {
    textFieldTotalPresentTextControllerValidator =
        _textFieldTotalPresentTextControllerValidator;
    textFieldHolidaysTextControllerValidator =
        _textFieldHolidaysTextControllerValidator;
    textFieldWeekOffTextControllerValidator =
        _textFieldWeekOffTextControllerValidator;
    textFieldLeaveTextControllerValidator =
        _textFieldLeaveTextControllerValidator;
    textFieldWrkngDaysTextControllerValidator =
        _textFieldWrkngDaysTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldTotalPresentFocusNode?.dispose();
    textFieldTotalPresentTextController?.dispose();

    textFieldHolidaysFocusNode?.dispose();
    textFieldHolidaysTextController?.dispose();

    textFieldWeekOffFocusNode?.dispose();
    textFieldWeekOffTextController?.dispose();

    textFieldLeaveFocusNode?.dispose();
    textFieldLeaveTextController?.dispose();

    textFieldWrkngDaysFocusNode?.dispose();
    textFieldWrkngDaysTextController?.dispose();
  }
}
