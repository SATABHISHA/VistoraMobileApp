import '/backend/api_requests/api_calls.dart';
import '/employee_directory/employee_directory_web_components/add_employee_insurance_details_component/add_employee_insurance_details_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import 'insurance_details_component_widget.dart'
    show InsuranceDetailsComponentWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class InsuranceDetailsComponentModel
    extends FlutterFlowModel<InsuranceDetailsComponentWidget> {
  /// Query cache managers for this widget.

  final _queryCacheIEmployeeInsuranceDetailsManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheIEmployeeInsuranceDetails({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheIEmployeeInsuranceDetailsManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheIEmployeeInsuranceDetailsCache() =>
      _queryCacheIEmployeeInsuranceDetailsManager.clear();
  void clearQueryCacheIEmployeeInsuranceDetailsCacheKey(String? uniqueKey) =>
      _queryCacheIEmployeeInsuranceDetailsManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearQueryCacheIEmployeeInsuranceDetailsCache();
  }
}
