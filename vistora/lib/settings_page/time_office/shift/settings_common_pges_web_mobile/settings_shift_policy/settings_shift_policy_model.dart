import '/backend/api_requests/api_calls.dart';
import '/common_components/delete_component/delete_component_widget.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/nav_bar_components/nav_bar_time_shift/nav_bar_time_shift_widget.dart';
import '/settings_page/time_office/shift/settings_common_components_web_mobile/component_shift_policy/component_shift_policy_widget.dart';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import 'settings_shift_policy_widget.dart' show SettingsShiftPolicyWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SettingsShiftPolicyModel
    extends FlutterFlowModel<SettingsShiftPolicyWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (GeneratePublicUid)] action in Button widget.
  ApiCallResponse? publicUidResponseData;
  // Model for NavBarTimeShift component.
  late NavBarTimeShiftModel navBarTimeShiftModel;

  /// Query cache managers for this widget.

  final _queryCacheShiftPolicyGridManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheShiftPolicyGrid({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheShiftPolicyGridManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheShiftPolicyGridCache() =>
      _queryCacheShiftPolicyGridManager.clear();
  void clearQueryCacheShiftPolicyGridCacheKey(String? uniqueKey) =>
      _queryCacheShiftPolicyGridManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    navBarTimeShiftModel = createModel(context, () => NavBarTimeShiftModel());
  }

  @override
  void dispose() {
    navBarTimeShiftModel.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCacheShiftPolicyGridCache();
  }
}
