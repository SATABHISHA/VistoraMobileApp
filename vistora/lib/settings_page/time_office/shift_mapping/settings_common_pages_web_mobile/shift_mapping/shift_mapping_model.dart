import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/nav_bar_components/nav_bar_time_shift/nav_bar_time_shift_widget.dart';
import '/settings_page/time_office/shift_mapping/settings_common_components_web_mobile/component_add_shift_mapping/component_add_shift_mapping_widget.dart';
import '/settings_page/time_office/shift_mapping/settings_common_components_web_mobile/component_delete_company_shift_mapping/component_delete_company_shift_mapping_widget.dart';
import 'dart:ui';
import 'shift_mapping_widget.dart' show ShiftMappingWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ShiftMappingModel extends FlutterFlowModel<ShiftMappingWidget> {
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
