import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/nav_bar_components/nav_bar_work_flow/nav_bar_work_flow_widget.dart';
import '/settings_page/automation/work_flow/common_components_web_mobile/add_work_flow_component/add_work_flow_component_widget.dart';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import 'automation_asset_widget.dart' show AutomationAssetWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AutomationAssetModel extends FlutterFlowModel<AutomationAssetWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for NavBarWorkFlow component.
  late NavBarWorkFlowModel navBarWorkFlowModel;

  /// Query cache managers for this widget.

  final _queryCacheAssetListManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheAssetList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheAssetListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheAssetListCache() => _queryCacheAssetListManager.clear();
  void clearQueryCacheAssetListCacheKey(String? uniqueKey) =>
      _queryCacheAssetListManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    navBarWorkFlowModel = createModel(context, () => NavBarWorkFlowModel());
  }

  @override
  void dispose() {
    navBarWorkFlowModel.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCacheAssetListCache();
  }
}
