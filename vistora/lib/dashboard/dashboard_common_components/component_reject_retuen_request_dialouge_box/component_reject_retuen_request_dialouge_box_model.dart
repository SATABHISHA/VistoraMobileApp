import '/backend/api_requests/api_calls.dart';
import '/common_components/component_sucessful_parameterised/component_sucessful_parameterised_widget.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'component_reject_retuen_request_dialouge_box_widget.dart'
    show ComponentRejectRetuenRequestDialougeBoxWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentRejectRetuenRequestDialougeBoxModel
    extends FlutterFlowModel<ComponentRejectRetuenRequestDialougeBoxWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextFieldReason widget.
  FocusNode? textFieldReasonFocusNode;
  TextEditingController? textFieldReasonTextController;
  String? Function(BuildContext, String?)?
      textFieldReasonTextControllerValidator;
  // Stores action output result for [Backend Call - API (UpdateLeaveRequestByAdminAndSupervisors)] action in Button widget.
  ApiCallResponse? apiResult3d8;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldReasonFocusNode?.dispose();
    textFieldReasonTextController?.dispose();
  }
}
