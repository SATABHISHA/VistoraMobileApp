import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'component_custom_annual_gross_text_field_widget.dart'
    show ComponentCustomAnnualGrossTextFieldWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentCustomAnnualGrossTextFieldModel
    extends FlutterFlowModel<ComponentCustomAnnualGrossTextFieldWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextFieldAnnualGross widget.
  FocusNode? textFieldAnnualGrossFocusNode;
  TextEditingController? textFieldAnnualGrossTextController;
  String? Function(BuildContext, String?)?
      textFieldAnnualGrossTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldAnnualGrossFocusNode?.dispose();
    textFieldAnnualGrossTextController?.dispose();
  }
}
