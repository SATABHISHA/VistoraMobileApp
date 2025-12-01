import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/nav_bar_components/bottom_nav_bar_settings_component/bottom_nav_bar_settings_component_widget.dart';
import '/settings_page/core_hr/core_hr_customer_details/customer_common_components/customer_details_component/customer_details_component_widget.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'core_hr_customer_details_page_widget.dart'
    show CoreHrCustomerDetailsPageWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class CoreHrCustomerDetailsPageModel
    extends FlutterFlowModel<CoreHrCustomerDetailsPageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextFieldSearchListView widget.
  FocusNode? textFieldSearchListViewFocusNode;
  TextEditingController? textFieldSearchListViewTextController;
  String? Function(BuildContext, String?)?
      textFieldSearchListViewTextControllerValidator;
  // Model for BottomNavBarSettingsComponent component.
  late BottomNavBarSettingsComponentModel bottomNavBarSettingsComponentModel;

  @override
  void initState(BuildContext context) {
    bottomNavBarSettingsComponentModel =
        createModel(context, () => BottomNavBarSettingsComponentModel());
  }

  @override
  void dispose() {
    textFieldSearchListViewFocusNode?.dispose();
    textFieldSearchListViewTextController?.dispose();

    bottomNavBarSettingsComponentModel.dispose();
  }
}
