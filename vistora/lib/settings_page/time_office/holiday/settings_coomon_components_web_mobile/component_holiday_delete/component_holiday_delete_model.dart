import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/common_components/successful_deleted_component/successful_deleted_component_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'component_holiday_delete_widget.dart' show ComponentHolidayDeleteWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentHolidayDeleteModel
    extends FlutterFlowModel<ComponentHolidayDeleteWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (DeleteHolidayByPuid)] action in Button widget.
  ApiCallResponse? apiResultDeleteHoliday;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
