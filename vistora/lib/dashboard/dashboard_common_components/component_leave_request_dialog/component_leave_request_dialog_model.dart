import '/backend/api_requests/api_calls.dart';
import '/common_components/component_sucessful_parameterised/component_sucessful_parameterised_widget.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'component_leave_request_dialog_widget.dart'
    show ComponentLeaveRequestDialogWidget;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentLeaveRequestDialogModel
    extends FlutterFlowModel<ComponentLeaveRequestDialogWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for DropDownReason widget.
  String? dropDownReasonValue;
  FormFieldController<String>? dropDownReasonValueController;
  // State field(s) for TextFieldDescription widget.
  FocusNode? textFieldDescriptionFocusNode;
  TextEditingController? textFieldDescriptionTextController;
  String? Function(BuildContext, String?)?
      textFieldDescriptionTextControllerValidator;
  String? _textFieldDescriptionTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Please provide details about your leave request... is required';
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (AddLeaveRequest)] action in Button widget.
  ApiCallResponse? apiResult0tu;

  @override
  void initState(BuildContext context) {
    textFieldDescriptionTextControllerValidator =
        _textFieldDescriptionTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldDescriptionFocusNode?.dispose();
    textFieldDescriptionTextController?.dispose();
  }
}
