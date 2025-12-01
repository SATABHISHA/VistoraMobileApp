import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/common_components/successful_deleted_component/successful_deleted_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/nav_bar_components/navbar_payroll/navbar_payroll_widget.dart';
import '/settings_page/payroll/pay_group/settings_common_components_web_mobile/component_formula_builder/component_formula_builder_widget.dart';
import '/settings_page/payroll/pay_group/settings_common_components_web_mobile/component_pay_group_configuration/component_pay_group_configuration_widget.dart';
import '/settings_page/payroll/pay_group/settings_common_components_web_mobile/pay_component/pay_component_widget.dart';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import 'pay_group_widget.dart' show PayGroupWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PayGroupModel extends FlutterFlowModel<PayGroupWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (DeletePayGroupConfiguration)] action in IconButton widget.
  ApiCallResponse? apiResultDeletePayGroupConfiguration;
  // Stores action output result for [Backend Call - API (GeneratePublicUid)] action in Button widget.
  ApiCallResponse? apiResultnwPublicUid;
  // Stores action output result for [Backend Call - API (DeletePayComponentByPuid)] action in IconButton widget.
  ApiCallResponse? apiResult6rb;
  // Model for NavbarPayroll component.
  late NavbarPayrollModel navbarPayrollModel;

  /// Query cache managers for this widget.

  final _queryCachePayGroupListManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCachePayGroupList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCachePayGroupListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCachePayGroupListCache() =>
      _queryCachePayGroupListManager.clear();
  void clearQueryCachePayGroupListCacheKey(String? uniqueKey) =>
      _queryCachePayGroupListManager.clearRequest(uniqueKey);

  final _queryCachePayComponentListManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCachePayComponentList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCachePayComponentListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCachePayComponentListCache() =>
      _queryCachePayComponentListManager.clear();
  void clearQueryCachePayComponentListCacheKey(String? uniqueKey) =>
      _queryCachePayComponentListManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    navbarPayrollModel = createModel(context, () => NavbarPayrollModel());
  }

  @override
  void dispose() {
    navbarPayrollModel.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCachePayGroupListCache();

    clearQueryCachePayComponentListCache();
  }
}
