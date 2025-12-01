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
import '/flutter_flow/request_manager.dart';

import 'pay_component_widget.dart' show PayComponentWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PayComponentModel extends FlutterFlowModel<PayComponentWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextFieldcomponentName widget.
  FocusNode? textFieldcomponentNameFocusNode;
  TextEditingController? textFieldcomponentNameTextController;
  String? Function(BuildContext, String?)?
      textFieldcomponentNameTextControllerValidator;
  String? _textFieldcomponentNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter component name is required';
    }

    return null;
  }

  // State field(s) for DropDowncomponentType widget.
  String? dropDowncomponentTypeValue;
  FormFieldController<String>? dropDowncomponentTypeValueController;
  // State field(s) for ChoiceChipspayType widget.
  FormFieldController<List<String>>? choiceChipspayTypeValueController;
  String? get choiceChipspayTypeValue =>
      choiceChipspayTypeValueController?.value?.firstOrNull;
  set choiceChipspayTypeValue(String? val) =>
      choiceChipspayTypeValueController?.value = val != null ? [val] : [];
  // State field(s) for ChoiceChipspaymentInterval widget.
  FormFieldController<List<String>>? choiceChipspaymentIntervalValueController;
  String? get choiceChipspaymentIntervalValue =>
      choiceChipspaymentIntervalValueController?.value?.firstOrNull;
  set choiceChipspaymentIntervalValue(String? val) =>
      choiceChipspaymentIntervalValueController?.value =
          val != null ? [val] : [];
  // State field(s) for CheckboxisPartOfCtcYn widget.
  bool? checkboxisPartOfCtcYnValue;
  // State field(s) for CheckboxisPartOfGrossYn widget.
  bool? checkboxisPartOfGrossYnValue;
  // State field(s) for CheckboxisIncludedInSalaryYn widget.
  bool? checkboxisIncludedInSalaryYnValue;
  // State field(s) for ChoiceChipspaymentNature widget.
  FormFieldController<List<String>>? choiceChipspaymentNatureValueController;
  String? get choiceChipspaymentNatureValue =>
      choiceChipspaymentNatureValueController?.value?.firstOrNull;
  set choiceChipspaymentNatureValue(String? val) =>
      choiceChipspaymentNatureValueController?.value = val != null ? [val] : [];
  // State field(s) for CheckboxrqstVariableTypeEmpYn widget.
  bool? checkboxrqstVariableTypeEmpYnValue;
  // State field(s) for CheckboxrqstVariableTypeManagerYn widget.
  bool? checkboxrqstVariableTypeManagerYnValue;
  // State field(s) for CheckboxrqstVariableTypeHrYn widget.
  bool? checkboxrqstVariableTypeHrYnValue;
  // State field(s) for ChoiceChipsisVariableAttachmentRequiredYn widget.
  FormFieldController<List<String>>?
      choiceChipsisVariableAttachmentRequiredYnValueController;
  String? get choiceChipsisVariableAttachmentRequiredYnValue =>
      choiceChipsisVariableAttachmentRequiredYnValueController
          ?.value?.firstOrNull;
  set choiceChipsisVariableAttachmentRequiredYnValue(String? val) =>
      choiceChipsisVariableAttachmentRequiredYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsisProratedByPaidDaysYn widget.
  FormFieldController<List<String>>?
      choiceChipsisProratedByPaidDaysYnValueController;
  String? get choiceChipsisProratedByPaidDaysYnValue =>
      choiceChipsisProratedByPaidDaysYnValueController?.value?.firstOrNull;
  set choiceChipsisProratedByPaidDaysYnValue(String? val) =>
      choiceChipsisProratedByPaidDaysYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsarrearApplicableYn widget.
  FormFieldController<List<String>>?
      choiceChipsarrearApplicableYnValueController;
  String? get choiceChipsarrearApplicableYnValue =>
      choiceChipsarrearApplicableYnValueController?.value?.firstOrNull;
  set choiceChipsarrearApplicableYnValue(String? val) =>
      choiceChipsarrearApplicableYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsprocessInJoiningMonthYn widget.
  FormFieldController<List<String>>?
      choiceChipsprocessInJoiningMonthYnValueController;
  String? get choiceChipsprocessInJoiningMonthYnValue =>
      choiceChipsprocessInJoiningMonthYnValueController?.value?.firstOrNull;
  set choiceChipsprocessInJoiningMonthYnValue(String? val) =>
      choiceChipsprocessInJoiningMonthYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsprocessInSettlementMonthYn widget.
  FormFieldController<List<String>>?
      choiceChipsprocessInSettlementMonthYnValueController;
  String? get choiceChipsprocessInSettlementMonthYnValue =>
      choiceChipsprocessInSettlementMonthYnValueController?.value?.firstOrNull;
  set choiceChipsprocessInSettlementMonthYnValue(String? val) =>
      choiceChipsprocessInSettlementMonthYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for CheckboxpfYn widget.
  bool? checkboxpfYnValue;
  // State field(s) for CheckboxptYn widget.
  bool? checkboxptYnValue;
  // State field(s) for CheckboxemployeeStateInsuranceYn widget.
  bool? checkboxemployeeStateInsuranceYnValue;
  // State field(s) for CheckboxisIncludedForEsiCheck widget.
  bool? checkboxisIncludedForEsiCheckValue;
  // State field(s) for CheckboxbonusYn widget.
  bool? checkboxbonusYnValue;
  // State field(s) for CheckboxisIncludedForBonusCheck widget.
  bool? checkboxisIncludedForBonusCheckValue;
  // State field(s) for CheckboxlabourWelfareFundYn widget.
  bool? checkboxlabourWelfareFundYnValue;
  // State field(s) for CheckboxgratuityYn widget.
  bool? checkboxgratuityYnValue;
  // State field(s) for CheckboxleaveEncashmentYn widget.
  bool? checkboxleaveEncashmentYnValue;
  // State field(s) for DropDownroundOffConfiguration widget.
  String? dropDownroundOffConfigurationValue;
  FormFieldController<String>? dropDownroundOffConfigurationValueController;
  // State field(s) for ChoiceChipsisShownOnSalarySlip widget.
  FormFieldController<List<String>>?
      choiceChipsisShownOnSalarySlipValueController;
  String? get choiceChipsisShownOnSalarySlipValue =>
      choiceChipsisShownOnSalarySlipValueController?.value?.firstOrNull;
  set choiceChipsisShownOnSalarySlipValue(String? val) =>
      choiceChipsisShownOnSalarySlipValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsisShownOnSalaryRegister widget.
  FormFieldController<List<String>>?
      choiceChipsisShownOnSalaryRegisterValueController;
  String? get choiceChipsisShownOnSalaryRegisterValue =>
      choiceChipsisShownOnSalaryRegisterValueController?.value?.firstOrNull;
  set choiceChipsisShownOnSalaryRegisterValue(String? val) =>
      choiceChipsisShownOnSalaryRegisterValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsisShownRateOnSalarySlip widget.
  FormFieldController<List<String>>?
      choiceChipsisShownRateOnSalarySlipValueController;
  String? get choiceChipsisShownRateOnSalarySlipValue =>
      choiceChipsisShownRateOnSalarySlipValueController?.value?.firstOrNull;
  set choiceChipsisShownRateOnSalarySlipValue(String? val) =>
      choiceChipsisShownRateOnSalarySlipValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextFieldsalaryRegisterSortOrder widget.
  FocusNode? textFieldsalaryRegisterSortOrderFocusNode;
  TextEditingController? textFieldsalaryRegisterSortOrderTextController;
  String? Function(BuildContext, String?)?
      textFieldsalaryRegisterSortOrderTextControllerValidator;
  String? _textFieldsalaryRegisterSortOrderTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter sort order is required';
    }

    return null;
  }

  // State field(s) for DropDowntaxConfigurationType widget.
  String? dropDowntaxConfigurationTypeValue;
  FormFieldController<String>? dropDowntaxConfigurationTypeValueController;
  // State field(s) for TextFieldnonTaxableLimit widget.
  FocusNode? textFieldnonTaxableLimitFocusNode;
  TextEditingController? textFieldnonTaxableLimitTextController;
  String? Function(BuildContext, String?)?
      textFieldnonTaxableLimitTextControllerValidator;
  // State field(s) for ChoiceChipstaxComputationMethodType widget.
  FormFieldController<List<String>>?
      choiceChipstaxComputationMethodTypeValueController;
  String? get choiceChipstaxComputationMethodTypeValue =>
      choiceChipstaxComputationMethodTypeValueController?.value?.firstOrNull;
  set choiceChipstaxComputationMethodTypeValue(String? val) =>
      choiceChipstaxComputationMethodTypeValueController?.value =
          val != null ? [val] : [];
  // State field(s) for DropDownmapIncomeToSectionType widget.
  String? dropDownmapIncomeToSectionTypeValue;
  FormFieldController<String>? dropDownmapIncomeToSectionTypeValueController;
  // State field(s) for ChoiceChipsisIncludeInFBPBasket widget.
  FormFieldController<List<String>>?
      choiceChipsisIncludeInFBPBasketValueController;
  String? get choiceChipsisIncludeInFBPBasketValue =>
      choiceChipsisIncludeInFBPBasketValueController?.value?.firstOrNull;
  set choiceChipsisIncludeInFBPBasketValue(String? val) =>
      choiceChipsisIncludeInFBPBasketValueController?.value =
          val != null ? [val] : [];
  // Stores action output result for [Backend Call - API (AddUpdatePayComponent)] action in ButtonAdd widget.
  ApiCallResponse? apiResultPayComponent;
  // Stores action output result for [Backend Call - API (AddUpdatePayComponent)] action in ButtonUpdate widget.
  ApiCallResponse? apiResultPayComponenUpdate;

  /// Query cache managers for this widget.

  final _queryCacheComponentTypeManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheComponentType({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheComponentTypeManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheComponentTypeCache() =>
      _queryCacheComponentTypeManager.clear();
  void clearQueryCacheComponentTypeCacheKey(String? uniqueKey) =>
      _queryCacheComponentTypeManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    textFieldcomponentNameTextControllerValidator =
        _textFieldcomponentNameTextControllerValidator;
    textFieldsalaryRegisterSortOrderTextControllerValidator =
        _textFieldsalaryRegisterSortOrderTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldcomponentNameFocusNode?.dispose();
    textFieldcomponentNameTextController?.dispose();

    textFieldsalaryRegisterSortOrderFocusNode?.dispose();
    textFieldsalaryRegisterSortOrderTextController?.dispose();

    textFieldnonTaxableLimitFocusNode?.dispose();
    textFieldnonTaxableLimitTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCacheComponentTypeCache();
  }
}
