import '/backend/api_requests/api_calls.dart';
import '/common_components/component_sucessful_parameterised/component_sucessful_parameterised_widget.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_page/automation/role/common_components_web_mobile/add_role_component/add_role_component_widget.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/request_manager.dart';

import 'employee_assign_add_role_component_widget.dart'
    show EmployeeAssignAddRoleComponentWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EmployeeAssignAddRoleComponentModel
    extends FlutterFlowModel<EmployeeAssignAddRoleComponentWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for DropDownRole widget.
  String? dropDownRoleValue;
  FormFieldController<String>? dropDownRoleValueController;
  // State field(s) for DropDownEmployees widget.
  List<String>? dropDownEmployeesValue;
  FormFieldController<List<String>>? dropDownEmployeesValueController;
  // State field(s) for DropDownCompany widget.
  List<String>? dropDownCompanyValue;
  FormFieldController<List<String>>? dropDownCompanyValueController;
  // State field(s) for DropDownBusinesUnit widget.
  List<String>? dropDownBusinesUnitValue;
  FormFieldController<List<String>>? dropDownBusinesUnitValueController;
  // State field(s) for DropDownDepartment widget.
  List<String>? dropDownDepartmentValue;
  FormFieldController<List<String>>? dropDownDepartmentValueController;
  // State field(s) for DropDownSubDepartment widget.
  List<String>? dropDownSubDepartmentValue;
  FormFieldController<List<String>>? dropDownSubDepartmentValueController;
  // State field(s) for DropDownDesignation widget.
  List<String>? dropDownDesignationValue;
  FormFieldController<List<String>>? dropDownDesignationValueController;
  // State field(s) for DropDownGrade widget.
  List<String>? dropDownGradeValue;
  FormFieldController<List<String>>? dropDownGradeValueController;
  // State field(s) for DropDownLevel widget.
  List<String>? dropDownLevelValue;
  FormFieldController<List<String>>? dropDownLevelValueController;
  // State field(s) for DropDownRegion widget.
  List<String>? dropDownRegionValue;
  FormFieldController<List<String>>? dropDownRegionValueController;
  // State field(s) for DropDownBranch widget.
  List<String>? dropDownBranchValue;
  FormFieldController<List<String>>? dropDownBranchValueController;
  // State field(s) for DropDownSubBranch widget.
  List<String>? dropDownSubBranchValue;
  FormFieldController<List<String>>? dropDownSubBranchValueController;
  // Stores action output result for [Backend Call - API (AddEmployeeAssignedRoles)] action in Button widget.
  ApiCallResponse? apiResult2c4;

  /// Query cache managers for this widget.

  final _queryCacheRoleDropDownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheRoleDropDown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheRoleDropDownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheRoleDropDownCache() =>
      _queryCacheRoleDropDownManager.clear();
  void clearQueryCacheRoleDropDownCacheKey(String? uniqueKey) =>
      _queryCacheRoleDropDownManager.clearRequest(uniqueKey);

  final _queryCacheEmployeeDropDownListManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheEmployeeDropDownList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheEmployeeDropDownListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheEmployeeDropDownListCache() =>
      _queryCacheEmployeeDropDownListManager.clear();
  void clearQueryCacheEmployeeDropDownListCacheKey(String? uniqueKey) =>
      _queryCacheEmployeeDropDownListManager.clearRequest(uniqueKey);

  final _queryCacheCompanyDropDownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheCompanyDropDown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheCompanyDropDownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheCompanyDropDownCache() =>
      _queryCacheCompanyDropDownManager.clear();
  void clearQueryCacheCompanyDropDownCacheKey(String? uniqueKey) =>
      _queryCacheCompanyDropDownManager.clearRequest(uniqueKey);

  final _queryCacheBusinessUnitDropDownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheBusinessUnitDropDown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheBusinessUnitDropDownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheBusinessUnitDropDownCache() =>
      _queryCacheBusinessUnitDropDownManager.clear();
  void clearQueryCacheBusinessUnitDropDownCacheKey(String? uniqueKey) =>
      _queryCacheBusinessUnitDropDownManager.clearRequest(uniqueKey);

  final _queryCacheDepartmentDropDownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheDepartmentDropDown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheDepartmentDropDownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheDepartmentDropDownCache() =>
      _queryCacheDepartmentDropDownManager.clear();
  void clearQueryCacheDepartmentDropDownCacheKey(String? uniqueKey) =>
      _queryCacheDepartmentDropDownManager.clearRequest(uniqueKey);

  final _queryCacheSubDepartmentDropDownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheSubDepartmentDropDown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheSubDepartmentDropDownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheSubDepartmentDropDownCache() =>
      _queryCacheSubDepartmentDropDownManager.clear();
  void clearQueryCacheSubDepartmentDropDownCacheKey(String? uniqueKey) =>
      _queryCacheSubDepartmentDropDownManager.clearRequest(uniqueKey);

  final _queryCacheDesignationDesignationDropDownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheDesignationDesignationDropDown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheDesignationDesignationDropDownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheDesignationDesignationDropDownCache() =>
      _queryCacheDesignationDesignationDropDownManager.clear();
  void clearQueryCacheDesignationDesignationDropDownCacheKey(
          String? uniqueKey) =>
      _queryCacheDesignationDesignationDropDownManager.clearRequest(uniqueKey);

  final _queryCacheGradeDropDownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheGradeDropDown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheGradeDropDownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheGradeDropDownCache() =>
      _queryCacheGradeDropDownManager.clear();
  void clearQueryCacheGradeDropDownCacheKey(String? uniqueKey) =>
      _queryCacheGradeDropDownManager.clearRequest(uniqueKey);

  final _queryCacheRegionDropDownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheRegionDropDown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheRegionDropDownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheRegionDropDownCache() =>
      _queryCacheRegionDropDownManager.clear();
  void clearQueryCacheRegionDropDownCacheKey(String? uniqueKey) =>
      _queryCacheRegionDropDownManager.clearRequest(uniqueKey);

  final _queryCacheBranchManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheBranch({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheBranchManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheBranchCache() => _queryCacheBranchManager.clear();
  void clearQueryCacheBranchCacheKey(String? uniqueKey) =>
      _queryCacheBranchManager.clearRequest(uniqueKey);

  final _queryCacheSubBranchManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheSubBranch({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheSubBranchManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheSubBranchCache() => _queryCacheSubBranchManager.clear();
  void clearQueryCacheSubBranchCacheKey(String? uniqueKey) =>
      _queryCacheSubBranchManager.clearRequest(uniqueKey);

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
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearQueryCacheRoleDropDownCache();

    clearQueryCacheEmployeeDropDownListCache();

    clearQueryCacheCompanyDropDownCache();

    clearQueryCacheBusinessUnitDropDownCache();

    clearQueryCacheDepartmentDropDownCache();

    clearQueryCacheSubDepartmentDropDownCache();

    clearQueryCacheDesignationDesignationDropDownCache();

    clearQueryCacheGradeDropDownCache();

    clearQueryCacheRegionDropDownCache();

    clearQueryCacheBranchCache();

    clearQueryCacheSubBranchCache();

    clearQueryCacheLevelDropDownCache();
  }
}
