import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'component_salary_report_view_at_a_glance_model.dart';
export 'component_salary_report_view_at_a_glance_model.dart';

class ComponentSalaryReportViewAtAGlanceWidget extends StatefulWidget {
  const ComponentSalaryReportViewAtAGlanceWidget({
    super.key,
    required this.companyNameForSalaryRpt,
  });

  final String? companyNameForSalaryRpt;

  @override
  State<ComponentSalaryReportViewAtAGlanceWidget> createState() =>
      _ComponentSalaryReportViewAtAGlanceWidgetState();
}

class _ComponentSalaryReportViewAtAGlanceWidgetState
    extends State<ComponentSalaryReportViewAtAGlanceWidget> {
  late ComponentSalaryReportViewAtAGlanceModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model =
        createModel(context, () => ComponentSalaryReportViewAtAGlanceModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Container(
      width: MediaQuery.sizeOf(context).width * 0.95,
      height: MediaQuery.sizeOf(context).height * 0.9,
      decoration: BoxDecoration(
        color: Color(0xFFE9701E),
      ),
      child: Container(
        width: MediaQuery.sizeOf(context).width * 1.0,
        height: MediaQuery.sizeOf(context).height * 1.0,
        child: custom_widgets.DetailedPayrollWidget(
          width: MediaQuery.sizeOf(context).width * 1.0,
          height: MediaQuery.sizeOf(context).height * 1.0,
          corpId: FFAppState().CorpId,
          companyName: widget!.companyNameForSalaryRpt!,
          year: FFAppState().payrollYear,
          month: FFAppState().payrollMonth,
          apiBaseUrl: 'https://vistora.sroy.es/public',
        ),
      ),
    );
  }
}
