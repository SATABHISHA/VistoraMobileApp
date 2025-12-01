import '/backend/api_requests/api_calls.dart';
import '/common_components/component_sucessful_parameterised/component_sucessful_parameterised_widget.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import 'component_file_upload_widget.dart' show ComponentFileUploadWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentFileUploadModel
    extends FlutterFlowModel<ComponentFileUploadWidget> {
  ///  State fields for stateful widgets in this component.

  bool isDataUploading_uploadDataU38 = false;
  FFUploadedFile uploadedLocalFile_uploadDataU38 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Backend Call - API (FmsUploadDocument)] action in Button widget.
  ApiCallResponse? apiResult6du;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
