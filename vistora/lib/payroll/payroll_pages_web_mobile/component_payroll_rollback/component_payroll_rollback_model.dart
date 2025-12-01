import '/backend/api_requests/api_calls.dart';
import '/common_components/component_sucessful_parameterised/component_sucessful_parameterised_widget.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'component_payroll_rollback_widget.dart'
    show ComponentPayrollRollbackWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentPayrollRollbackModel
    extends FlutterFlowModel<ComponentPayrollRollbackWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (PayrollRollbackByMonth)] action in Button widget.
  ApiCallResponse? apiResultmpm;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
