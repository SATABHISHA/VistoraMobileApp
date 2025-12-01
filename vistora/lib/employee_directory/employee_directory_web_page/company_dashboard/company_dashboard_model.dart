import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/nav_bar_components/bottom_navbar_web_component/bottom_navbar_web_component_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'company_dashboard_widget.dart' show CompanyDashboardWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CompanyDashboardModel extends FlutterFlowModel<CompanyDashboardWidget> {
  ///  State fields for stateful widgets in this page.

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
