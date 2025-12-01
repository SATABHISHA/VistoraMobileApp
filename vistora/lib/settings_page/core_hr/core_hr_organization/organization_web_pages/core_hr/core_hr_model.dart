import '/backend/api_requests/api_calls.dart';
import '/common_components/delete_component/delete_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/nav_bar_components/bottom_nav_bar_settings_component/bottom_nav_bar_settings_component_widget.dart';
import '/settings_page/core_hr/core_hr_organization/organization_common_components/settings_core_hr_add_designation_component/settings_core_hr_add_designation_component_widget.dart';
import '/settings_page/core_hr/core_hr_organization/organization_common_components/settings_core_hr_business_unit_component/settings_core_hr_business_unit_component_widget.dart';
import '/settings_page/core_hr/core_hr_organization/organization_common_components/settings_core_hr_department_component/settings_core_hr_department_component_widget.dart';
import '/settings_page/core_hr/core_hr_organization/organization_common_components/settings_core_hr_grade_component/settings_core_hr_grade_component_widget.dart';
import '/settings_page/core_hr/core_hr_organization/organization_common_components/settings_core_hr_organization_level_component/settings_core_hr_organization_level_component_widget.dart';
import '/settings_page/core_hr/core_hr_organization/organization_common_components/settings_core_hr_sub_department_component/settings_core_hr_sub_department_component_widget.dart';
import '/settings_page/core_hr/core_hr_organization/organization_web_components/settings_core_hr_company_component/settings_core_hr_company_component_widget.dart';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import 'core_hr_widget.dart' show CoreHrWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CoreHrModel extends FlutterFlowModel<CoreHrWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for BottomNavBarSettingsComponent component.
  late BottomNavBarSettingsComponentModel bottomNavBarSettingsComponentModel;

  /// Query cache managers for this widget.

  final _queryCacheCompanyListManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheCompanyList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheCompanyListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheCompanyListCache() =>
      _queryCacheCompanyListManager.clear();
  void clearQueryCacheCompanyListCacheKey(String? uniqueKey) =>
      _queryCacheCompanyListManager.clearRequest(uniqueKey);

  final _queryCacheBusinessUnitManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheBusinessUnit({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheBusinessUnitManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheBusinessUnitCache() =>
      _queryCacheBusinessUnitManager.clear();
  void clearQueryCacheBusinessUnitCacheKey(String? uniqueKey) =>
      _queryCacheBusinessUnitManager.clearRequest(uniqueKey);

  final _queryCacheDepartmentListManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheDepartmentList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheDepartmentListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheDepartmentListCache() =>
      _queryCacheDepartmentListManager.clear();
  void clearQueryCacheDepartmentListCacheKey(String? uniqueKey) =>
      _queryCacheDepartmentListManager.clearRequest(uniqueKey);

  final _queryCacheSubDepartmentListManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheSubDepartmentList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheSubDepartmentListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheSubDepartmentListCache() =>
      _queryCacheSubDepartmentListManager.clear();
  void clearQueryCacheSubDepartmentListCacheKey(String? uniqueKey) =>
      _queryCacheSubDepartmentListManager.clearRequest(uniqueKey);

  final _queryCacheDesignationListManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheDesignationList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheDesignationListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheDesignationListCache() =>
      _queryCacheDesignationListManager.clear();
  void clearQueryCacheDesignationListCacheKey(String? uniqueKey) =>
      _queryCacheDesignationListManager.clearRequest(uniqueKey);

  final _queryCacheGradeListManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheGradeList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheGradeListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheGradeListCache() => _queryCacheGradeListManager.clear();
  void clearQueryCacheGradeListCacheKey(String? uniqueKey) =>
      _queryCacheGradeListManager.clearRequest(uniqueKey);

  final _queryCacheLevelDropDownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheLevelDropDown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheLevelDropDownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheLevelDropDownCache() =>
      _queryCacheLevelDropDownManager.clear();
  void clearQueryCacheLevelDropDownCacheKey(String? uniqueKey) =>
      _queryCacheLevelDropDownManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    bottomNavBarSettingsComponentModel =
        createModel(context, () => BottomNavBarSettingsComponentModel());
  }

  @override
  void dispose() {
    bottomNavBarSettingsComponentModel.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCacheCompanyListCache();

    clearQueryCacheBusinessUnitCache();

    clearQueryCacheDepartmentListCache();

    clearQueryCacheSubDepartmentListCache();

    clearQueryCacheDesignationListCache();

    clearQueryCacheGradeListCache();

    clearQueryCacheLevelDropDownCache();
  }
}
