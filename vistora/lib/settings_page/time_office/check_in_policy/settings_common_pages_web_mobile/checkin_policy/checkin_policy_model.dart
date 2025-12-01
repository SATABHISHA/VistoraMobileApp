import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/settings_page/time_office/check_in_policy/settings_common_components_web_mobile/component_settings_time_office_checkin_policy/component_settings_time_office_checkin_policy_widget.dart';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import 'checkin_policy_widget.dart' show CheckinPolicyWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CheckinPolicyModel extends FlutterFlowModel<CheckinPolicyWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (GeneratePublicUid)] action in Button widget.
  ApiCallResponse? generatePuidResponseData;

  /// Query cache managers for this widget.

  final _queryCacheCheckInPolicyManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheCheckInPolicy({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheCheckInPolicyManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheCheckInPolicyCache() =>
      _queryCacheCheckInPolicyManager.clear();
  void clearQueryCacheCheckInPolicyCacheKey(String? uniqueKey) =>
      _queryCacheCheckInPolicyManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearQueryCacheCheckInPolicyCache();
  }
}
