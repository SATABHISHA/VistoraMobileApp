import '/components/component_leave_requests_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'leave_requests_model.dart';
export 'leave_requests_model.dart';

/// create a lucrative colourful design component of  leave request component
/// containing leave requests lists containing lists name, from_date, to_date,
/// and having lucrative Approve, Reject, Return buttons
class LeaveRequestsWidget extends StatefulWidget {
  const LeaveRequestsWidget({super.key});

  static String routeName = 'LeaveRequests';
  static String routePath = '/leaveRequests';

  @override
  State<LeaveRequestsWidget> createState() => _LeaveRequestsWidgetState();
}

class _LeaveRequestsWidgetState extends State<LeaveRequestsWidget> {
  late LeaveRequestsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LeaveRequestsModel());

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
            model: _model.componentLeaveRequestsModel,
            updateCallback: () => safeSetState(() {}),
            child: ComponentLeaveRequestsWidget(),
          ),
        ),
      ),
    );
  }
}
