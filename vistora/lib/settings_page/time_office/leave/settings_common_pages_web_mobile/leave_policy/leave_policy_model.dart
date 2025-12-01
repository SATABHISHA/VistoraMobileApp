import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/nav_bar_components/nav_bar_time_shift/nav_bar_time_shift_widget.dart';
import '/settings_page/time_office/leave/settings_common_components_web_mobile/component_leave_policy/component_leave_policy_widget.dart';
import '/settings_page/time_office/leave/settings_common_components_web_mobile/leave_type/leave_type_widget.dart';
import '/settings_page/time_office/leave/settings_common_components_web_mobile/leave_type_settings/leave_type_settings_widget.dart';
import 'dart:ui';
import 'leave_policy_widget.dart' show LeavePolicyWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class LeavePolicyModel extends FlutterFlowModel<LeavePolicyWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for NavBarTimeShift component.
  late NavBarTimeShiftModel navBarTimeShiftModel;

  @override
  void initState(BuildContext context) {
    navBarTimeShiftModel = createModel(context, () => NavBarTimeShiftModel());
  }

  @override
  void dispose() {
    navBarTimeShiftModel.dispose();
  }
}
