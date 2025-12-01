import '/backend/api_requests/api_calls.dart';
import '/common_components/component_sucessful_parameterised/component_sucessful_parameterised_widget.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'component_news_feed_post_widget.dart' show ComponentNewsFeedPostWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentNewsFeedPostModel
    extends FlutterFlowModel<ComponentNewsFeedPostWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextFieldPost widget.
  FocusNode? textFieldPostFocusNode;
  TextEditingController? textFieldPostTextController;
  String? Function(BuildContext, String?)? textFieldPostTextControllerValidator;
  // Stores action output result for [Backend Call - API (GetCurrentDateTime)] action in Button widget.
  ApiCallResponse? currentDateTimeResponseData;
  // Stores action output result for [Backend Call - API (PostNews)] action in Button widget.
  ApiCallResponse? apiResultPostNews;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldPostFocusNode?.dispose();
    textFieldPostTextController?.dispose();
  }
}
