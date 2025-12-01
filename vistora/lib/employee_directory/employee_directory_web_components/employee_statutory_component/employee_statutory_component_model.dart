import '/backend/api_requests/api_calls.dart';
import '/common_components/component_update_alert/component_update_alert_widget.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/common_components/successful_update_component/successful_update_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import 'employee_statutory_component_widget.dart'
    show EmployeeStatutoryComponentWidget;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EmployeeStatutoryComponentModel
    extends FlutterFlowModel<EmployeeStatutoryComponentWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for RadioButtonTaxRegime widget.
  FormFieldController<String>? radioButtonTaxRegimeValueController;
  // State field(s) for RadioButtonAdhaarPanLinkedYN widget.
  FormFieldController<String>? radioButtonAdhaarPanLinkedYNValueController;
  // State field(s) for CheckboxProvidentFund widget.
  bool? checkboxProvidentFundValue;
  // State field(s) for TextFieldPFNumber widget.
  FocusNode? textFieldPFNumberFocusNode;
  TextEditingController? textFieldPFNumberTextController;
  String? Function(BuildContext, String?)?
      textFieldPFNumberTextControllerValidator;
  // State field(s) for TextFieldUAN widget.
  FocusNode? textFieldUANFocusNode;
  TextEditingController? textFieldUANTextController;
  String? Function(BuildContext, String?)? textFieldUANTextControllerValidator;
  // State field(s) for CheckboxPensionNumber widget.
  bool? checkboxPensionNumberValue;
  // State field(s) for TextFieldPensionNumber widget.
  FocusNode? textFieldPensionNumberFocusNode;
  TextEditingController? textFieldPensionNumberTextController;
  String? Function(BuildContext, String?)?
      textFieldPensionNumberTextControllerValidator;
  // State field(s) for CheckboxEmpStateInsurance widget.
  bool? checkboxEmpStateInsuranceValue;
  // State field(s) for TextFieldEmployeeStateInsuranceNo widget.
  FocusNode? textFieldEmployeeStateInsuranceNoFocusNode;
  TextEditingController? textFieldEmployeeStateInsuranceNoTextController;
  String? Function(BuildContext, String?)?
      textFieldEmployeeStateInsuranceNoTextControllerValidator;
  // State field(s) for TextFieldDispensaryName widget.
  FocusNode? textFieldDispensaryNameFocusNode;
  TextEditingController? textFieldDispensaryNameTextController;
  String? Function(BuildContext, String?)?
      textFieldDispensaryNameTextControllerValidator;
  // State field(s) for TextFieldESISubUnitCode widget.
  FocusNode? textFieldESISubUnitCodeFocusNode;
  TextEditingController? textFieldESISubUnitCodeTextController;
  String? Function(BuildContext, String?)?
      textFieldESISubUnitCodeTextControllerValidator;
  // State field(s) for CheckboxLabourWelfareFund widget.
  bool? checkboxLabourWelfareFundValue;
  // State field(s) for CheckboxProfessionalTax widget.
  bool? checkboxProfessionalTaxValue;
  // State field(s) for CheckboxBonus widget.
  bool? checkboxBonusValue;
  // State field(s) for CheckboxGratuity widget.
  bool? checkboxGratuityValue;
  // State field(s) for RadioButtonProvisionOfGratuityInCTC widget.
  FormFieldController<String>?
      radioButtonProvisionOfGratuityInCTCValueController;
  // State field(s) for TextFieldDateOfJoining widget.
  FocusNode? textFieldDateOfJoiningFocusNode;
  TextEditingController? textFieldDateOfJoiningTextController;
  String? Function(BuildContext, String?)?
      textFieldDateOfJoiningTextControllerValidator;
  // State field(s) for CheckboxVPF widget.
  bool? checkboxVPFValue;
  // State field(s) for RadioButtonVFP widget.
  FormFieldController<String>? radioButtonVFPValueController;
  // State field(s) for TextFieldVPFPercentage widget.
  FocusNode? textFieldVPFPercentageFocusNode;
  TextEditingController? textFieldVPFPercentageTextController;
  String? Function(BuildContext, String?)?
      textFieldVPFPercentageTextControllerValidator;
  // State field(s) for TextFieldVoluntaryProvidentFundDatePicker widget.
  FocusNode? textFieldVoluntaryProvidentFundDatePickerFocusNode;
  TextEditingController?
      textFieldVoluntaryProvidentFundDatePickerTextController;
  String? Function(BuildContext, String?)?
      textFieldVoluntaryProvidentFundDatePickerTextControllerValidator;
  DateTime? datePicked;
  // State field(s) for TextFieldVFPAmount widget.
  FocusNode? textFieldVFPAmountFocusNode;
  TextEditingController? textFieldVFPAmountTextController;
  String? Function(BuildContext, String?)?
      textFieldVFPAmountTextControllerValidator;
  // State field(s) for CheckboxEmployerContribution widget.
  bool? checkboxEmployerContributionValue;
  // State field(s) for RadioButtonEmployerContributionAmountOrPercent widget.
  FormFieldController<String>?
      radioButtonEmployerContributionAmountOrPercentValueController;
  // State field(s) for TextFieldPanNo widget.
  FocusNode? textFieldPanNoFocusNode;
  TextEditingController? textFieldPanNoTextController;
  String? Function(BuildContext, String?)?
      textFieldPanNoTextControllerValidator;
  // State field(s) for TextFieldEmployerContributionAmount widget.
  FocusNode? textFieldEmployerContributionAmountFocusNode;
  TextEditingController? textFieldEmployerContributionAmountTextController;
  String? Function(BuildContext, String?)?
      textFieldEmployerContributionAmountTextControllerValidator;
  // State field(s) for TextFieldEmployerContributionPercent widget.
  FocusNode? textFieldEmployerContributionPercentFocusNode;
  TextEditingController? textFieldEmployerContributionPercentTextController;
  String? Function(BuildContext, String?)?
      textFieldEmployerContributionPercentTextControllerValidator;
  // State field(s) for CheckboxBankPayment widget.
  bool? checkboxBankPaymentValue;
  // State field(s) for RadioButtonSalaryPaymentMode widget.
  FormFieldController<String>? radioButtonSalaryPaymentModeValueController;
  // State field(s) for DropDownSalaryBank widget.
  String? dropDownSalaryBankValue;
  FormFieldController<String>? dropDownSalaryBankValueController;
  // State field(s) for RadioButtonReimbursePaymentMode widget.
  FormFieldController<String>? radioButtonReimbursePaymentModeValueController;
  // State field(s) for DropDownReimburseBank widget.
  String? dropDownReimburseBankValue;
  FormFieldController<String>? dropDownReimburseBankValueController;
  // Stores action output result for [Backend Call - API (AddEmployeeStatutory)] action in Button widget.
  ApiCallResponse? apiResultsvp;
  // Stores action output result for [Backend Call - API (UpdateEmployeeStatutory)] action in ButtonUpdate widget.
  ApiCallResponse? apiResultr21;

  /// Query cache managers for this widget.

  final _queryCacheCheckStatutoryExistOrNotManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheCheckStatutoryExistOrNot({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheCheckStatutoryExistOrNotManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheCheckStatutoryExistOrNotCache() =>
      _queryCacheCheckStatutoryExistOrNotManager.clear();
  void clearQueryCacheCheckStatutoryExistOrNotCacheKey(String? uniqueKey) =>
      _queryCacheCheckStatutoryExistOrNotManager.clearRequest(uniqueKey);

  final _queryCacheFetchEmployeeStatutoryDetailsManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheFetchEmployeeStatutoryDetails({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheFetchEmployeeStatutoryDetailsManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheFetchEmployeeStatutoryDetailsCache() =>
      _queryCacheFetchEmployeeStatutoryDetailsManager.clear();
  void clearQueryCacheFetchEmployeeStatutoryDetailsCacheKey(
          String? uniqueKey) =>
      _queryCacheFetchEmployeeStatutoryDetailsManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldPFNumberFocusNode?.dispose();
    textFieldPFNumberTextController?.dispose();

    textFieldUANFocusNode?.dispose();
    textFieldUANTextController?.dispose();

    textFieldPensionNumberFocusNode?.dispose();
    textFieldPensionNumberTextController?.dispose();

    textFieldEmployeeStateInsuranceNoFocusNode?.dispose();
    textFieldEmployeeStateInsuranceNoTextController?.dispose();

    textFieldDispensaryNameFocusNode?.dispose();
    textFieldDispensaryNameTextController?.dispose();

    textFieldESISubUnitCodeFocusNode?.dispose();
    textFieldESISubUnitCodeTextController?.dispose();

    textFieldDateOfJoiningFocusNode?.dispose();
    textFieldDateOfJoiningTextController?.dispose();

    textFieldVPFPercentageFocusNode?.dispose();
    textFieldVPFPercentageTextController?.dispose();

    textFieldVoluntaryProvidentFundDatePickerFocusNode?.dispose();
    textFieldVoluntaryProvidentFundDatePickerTextController?.dispose();

    textFieldVFPAmountFocusNode?.dispose();
    textFieldVFPAmountTextController?.dispose();

    textFieldPanNoFocusNode?.dispose();
    textFieldPanNoTextController?.dispose();

    textFieldEmployerContributionAmountFocusNode?.dispose();
    textFieldEmployerContributionAmountTextController?.dispose();

    textFieldEmployerContributionPercentFocusNode?.dispose();
    textFieldEmployerContributionPercentTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCacheCheckStatutoryExistOrNotCache();

    clearQueryCacheFetchEmployeeStatutoryDetailsCache();
  }

  /// Additional helper methods.
  String? get radioButtonTaxRegimeValue =>
      radioButtonTaxRegimeValueController?.value;
  String? get radioButtonAdhaarPanLinkedYNValue =>
      radioButtonAdhaarPanLinkedYNValueController?.value;
  String? get radioButtonProvisionOfGratuityInCTCValue =>
      radioButtonProvisionOfGratuityInCTCValueController?.value;
  String? get radioButtonVFPValue => radioButtonVFPValueController?.value;
  String? get radioButtonEmployerContributionAmountOrPercentValue =>
      radioButtonEmployerContributionAmountOrPercentValueController?.value;
  String? get radioButtonSalaryPaymentModeValue =>
      radioButtonSalaryPaymentModeValueController?.value;
  String? get radioButtonReimbursePaymentModeValue =>
      radioButtonReimbursePaymentModeValueController?.value;
}
