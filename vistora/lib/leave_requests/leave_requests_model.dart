import '/components/component_leave_requests_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'leave_requests_widget.dart' show LeaveRequestsWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class LeaveRequestsModel extends FlutterFlowModel<LeaveRequestsWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for ComponentLeaveRequests component.
  late ComponentLeaveRequestsModel componentLeaveRequestsModel;

  @override
  void initState(BuildContext context) {
    componentLeaveRequestsModel =
        createModel(context, () => ComponentLeaveRequestsModel());
  }

  @override
  void dispose() {
    componentLeaveRequestsModel.dispose();
  }
}
