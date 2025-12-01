import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/nav_bar_components/bottom_nav_bar_hr_desk_component/bottom_nav_bar_hr_desk_component_widget.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'emplloyee_directory_widget.dart' show EmplloyeeDirectoryWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EmplloyeeDirectoryModel
    extends FlutterFlowModel<EmplloyeeDirectoryWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextFieldSearchListView widget.
  FocusNode? textFieldSearchListViewFocusNode;
  TextEditingController? textFieldSearchListViewTextController;
  String? Function(BuildContext, String?)?
      textFieldSearchListViewTextControllerValidator;
  // Model for BottomNavBarHrDeskComponent component.
  late BottomNavBarHrDeskComponentModel bottomNavBarHrDeskComponentModel;

  @override
  void initState(BuildContext context) {
    bottomNavBarHrDeskComponentModel =
        createModel(context, () => BottomNavBarHrDeskComponentModel());
  }

  @override
  void dispose() {
    textFieldSearchListViewFocusNode?.dispose();
    textFieldSearchListViewTextController?.dispose();

    bottomNavBarHrDeskComponentModel.dispose();
  }
}
