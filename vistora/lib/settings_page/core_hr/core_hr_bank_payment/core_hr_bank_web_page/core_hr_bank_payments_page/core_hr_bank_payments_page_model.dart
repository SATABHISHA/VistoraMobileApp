import '/backend/api_requests/api_calls.dart';
import '/common_components/delete_component/delete_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/nav_bar_components/bottom_nav_bar_settings_component/bottom_nav_bar_settings_component_widget.dart';
import '/settings_page/core_hr/core_hr_bank_payment/bank_web_components/bank_acount_details_component/bank_acount_details_component_widget.dart';
import 'dart:ui';
import 'core_hr_bank_payments_page_widget.dart'
    show CoreHrBankPaymentsPageWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CoreHrBankPaymentsPageModel
    extends FlutterFlowModel<CoreHrBankPaymentsPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for BottomNavBarSettingsComponent component.
  late BottomNavBarSettingsComponentModel bottomNavBarSettingsComponentModel;

  @override
  void initState(BuildContext context) {
    bottomNavBarSettingsComponentModel =
        createModel(context, () => BottomNavBarSettingsComponentModel());
  }

  @override
  void dispose() {
    bottomNavBarSettingsComponentModel.dispose();
  }
}
