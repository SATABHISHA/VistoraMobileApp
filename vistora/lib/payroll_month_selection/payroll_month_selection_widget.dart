import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/payroll/components_web_mobile/component_payroll_month_selector/component_payroll_month_selector_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'payroll_month_selection_model.dart';
export 'payroll_month_selection_model.dart';

/// create a lucrative and colorful component that will show all months in
/// each box with different colored box and one proceed button and cancel
/// button
class PayrollMonthSelectionWidget extends StatefulWidget {
  const PayrollMonthSelectionWidget({super.key});

  static String routeName = 'PayrollMonthSelection';
  static String routePath = '/payrollMonthSelection';

  @override
  State<PayrollMonthSelectionWidget> createState() =>
      _PayrollMonthSelectionWidgetState();
}

class _PayrollMonthSelectionWidgetState
    extends State<PayrollMonthSelectionWidget> {
  late PayrollMonthSelectionModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PayrollMonthSelectionModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          top: true,
          child: wrapWithModel(
            model: _model.componentPayrollMonthSelectorModel,
            updateCallback: () => safeSetState(() {}),
            child: ComponentPayrollMonthSelectorWidget(),
          ),
        ),
      ),
    );
  }
}
