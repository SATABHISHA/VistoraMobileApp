import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import 'dart:ui';
import 'settings_location_country_component_widget.dart'
    show SettingsLocationCountryComponentWidget;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SettingsLocationCountryComponentModel
    extends FlutterFlowModel<SettingsLocationCountryComponentWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TxtCountryName widget.
  FocusNode? txtCountryNameFocusNode;
  TextEditingController? txtCountryNameTextController;
  String? Function(BuildContext, String?)?
      txtCountryNameTextControllerValidator;
  // Stores action output result for [Backend Call - API (AddCustomCountry)] action in Button widget.
  ApiCallResponse? apiResultbsv;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    txtCountryNameFocusNode?.dispose();
    txtCountryNameTextController?.dispose();
  }
}
