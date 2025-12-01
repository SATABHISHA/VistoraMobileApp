import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/common_components/successful_update_component/successful_update_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/request_manager.dart';

import 'component_leave_policy_widget.dart' show ComponentLeavePolicyWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentLeavePolicyModel
    extends FlutterFlowModel<ComponentLeavePolicyWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextFieldLeavePolicyName widget.
  FocusNode? textFieldLeavePolicyNameFocusNode;
  TextEditingController? textFieldLeavePolicyNameTextController;
  String? Function(BuildContext, String?)?
      textFieldLeavePolicyNameTextControllerValidator;
  String? _textFieldLeavePolicyNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter policy name is required';
    }

    return null;
  }

  // State field(s) for TextFieldPolicyDescription widget.
  FocusNode? textFieldPolicyDescriptionFocusNode;
  TextEditingController? textFieldPolicyDescriptionTextController;
  String? Function(BuildContext, String?)?
      textFieldPolicyDescriptionTextControllerValidator;
  String? _textFieldPolicyDescriptionTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter policy description is required';
    }

    return null;
  }

  // State field(s) for DropDownLeaveType widget.
  List<String>? dropDownLeaveTypeValue;
  FormFieldController<List<String>>? dropDownLeaveTypeValueController;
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
  // Stores action output result for [Backend Call - API (GeneratePublicUid)] action in Button widget.
  ApiCallResponse? apiResultasPuid;
  // Stores action output result for [Backend Call - API (AddLeavePolicy)] action in Button widget.
  ApiCallResponse? apiResultkg7;
  // Stores action output result for [Backend Call - API (UpdateLeavePolicy)] action in ButtonUpdate widget.
  ApiCallResponse? apiResults2v;

  /// Query cache managers for this widget.

  final _queryCacheLeaveTypeBasicConfigDropdownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheLeaveTypeBasicConfigDropdown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheLeaveTypeBasicConfigDropdownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheLeaveTypeBasicConfigDropdownCache() =>
      _queryCacheLeaveTypeBasicConfigDropdownManager.clear();
  void clearQueryCacheLeaveTypeBasicConfigDropdownCacheKey(String? uniqueKey) =>
      _queryCacheLeaveTypeBasicConfigDropdownManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    textFieldLeavePolicyNameTextControllerValidator =
        _textFieldLeavePolicyNameTextControllerValidator;
    textFieldPolicyDescriptionTextControllerValidator =
        _textFieldPolicyDescriptionTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldLeavePolicyNameFocusNode?.dispose();
    textFieldLeavePolicyNameTextController?.dispose();

    textFieldPolicyDescriptionFocusNode?.dispose();
    textFieldPolicyDescriptionTextController?.dispose();

    textFieldUpdateApplicabilityFocusNode?.dispose();
    textFieldUpdateApplicabilityTextController?.dispose();

    textFieldUpdateAdvanceApplicabilityFocusNode?.dispose();
    textFieldUpdateAdvanceApplicabilityTextController?.dispose();

    textFieldFromDaysFocusNode?.dispose();
    textFieldFromDaysTextController?.dispose();

    textFieldToDaysFocusNode?.dispose();
    textFieldToDaysTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCacheLeaveTypeBasicConfigDropdownCache();
  }
}
