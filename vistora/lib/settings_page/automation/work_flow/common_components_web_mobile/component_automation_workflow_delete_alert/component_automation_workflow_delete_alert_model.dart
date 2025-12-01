import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/common_components/successful_deleted_component/successful_deleted_component_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'component_automation_workflow_delete_alert_widget.dart'
    show ComponentAutomationWorkflowDeleteAlertWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentAutomationWorkflowDeleteAlertModel
    extends FlutterFlowModel<ComponentAutomationWorkflowDeleteAlertWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (DeleteWorkFlowAutomation)] action in Button widget.
  ApiCallResponse? apiResultptd;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
