import '/backend/api_requests/api_calls.dart';
import '/dashboard/dashboard_common_components/holiday_list_component/holiday_list_component_widget.dart';
import '/dashboard/dashboard_common_components/hr_desk_bottom_sheet_quick_action_component/hr_desk_bottom_sheet_quick_action_component_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/payroll/components_web_mobile/component_payroll_month_selector/component_payroll_month_selector_widget.dart';
import 'dart:math';
import 'dart:ui';
import '/index.dart';
import 'bottom_navbar_web_component_copy_for_future_reference_widget.dart'
    show BottomNavbarWebComponentCopyForFutureReferenceWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class BottomNavbarWebComponentCopyForFutureReferenceModel
    extends FlutterFlowModel<
        BottomNavbarWebComponentCopyForFutureReferenceWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (GetCurrentMonthYear)] action in IconButton widget.
  ApiCallResponse? apiResultMonthAndYear;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
