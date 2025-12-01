import '/backend/api_requests/api_calls.dart';
import '/employee_directory/employee_directory_web_components/add_nominee_details_component/add_nominee_details_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import 'nominee_details_component_widget.dart'
    show NomineeDetailsComponentWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class NomineeDetailsComponentModel
    extends FlutterFlowModel<NomineeDetailsComponentWidget> {
  /// Query cache managers for this widget.

  final _queryCacheNomineeListManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheNomineeList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheNomineeListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheNomineeListCache() =>
      _queryCacheNomineeListManager.clear();
  void clearQueryCacheNomineeListCacheKey(String? uniqueKey) =>
      _queryCacheNomineeListManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearQueryCacheNomineeListCache();
  }
}
