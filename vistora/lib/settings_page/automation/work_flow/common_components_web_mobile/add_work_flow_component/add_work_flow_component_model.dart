import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/common_components/successful_update_component/successful_update_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import '/settings_page/automation/work_flow/common_components_web_mobile/component_add_request/component_add_request_widget.dart';
import '/settings_page/automation/work_flow/common_components_web_mobile/component_add_workflow_name/component_add_workflow_name_widget.dart';
import '/settings_page/automation/work_flow/common_components_web_mobile/component_approval/component_approval_widget.dart';
import '/settings_page/automation/work_flow/common_components_web_mobile/component_workflow_conditional/component_workflow_conditional_widget.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/request_manager.dart';

import 'add_work_flow_component_widget.dart' show AddWorkFlowComponentWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AddWorkFlowComponentModel
    extends FlutterFlowModel<AddWorkFlowComponentWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for DropDownRequestType widget.
  String? dropDownRequestTypeValue;
  FormFieldController<String>? dropDownRequestTypeValueController;
  // State field(s) for DropDownWorkFlowName widget.
  String? dropDownWorkFlowNameValue;
  FormFieldController<String>? dropDownWorkFlowNameValueController;
  // State field(s) for TextFieldDescription widget.
  FocusNode? textFieldDescriptionFocusNode;
  TextEditingController? textFieldDescriptionTextController;
  String? Function(BuildContext, String?)?
      textFieldDescriptionTextControllerValidator;
  // State field(s) for RadioButtonFlowType widget.
  FormFieldController<String>? radioButtonFlowTypeValueController;
  // State field(s) for TextFieldUpdateApplicability widget.
  FocusNode? textFieldUpdateApplicabilityFocusNode;
  TextEditingController? textFieldUpdateApplicabilityTextController;
  String? Function(BuildContext, String?)?
      textFieldUpdateApplicabilityTextControllerValidator;
  // State field(s) for DropDownApplicability widget.
  String? dropDownApplicabilityValue;
  FormFieldController<String>? dropDownApplicabilityValueController;
  // Stores action output result for [Backend Call - API (FetchBusinessUnit)] action in DropDownApplicability widget.
  ApiCallResponse? apiResultBusinessUnit;
  // Stores action output result for [Backend Call - API (FetchCompanyDetailsByCorpId)] action in DropDownApplicability widget.
  ApiCallResponse? apiResultCompanyName;
  // Stores action output result for [Backend Call - API (FetchGradeByCorpId)] action in DropDownApplicability widget.
  ApiCallResponse? apiResultGrade;
  // Stores action output result for [Backend Call - API (FetchAllLevelsByCorpId)] action in DropDownApplicability widget.
  ApiCallResponse? apiResultLevel;
  // Stores action output result for [Backend Call - API (FetchAllDesignationByCorpId)] action in DropDownApplicability widget.
  ApiCallResponse? apiResultDesignation;
  // Stores action output result for [Backend Call - API (FetchDepartmentByCoprId)] action in DropDownApplicability widget.
  ApiCallResponse? apiResultDepartment;
  // Stores action output result for [Backend Call - API (FetchSubDepartmentByCorpId)] action in DropDownApplicability widget.
  ApiCallResponse? apiResultSubDepartment;
  // Stores action output result for [Backend Call - API (FetchEmployeeDetailsWithEmpCodeByCorpId)] action in DropDownApplicability widget.
  ApiCallResponse? apiResultEmployee;
  // State field(s) for DropDownApplicabilityTypes widget.
  List<String>? dropDownApplicabilityTypesValue;
  FormFieldController<List<String>>? dropDownApplicabilityTypesValueController;
  // State field(s) for TextFieldUpdateAdvanceApplicability widget.
  FocusNode? textFieldUpdateAdvanceApplicabilityFocusNode;
  TextEditingController? textFieldUpdateAdvanceApplicabilityTextController;
  String? Function(BuildContext, String?)?
      textFieldUpdateAdvanceApplicabilityTextControllerValidator;
  // State field(s) for DropDownAdvanceApplicability widget.
  String? dropDownAdvanceApplicabilityValue;
  FormFieldController<String>? dropDownAdvanceApplicabilityValueController;
  // Stores action output result for [Backend Call - API (AllEmploymentType)] action in DropDownAdvanceApplicability widget.
  ApiCallResponse? apiResultEmploymentType;
  // Stores action output result for [Backend Call - API (AllEmploymentStatus)] action in DropDownAdvanceApplicability widget.
  ApiCallResponse? apiResultEmploymentStatus;
  // Stores action output result for [Backend Call - API (AllSubBranch)] action in DropDownAdvanceApplicability widget.
  ApiCallResponse? apiResultSubBranch;
  // Stores action output result for [Backend Call - API (AllBranch)] action in DropDownAdvanceApplicability widget.
  ApiCallResponse? apiResultBranch;
  // Stores action output result for [Backend Call - API (AllRegion)] action in DropDownAdvanceApplicability widget.
  ApiCallResponse? apiResultRegion;
  // State field(s) for DropDownAdvanceApplicabilityOption widget.
  List<String>? dropDownAdvanceApplicabilityOptionValue;
  FormFieldController<List<String>>?
      dropDownAdvanceApplicabilityOptionValueController;
  // State field(s) for TextFieldFromDays widget.
  FocusNode? textFieldFromDaysFocusNode;
  TextEditingController? textFieldFromDaysTextController;
  String? Function(BuildContext, String?)?
      textFieldFromDaysTextControllerValidator;
  // State field(s) for TextFieldToDays widget.
  FocusNode? textFieldToDaysFocusNode;
  TextEditingController? textFieldToDaysTextController;
  String? Function(BuildContext, String?)?
      textFieldToDaysTextControllerValidator;
  // State field(s) for RadioButtonConditionalWorkFlowYN widget.
  FormFieldController<String>? radioButtonConditionalWorkFlowYNValueController;
  // Stores action output result for [Backend Call - API (DeleteApprover)] action in ButtonCancel widget.
  ApiCallResponse? apiResultk1k;
  // Stores action output result for [Backend Call - API (DeleteConditionalWorkFlow)] action in ButtonCancel widget.
  ApiCallResponse? apiResultqm1;
  // Stores action output result for [Backend Call - API (AddWorkFlowAutomation)] action in ButtonAdd widget.
  ApiCallResponse? apiResultsw4;
  // Stores action output result for [Backend Call - API (UpdateWorkflowAutomation)] action in ButtonUpdate widget.
  ApiCallResponse? apiResulttgj;

  /// Query cache managers for this widget.

  final _queryCacheRequestTypeManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheRequestType({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheRequestTypeManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheRequestTypeCache() =>
      _queryCacheRequestTypeManager.clear();
  void clearQueryCacheRequestTypeCacheKey(String? uniqueKey) =>
      _queryCacheRequestTypeManager.clearRequest(uniqueKey);

  final _queryCacheWorkFlowNameDropdownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheWorkFlowNameDropdown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheWorkFlowNameDropdownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheWorkFlowNameDropdownCache() =>
      _queryCacheWorkFlowNameDropdownManager.clear();
  void clearQueryCacheWorkFlowNameDropdownCacheKey(String? uniqueKey) =>
      _queryCacheWorkFlowNameDropdownManager.clearRequest(uniqueKey);

  final _queryCacheConditionalWorkFlowListManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheConditionalWorkFlowList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheConditionalWorkFlowListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheConditionalWorkFlowListCache() =>
      _queryCacheConditionalWorkFlowListManager.clear();
  void clearQueryCacheConditionalWorkFlowListCacheKey(String? uniqueKey) =>
      _queryCacheConditionalWorkFlowListManager.clearRequest(uniqueKey);

  final _queryCacheApproverListManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheApproverList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheApproverListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheApproverListCache() =>
      _queryCacheApproverListManager.clear();
  void clearQueryCacheApproverListCacheKey(String? uniqueKey) =>
      _queryCacheApproverListManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldDescriptionFocusNode?.dispose();
    textFieldDescriptionTextController?.dispose();

    textFieldUpdateApplicabilityFocusNode?.dispose();
    textFieldUpdateApplicabilityTextController?.dispose();

    textFieldUpdateAdvanceApplicabilityFocusNode?.dispose();
    textFieldUpdateAdvanceApplicabilityTextController?.dispose();

    textFieldFromDaysFocusNode?.dispose();
    textFieldFromDaysTextController?.dispose();

    textFieldToDaysFocusNode?.dispose();
    textFieldToDaysTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCacheRequestTypeCache();

    clearQueryCacheWorkFlowNameDropdownCache();

    clearQueryCacheConditionalWorkFlowListCache();

    clearQueryCacheApproverListCache();
  }

  /// Additional helper methods.
  String? get radioButtonFlowTypeValue =>
      radioButtonFlowTypeValueController?.value;
  String? get radioButtonConditionalWorkFlowYNValue =>
      radioButtonConditionalWorkFlowYNValueController?.value;
}
