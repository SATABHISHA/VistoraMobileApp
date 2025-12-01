import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/payroll/components_web_mobile/component_payroll_month_selector/component_payroll_month_selector_widget.dart';
import 'payroll_month_selection_widget.dart' show PayrollMonthSelectionWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PayrollMonthSelectionModel
    extends FlutterFlowModel<PayrollMonthSelectionWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for ComponentPayrollMonthSelector component.
  late ComponentPayrollMonthSelectorModel componentPayrollMonthSelectorModel;

  @override
  void initState(BuildContext context) {
    componentPayrollMonthSelectorModel =
        createModel(context, () => ComponentPayrollMonthSelectorModel());
  }

  @override
  void dispose() {
    componentPayrollMonthSelectorModel.dispose();
  }
}
