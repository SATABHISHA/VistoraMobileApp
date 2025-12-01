import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/nav_bar_components/nav_bar_work_flow/nav_bar_work_flow_widget.dart';
import '/settings_page/automation/work_flow/common_components_web_mobile/add_work_flow_component/add_work_flow_component_widget.dart';
import '/settings_page/automation/work_flow/common_components_web_mobile/component_automation_workflow_delete_alert/component_automation_workflow_delete_alert_widget.dart';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import 'automation_time_office_widget.dart' show AutomationTimeOfficeWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AutomationTimeOfficeModel
    extends FlutterFlowModel<AutomationTimeOfficeWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (GeneratePublicUid)] action in Button widget.
  ApiCallResponse? publicUidOutputTimeOffcResult;
  // Model for NavBarWorkFlow component.
  late NavBarWorkFlowModel navBarWorkFlowModel;

  /// Query cache managers for this widget.

  final _queryCacheTimeOfficeManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheTimeOffice({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheTimeOfficeManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheTimeOfficeCache() => _queryCacheTimeOfficeManager.clear();
  void clearQueryCacheTimeOfficeCacheKey(String? uniqueKey) =>
      _queryCacheTimeOfficeManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    navBarWorkFlowModel = createModel(context, () => NavBarWorkFlowModel());
  }

  @override
  void dispose() {
    navBarWorkFlowModel.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCacheTimeOfficeCache();
  }
}
