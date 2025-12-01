import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import 'dart:ui';
import 'component_shift_policy_weekly_schedule_widget.dart'
    show ComponentShiftPolicyWeeklyScheduleWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentShiftPolicyWeeklyScheduleModel
    extends FlutterFlowModel<ComponentShiftPolicyWeeklyScheduleWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for DropDownWeek widget.
  String? dropDownWeekValue;
  FormFieldController<String>? dropDownWeekValueController;
  // State field(s) for DropDownDay widget.
  String? dropDownDayValue;
  FormFieldController<String>? dropDownDayValueController;
  // State field(s) for DropDownTime widget.
  String? dropDownTimeValue;
  FormFieldController<String>? dropDownTimeValueController;
  // Stores action output result for [Validate Form] action in Button widget.
  bool? validateform;
  // Stores action output result for [Backend Call - API (AddShiftPolicyWeeklySchedule)] action in Button widget.
  ApiCallResponse? apiResultyjp;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
