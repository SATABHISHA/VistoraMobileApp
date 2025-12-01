import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import 'dart:ui';
import 'component_add_shift_mapping_widget.dart'
    show ComponentAddShiftMappingWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentAddShiftMappingModel
    extends FlutterFlowModel<ComponentAddShiftMappingWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for DropDownCompany widget.
  String? dropDownCompanyValue;
  FormFieldController<String>? dropDownCompanyValueController;
  // State field(s) for DropDownShiftCode widget.
  String? dropDownShiftCodeValue;
  FormFieldController<String>? dropDownShiftCodeValueController;
  // Stores action output result for [Backend Call - API (AddCompanyShiftPolicy)] action in Button widget.
  ApiCallResponse? apiResulteyg;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
