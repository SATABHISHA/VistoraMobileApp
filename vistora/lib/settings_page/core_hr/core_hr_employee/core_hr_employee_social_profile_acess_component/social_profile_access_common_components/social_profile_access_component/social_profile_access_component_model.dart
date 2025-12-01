import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'social_profile_access_component_widget.dart'
    show SocialProfileAccessComponentWidget;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SocialProfileAccessComponentModel
    extends FlutterFlowModel<SocialProfileAccessComponentWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextFieldProfileMenuName widget.
  FocusNode? textFieldProfileMenuNameFocusNode;
  TextEditingController? textFieldProfileMenuNameTextController;
  String? Function(BuildContext, String?)?
      textFieldProfileMenuNameTextControllerValidator;
  String? _textFieldProfileMenuNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for Switch widget.
  bool? switchValue1;
  // State field(s) for Switch widget.
  bool? switchValue2;
  // Stores action output result for [Backend Call - API (AddSocialProfileAccess)] action in Button widget.
  ApiCallResponse? apiResult7dq;
  // Stores action output result for [Backend Call - API (UpdateSocialProfileAccess)] action in ButtonUpdate widget.
  ApiCallResponse? apiResultez6;

  @override
  void initState(BuildContext context) {
    textFieldProfileMenuNameTextControllerValidator =
        _textFieldProfileMenuNameTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldProfileMenuNameFocusNode?.dispose();
    textFieldProfileMenuNameTextController?.dispose();
  }
}
