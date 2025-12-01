import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/nav_bar_components/bottom_navbar_web_component/bottom_navbar_web_component_widget.dart';
import 'dart:math';
import 'dart:ui';
import '/index.dart';
import 'settings_widget.dart' show SettingsWidget;
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SettingsModel extends FlutterFlowModel<SettingsWidget> {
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
