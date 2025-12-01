import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/common_components/successful_update_component/successful_update_component_widget.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/request_manager.dart';

import 'component_pay_group_configuration_widget.dart'
    show ComponentPayGroupConfigurationWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentPayGroupConfigurationModel
    extends FlutterFlowModel<ComponentPayGroupConfigurationWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextFieldGroupName widget.
  FocusNode? textFieldGroupNameFocusNode;
  TextEditingController? textFieldGroupNameTextController;
  String? Function(BuildContext, String?)?
      textFieldGroupNameTextControllerValidator;
  // State field(s) for TextFieldDescription widget.
  FocusNode? textFieldDescriptionFocusNode;
  TextEditingController? textFieldDescriptionTextController;
  String? Function(BuildContext, String?)?
      textFieldDescriptionTextControllerValidator;
  // State field(s) for DropDownPayslip widget.
  String? dropDownPayslipValue;
  FormFieldController<String>? dropDownPayslipValueController;
  // State field(s) for DropDownReimbursement widget.
  String? dropDownReimbursementValue;
  FormFieldController<String>? dropDownReimbursementValueController;
  // State field(s) for DropDownTaxSlip widget.
  String? dropDownTaxSlipValue;
  FormFieldController<String>? dropDownTaxSlipValueController;
  // State field(s) for DropDownAppointmentLetter widget.
  String? dropDownAppointmentLetterValue;
  FormFieldController<String>? dropDownAppointmentLetterValueController;
  // State field(s) for DropDownSalaryRevisionLetter widget.
  String? dropDownSalaryRevisionLetterValue;
  FormFieldController<String>? dropDownSalaryRevisionLetterValueController;
  // State field(s) for DropDownContractLetter widget.
  String? dropDownContractLetterValue;
  FormFieldController<String>? dropDownContractLetterValueController;
  // State field(s) for TextFieldPayGroupComponent widget.
  FocusNode? textFieldPayGroupComponentFocusNode;
  TextEditingController? textFieldPayGroupComponentTextController;
  String? Function(BuildContext, String?)?
      textFieldPayGroupComponentTextControllerValidator;
  // State field(s) for DropDownIncludedComponents widget.
  List<String>? dropDownIncludedComponentsValue;
  FormFieldController<List<String>>? dropDownIncludedComponentsValueController;
  // State field(s) for ChoiceChipsIsFBPEnabled widget.
  FormFieldController<List<String>>? choiceChipsIsFBPEnabledValueController;
  String? get choiceChipsIsFBPEnabledValue =>
      choiceChipsIsFBPEnabledValueController?.value?.firstOrNull;
  set choiceChipsIsFBPEnabledValue(String? val) =>
      choiceChipsIsFBPEnabledValueController?.value = val != null ? [val] : [];
  // State field(s) for ChoiceChipsPfWageComponentsUnderThreshold widget.
  FormFieldController<List<String>>?
      choiceChipsPfWageComponentsUnderThresholdValueController;
  String? get choiceChipsPfWageComponentsUnderThresholdValue =>
      choiceChipsPfWageComponentsUnderThresholdValueController
          ?.value?.firstOrNull;
  set choiceChipsPfWageComponentsUnderThresholdValue(String? val) =>
      choiceChipsPfWageComponentsUnderThresholdValueController?.value =
          val != null ? [val] : [];
  // State field(s) for CheckboxCtcYearlyYn widget.
  bool? checkboxCtcYearlyYnValue;
  // State field(s) for CheckboxMonthlyBasicYn widget.
  bool? checkboxMonthlyBasicYnValue;
  // State field(s) for CheckboxLeaveEncashedOnGrosYn widget.
  bool? checkboxLeaveEncashedOnGrosYnValue;
  // State field(s) for CheckboxCostToCompanyYn widget.
  bool? checkboxCostToCompanyYnValue;
  // State field(s) for CheckboxPBYn widget.
  bool? checkboxPBYnValue;
  // State field(s) for TextFieldPayGroupCTCAllowances widget.
  FocusNode? textFieldPayGroupCTCAllowancesFocusNode;
  TextEditingController? textFieldPayGroupCTCAllowancesTextController;
  String? Function(BuildContext, String?)?
      textFieldPayGroupCTCAllowancesTextControllerValidator;
  // State field(s) for DropDownCTCAllowances widget.
  List<String>? dropDownCTCAllowancesValue;
  FormFieldController<List<String>>? dropDownCTCAllowancesValueController;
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
  // Stores action output result for [Backend Call - API (GeneratePublicUid)] action in ButtonSave widget.
  ApiCallResponse? apiPuidResult;
  // Stores action output result for [Backend Call - API (AddUpdatePayGroupConfiguration)] action in ButtonSave widget.
  ApiCallResponse? apiResultPayGroupConfig;
  // Stores action output result for [Backend Call - API (AddUpdatePayGroupConfiguration)] action in ButtonUpdate widget.
  ApiCallResponse? apiResult0bq;

  /// Query cache managers for this widget.

  final _queryCachePayComponentNameManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCachePayComponentName({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCachePayComponentNameManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCachePayComponentNameCache() =>
      _queryCachePayComponentNameManager.clear();
  void clearQueryCachePayComponentNameCacheKey(String? uniqueKey) =>
      _queryCachePayComponentNameManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldGroupNameFocusNode?.dispose();
    textFieldGroupNameTextController?.dispose();

    textFieldDescriptionFocusNode?.dispose();
    textFieldDescriptionTextController?.dispose();

    textFieldPayGroupComponentFocusNode?.dispose();
    textFieldPayGroupComponentTextController?.dispose();

    textFieldPayGroupCTCAllowancesFocusNode?.dispose();
    textFieldPayGroupCTCAllowancesTextController?.dispose();

    textFieldUpdateApplicabilityFocusNode?.dispose();
    textFieldUpdateApplicabilityTextController?.dispose();

    textFieldUpdateAdvanceApplicabilityFocusNode?.dispose();
    textFieldUpdateAdvanceApplicabilityTextController?.dispose();

    textFieldFromDaysFocusNode?.dispose();
    textFieldFromDaysTextController?.dispose();

    textFieldToDaysFocusNode?.dispose();
    textFieldToDaysTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCachePayComponentNameCache();
  }
}
