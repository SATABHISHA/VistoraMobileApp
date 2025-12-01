import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/nav_bar_components/bottom_nav_bar_settings_component/bottom_nav_bar_settings_component_widget.dart';
import '/settings_page/core_hr/core_hr_vendor/vendor_web_components/vendor_details_component/vendor_details_component_widget.dart';
import 'dart:ui';
import 'core_hr_vendor_widget.dart' show CoreHrVendorWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CoreHrVendorModel extends FlutterFlowModel<CoreHrVendorWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Model for BottomNavBarSettingsComponent component.
  late BottomNavBarSettingsComponentModel bottomNavBarSettingsComponentModel;

  @override
  void initState(BuildContext context) {
    bottomNavBarSettingsComponentModel =
        createModel(context, () => BottomNavBarSettingsComponentModel());
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    bottomNavBarSettingsComponentModel.dispose();
  }
}
