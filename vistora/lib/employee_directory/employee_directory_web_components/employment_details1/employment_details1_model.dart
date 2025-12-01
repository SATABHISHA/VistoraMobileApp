import '/backend/api_requests/api_calls.dart';
import '/common_components/component_update_alert/component_update_alert_widget.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_branch/component_branch_widget.dart';
import '/settings_components/component_confirmation_status/component_confirmation_status_widget.dart';
import '/settings_components/component_employment_status/component_employment_status_widget.dart';
import '/settings_components/component_employment_type/component_employment_type_widget.dart';
import '/settings_components/component_region/component_region_widget.dart';
import '/settings_components/component_successful_notification/component_successful_notification_widget.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import '/settings_components/components_sub_branch/components_sub_branch_widget.dart';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import 'employment_details1_widget.dart' show EmploymentDetails1Widget;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EmploymentDetails1Model
    extends FlutterFlowModel<EmploymentDetails1Widget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for DropDownCompany widget.
  String? dropDownCompanyValue;
  FormFieldController<String>? dropDownCompanyValueController;
  // State field(s) for TextFieldDateOfJoining widget.
  FocusNode? textFieldDateOfJoiningFocusNode;
  TextEditingController? textFieldDateOfJoiningTextController;
  String? Function(BuildContext, String?)?
      textFieldDateOfJoiningTextControllerValidator;
  String? _textFieldDateOfJoiningTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'dd/MM/yyyy is required';
    }

    return null;
  }

  DateTime? datePicked;
  // State field(s) for TextFieldEmpCode widget.
  FocusNode? textFieldEmpCodeFocusNode;
  TextEditingController? textFieldEmpCodeTextController;
  String? Function(BuildContext, String?)?
      textFieldEmpCodeTextControllerValidator;
  // State field(s) for TextFieldBiometricId widget.
  FocusNode? textFieldBiometricIdFocusNode;
  TextEditingController? textFieldBiometricIdTextController;
  String? Function(BuildContext, String?)?
      textFieldBiometricIdTextControllerValidator;
  // State field(s) for DropDownBusinessUnit widget.
  String? dropDownBusinessUnitValue;
  FormFieldController<String>? dropDownBusinessUnitValueController;
  // State field(s) for DropDownDepartment widget.
  String? dropDownDepartmentValue;
  FormFieldController<String>? dropDownDepartmentValueController;
  // State field(s) for DropDownSubDepartment widget.
  String? dropDownSubDepartmentValue;
  FormFieldController<String>? dropDownSubDepartmentValueController;
  // State field(s) for DropDownDesignation widget.
  String? dropDownDesignationValue;
  FormFieldController<String>? dropDownDesignationValueController;
  // State field(s) for DropDownRegion widget.
  String? dropDownRegionValue;
  FormFieldController<String>? dropDownRegionValueController;
  // State field(s) for DropDownBranch widget.
  String? dropDownBranchValue;
  FormFieldController<String>? dropDownBranchValueController;
  // State field(s) for DropDownSubBranch widget.
  String? dropDownSubBranchValue;
  FormFieldController<String>? dropDownSubBranchValueController;
  // State field(s) for DropDownEmpType widget.
  String? dropDownEmpTypeValue;
  FormFieldController<String>? dropDownEmpTypeValueController;
  // State field(s) for DropDownEmpStatus widget.
  String? dropDownEmpStatusValue;
  FormFieldController<String>? dropDownEmpStatusValueController;
  // State field(s) for DropDownConfirmationStatus widget.
  String? dropDownConfirmationStatusValue;
  FormFieldController<String>? dropDownConfirmationStatusValueController;
  // State field(s) for TextFieldReportingManager widget.
  FocusNode? textFieldReportingManagerFocusNode;
  TextEditingController? textFieldReportingManagerTextController;
  String? Function(BuildContext, String?)?
      textFieldReportingManagerTextControllerValidator;
  // State field(s) for DropDownReportingManager widget.
  String? dropDownReportingManagerValue;
  FormFieldController<String>? dropDownReportingManagerValueController;
  // State field(s) for TextFieldFunctionalManager widget.
  FocusNode? textFieldFunctionalManagerFocusNode;
  TextEditingController? textFieldFunctionalManagerTextController;
  String? Function(BuildContext, String?)?
      textFieldFunctionalManagerTextControllerValidator;
  // State field(s) for DropDownFunctionalManager widget.
  String? dropDownFunctionalManagerValue;
  FormFieldController<String>? dropDownFunctionalManagerValueController;
  // State field(s) for TextFieldReportingManager3 widget.
  FocusNode? textFieldReportingManager3FocusNode;
  TextEditingController? textFieldReportingManager3TextController;
  String? Function(BuildContext, String?)?
      textFieldReportingManager3TextControllerValidator;
  // State field(s) for DropDownReportingManager3 widget.
  String? dropDownReportingManager3Value;
  FormFieldController<String>? dropDownReportingManager3ValueController;
  // State field(s) for TextFieldPFNumber widget.
  FocusNode? textFieldPFNumberFocusNode;
  TextEditingController? textFieldPFNumberTextController;
  String? Function(BuildContext, String?)?
      textFieldPFNumberTextControllerValidator;
  // State field(s) for TextFieldUANNumber widget.
  FocusNode? textFieldUANNumberFocusNode;
  TextEditingController? textFieldUANNumberTextController;
  String? Function(BuildContext, String?)?
      textFieldUANNumberTextControllerValidator;
  // State field(s) for TextFieldEmpContributionLimit widget.
  FocusNode? textFieldEmpContributionLimitFocusNode;
  TextEditingController? textFieldEmpContributionLimitTextController;
  String? Function(BuildContext, String?)?
      textFieldEmpContributionLimitTextControllerValidator;
  // State field(s) for TextFieldEmployerContributionLimit widget.
  FocusNode? textFieldEmployerContributionLimitFocusNode;
  TextEditingController? textFieldEmployerContributionLimitTextController;
  String? Function(BuildContext, String?)?
      textFieldEmployerContributionLimitTextControllerValidator;
  // State field(s) for TextFieldPensionNo widget.
  FocusNode? textFieldPensionNoFocusNode;
  TextEditingController? textFieldPensionNoTextController;
  String? Function(BuildContext, String?)?
      textFieldPensionNoTextControllerValidator;
  // State field(s) for CheckboxProfessionalTax widget.
  bool? checkboxProfessionalTaxValue;
  // State field(s) for CheckboxGratuity widget.
  bool? checkboxGratuityValue;
  // Stores action output result for [Validate Form] action in ButtonAdd widget.
  bool? formOutPut;
  // Stores action output result for [Backend Call - API (AddEmploymentDetails)] action in ButtonAdd widget.
  ApiCallResponse? apiResultxg3;
  // Stores action output result for [Validate Form] action in ButtonUpdate widget.
  bool? formOutPutUpdate;
  // Stores action output result for [Backend Call - API (UpdateEmploymentDetails)] action in ButtonUpdate widget.
  ApiCallResponse? apiResultxg3Update;

  /// Query cache managers for this widget.

  final _companyDropDownManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> companyDropDown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _companyDropDownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearCompanyDropDownCache() => _companyDropDownManager.clear();
  void clearCompanyDropDownCacheKey(String? uniqueKey) =>
      _companyDropDownManager.clearRequest(uniqueKey);

  final _businessUnitManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> businessUnit({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _businessUnitManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearBusinessUnitCache() => _businessUnitManager.clear();
  void clearBusinessUnitCacheKey(String? uniqueKey) =>
      _businessUnitManager.clearRequest(uniqueKey);

  final _departmentDropdownCacheManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> departmentDropdownCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _departmentDropdownCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDepartmentDropdownCacheCache() =>
      _departmentDropdownCacheManager.clear();
  void clearDepartmentDropdownCacheCacheKey(String? uniqueKey) =>
      _departmentDropdownCacheManager.clearRequest(uniqueKey);

  final _subDepartmentDropdownCacheManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> subDepartmentDropdownCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _subDepartmentDropdownCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearSubDepartmentDropdownCacheCache() =>
      _subDepartmentDropdownCacheManager.clear();
  void clearSubDepartmentDropdownCacheCacheKey(String? uniqueKey) =>
      _subDepartmentDropdownCacheManager.clearRequest(uniqueKey);

  final _designationDropDownCacheManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> designationDropDownCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _designationDropDownCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDesignationDropDownCacheCache() =>
      _designationDropDownCacheManager.clear();
  void clearDesignationDropDownCacheCacheKey(String? uniqueKey) =>
      _designationDropDownCacheManager.clearRequest(uniqueKey);

  final _regionDropDownCacheManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> regionDropDownCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _regionDropDownCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearRegionDropDownCacheCache() => _regionDropDownCacheManager.clear();
  void clearRegionDropDownCacheCacheKey(String? uniqueKey) =>
      _regionDropDownCacheManager.clearRequest(uniqueKey);

  final _branchDropDownCacheManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> branchDropDownCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _branchDropDownCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearBranchDropDownCacheCache() => _branchDropDownCacheManager.clear();
  void clearBranchDropDownCacheCacheKey(String? uniqueKey) =>
      _branchDropDownCacheManager.clearRequest(uniqueKey);

  final _subBranchDropDownCacheManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> subBranchDropDownCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _subBranchDropDownCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearSubBranchDropDownCacheCache() =>
      _subBranchDropDownCacheManager.clear();
  void clearSubBranchDropDownCacheCacheKey(String? uniqueKey) =>
      _subBranchDropDownCacheManager.clearRequest(uniqueKey);

  final _employmentTypeDropDownCacheManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> employmentTypeDropDownCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _employmentTypeDropDownCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearEmploymentTypeDropDownCacheCache() =>
      _employmentTypeDropDownCacheManager.clear();
  void clearEmploymentTypeDropDownCacheCacheKey(String? uniqueKey) =>
      _employmentTypeDropDownCacheManager.clearRequest(uniqueKey);

  final _employmentStatusDropDownCacheManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> employmentStatusDropDownCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _employmentStatusDropDownCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearEmploymentStatusDropDownCacheCache() =>
      _employmentStatusDropDownCacheManager.clear();
  void clearEmploymentStatusDropDownCacheCacheKey(String? uniqueKey) =>
      _employmentStatusDropDownCacheManager.clearRequest(uniqueKey);

  final _confirmationStatusDropDownCacheManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> confirmationStatusDropDownCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _confirmationStatusDropDownCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearConfirmationStatusDropDownCacheCache() =>
      _confirmationStatusDropDownCacheManager.clear();
  void clearConfirmationStatusDropDownCacheCacheKey(String? uniqueKey) =>
      _confirmationStatusDropDownCacheManager.clearRequest(uniqueKey);

  final _queryCacheFunctionalManagerManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheFunctionalManager({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheFunctionalManagerManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheFunctionalManagerCache() =>
      _queryCacheFunctionalManagerManager.clear();
  void clearQueryCacheFunctionalManagerCacheKey(String? uniqueKey) =>
      _queryCacheFunctionalManagerManager.clearRequest(uniqueKey);

  final _queryCacheReportingManagerManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheReportingManager({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheReportingManagerManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheReportingManagerCache() =>
      _queryCacheReportingManagerManager.clear();
  void clearQueryCacheReportingManagerCacheKey(String? uniqueKey) =>
      _queryCacheReportingManagerManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    textFieldDateOfJoiningTextControllerValidator =
        _textFieldDateOfJoiningTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldDateOfJoiningFocusNode?.dispose();
    textFieldDateOfJoiningTextController?.dispose();

    textFieldEmpCodeFocusNode?.dispose();
    textFieldEmpCodeTextController?.dispose();

    textFieldBiometricIdFocusNode?.dispose();
    textFieldBiometricIdTextController?.dispose();

    textFieldReportingManagerFocusNode?.dispose();
    textFieldReportingManagerTextController?.dispose();

    textFieldFunctionalManagerFocusNode?.dispose();
    textFieldFunctionalManagerTextController?.dispose();

    textFieldReportingManager3FocusNode?.dispose();
    textFieldReportingManager3TextController?.dispose();

    textFieldPFNumberFocusNode?.dispose();
    textFieldPFNumberTextController?.dispose();

    textFieldUANNumberFocusNode?.dispose();
    textFieldUANNumberTextController?.dispose();

    textFieldEmpContributionLimitFocusNode?.dispose();
    textFieldEmpContributionLimitTextController?.dispose();

    textFieldEmployerContributionLimitFocusNode?.dispose();
    textFieldEmployerContributionLimitTextController?.dispose();

    textFieldPensionNoFocusNode?.dispose();
    textFieldPensionNoTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearCompanyDropDownCache();

    clearBusinessUnitCache();

    clearDepartmentDropdownCacheCache();

    clearSubDepartmentDropdownCacheCache();

    clearDesignationDropDownCacheCache();

    clearRegionDropDownCacheCache();

    clearBranchDropDownCacheCache();

    clearSubBranchDropDownCacheCache();

    clearEmploymentTypeDropDownCacheCache();

    clearEmploymentStatusDropDownCacheCache();

    clearConfirmationStatusDropDownCacheCache();

    clearQueryCacheFunctionalManagerCache();

    clearQueryCacheReportingManagerCache();
  }
}
