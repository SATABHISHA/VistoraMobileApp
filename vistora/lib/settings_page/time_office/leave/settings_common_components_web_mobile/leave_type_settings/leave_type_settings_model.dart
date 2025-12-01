import '/backend/api_requests/api_calls.dart';
import '/common_components/successful_update_component/successful_update_component_widget.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import 'dart:ui';
import 'leave_type_settings_widget.dart' show LeaveTypeSettingsWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class LeaveTypeSettingsModel extends FlutterFlowModel<LeaveTypeSettingsWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for ChoiceChipsapplicabilityType widget.
  FormFieldController<List<String>>?
      choiceChipsapplicabilityTypeValueController;
  String? get choiceChipsapplicabilityTypeValue =>
      choiceChipsapplicabilityTypeValueController?.value?.firstOrNull;
  set choiceChipsapplicabilityTypeValue(String? val) =>
      choiceChipsapplicabilityTypeValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsapplicabledEmployeeStatus widget.
  FormFieldController<List<String>>?
      choiceChipsapplicabledEmployeeStatusValueController;
  String? get choiceChipsapplicabledEmployeeStatusValue =>
      choiceChipsapplicabledEmployeeStatusValueController?.value?.firstOrNull;
  set choiceChipsapplicabledEmployeeStatusValue(String? val) =>
      choiceChipsapplicabledEmployeeStatusValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsapplicabledGender widget.
  FormFieldController<List<String>>?
      choiceChipsapplicabledGenderValueController;
  String? get choiceChipsapplicabledGenderValue =>
      choiceChipsapplicabledGenderValueController?.value?.firstOrNull;
  set choiceChipsapplicabledGenderValue(String? val) =>
      choiceChipsapplicabledGenderValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsleaveCreditedType widget.
  FormFieldController<List<String>>?
      choiceChipsleaveCreditedTypeValueController;
  String? get choiceChipsleaveCreditedTypeValue =>
      choiceChipsleaveCreditedTypeValueController?.value?.firstOrNull;
  set choiceChipsleaveCreditedTypeValue(String? val) =>
      choiceChipsleaveCreditedTypeValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsallowAdditionalLeaveOnJoin widget.
  FormFieldController<List<String>>?
      choiceChipsallowAdditionalLeaveOnJoinValueController;
  String? get choiceChipsallowAdditionalLeaveOnJoinValue =>
      choiceChipsallowAdditionalLeaveOnJoinValueController?.value?.firstOrNull;
  set choiceChipsallowAdditionalLeaveOnJoinValue(String? val) =>
      choiceChipsallowAdditionalLeaveOnJoinValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsroundOffCreditedLeaves widget.
  FormFieldController<List<String>>?
      choiceChipsroundOffCreditedLeavesValueController;
  String? get choiceChipsroundOffCreditedLeavesValue =>
      choiceChipsroundOffCreditedLeavesValueController?.value?.firstOrNull;
  set choiceChipsroundOffCreditedLeavesValue(String? val) =>
      choiceChipsroundOffCreditedLeavesValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipslapseLeaveYn widget.
  FormFieldController<List<String>>? choiceChipslapseLeaveYnValueController;
  String? get choiceChipslapseLeaveYnValue =>
      choiceChipslapseLeaveYnValueController?.value?.firstOrNull;
  set choiceChipslapseLeaveYnValue(String? val) =>
      choiceChipslapseLeaveYnValueController?.value = val != null ? [val] : [];
  // State field(s) for ChoiceChipscreditLeaveIfResignationPendingYn widget.
  FormFieldController<List<String>>?
      choiceChipscreditLeaveIfResignationPendingYnValueController;
  String? get choiceChipscreditLeaveIfResignationPendingYnValue =>
      choiceChipscreditLeaveIfResignationPendingYnValueController
          ?.value?.firstOrNull;
  set choiceChipscreditLeaveIfResignationPendingYnValue(String? val) =>
      choiceChipscreditLeaveIfResignationPendingYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsempHalfDayLeaveRqstYN widget.
  FormFieldController<List<String>>?
      choiceChipsempHalfDayLeaveRqstYNValueController;
  String? get choiceChipsempHalfDayLeaveRqstYNValue =>
      choiceChipsempHalfDayLeaveRqstYNValueController?.value?.firstOrNull;
  set choiceChipsempHalfDayLeaveRqstYNValue(String? val) =>
      choiceChipsempHalfDayLeaveRqstYNValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsempLeaveRqstYN widget.
  FormFieldController<List<String>>? choiceChipsempLeaveRqstYNValueController;
  String? get choiceChipsempLeaveRqstYNValue =>
      choiceChipsempLeaveRqstYNValueController?.value?.firstOrNull;
  set choiceChipsempLeaveRqstYNValue(String? val) =>
      choiceChipsempLeaveRqstYNValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsempMaxRqstTenureType widget.
  FormFieldController<List<String>>?
      choiceChipsempMaxRqstTenureTypeValueController;
  String? get choiceChipsempMaxRqstTenureTypeValue =>
      choiceChipsempMaxRqstTenureTypeValueController?.value?.firstOrNull;
  set choiceChipsempMaxRqstTenureTypeValue(String? val) =>
      choiceChipsempMaxRqstTenureTypeValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextFieldEmpMaxNoRqstTenure widget.
  FocusNode? textFieldEmpMaxNoRqstTenureFocusNode;
  TextEditingController? textFieldEmpMaxNoRqstTenureTextController;
  String? Function(BuildContext, String?)?
      textFieldEmpMaxNoRqstTenureTextControllerValidator;
  // State field(s) for ChoiceChipsempMaxRqstYearType widget.
  FormFieldController<List<String>>?
      choiceChipsempMaxRqstYearTypeValueController;
  String? get choiceChipsempMaxRqstYearTypeValue =>
      choiceChipsempMaxRqstYearTypeValueController?.value?.firstOrNull;
  set choiceChipsempMaxRqstYearTypeValue(String? val) =>
      choiceChipsempMaxRqstYearTypeValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextFieldEmpMaxNoRqstYear widget.
  FocusNode? textFieldEmpMaxNoRqstYearFocusNode;
  TextEditingController? textFieldEmpMaxNoRqstYearTextController;
  String? Function(BuildContext, String?)?
      textFieldEmpMaxNoRqstYearTextControllerValidator;
  // State field(s) for ChoiceChipsempMaxRqstMonthType widget.
  FormFieldController<List<String>>?
      choiceChipsempMaxRqstMonthTypeValueController;
  String? get choiceChipsempMaxRqstMonthTypeValue =>
      choiceChipsempMaxRqstMonthTypeValueController?.value?.firstOrNull;
  set choiceChipsempMaxRqstMonthTypeValue(String? val) =>
      choiceChipsempMaxRqstMonthTypeValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextFieldEmpMaxNoRqstMonth widget.
  FocusNode? textFieldEmpMaxNoRqstMonthFocusNode;
  TextEditingController? textFieldEmpMaxNoRqstMonthTextController;
  String? Function(BuildContext, String?)?
      textFieldEmpMaxNoRqstMonthTextControllerValidator;
  // State field(s) for ChoiceChipsempMinLeaveRequiredToRqstType widget.
  FormFieldController<List<String>>?
      choiceChipsempMinLeaveRequiredToRqstTypeValueController;
  String? get choiceChipsempMinLeaveRequiredToRqstTypeValue =>
      choiceChipsempMinLeaveRequiredToRqstTypeValueController
          ?.value?.firstOrNull;
  set choiceChipsempMinLeaveRequiredToRqstTypeValue(String? val) =>
      choiceChipsempMinLeaveRequiredToRqstTypeValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextFieldempMinNoLeaveRequiredToRqst widget.
  FocusNode? textFieldempMinNoLeaveRequiredToRqstFocusNode;
  TextEditingController? textFieldempMinNoLeaveRequiredToRqstTextController;
  String? Function(BuildContext, String?)?
      textFieldempMinNoLeaveRequiredToRqstTextControllerValidator;
  // State field(s) for ChoiceChipsmaxNoContiniousLeaveAllowedType widget.
  FormFieldController<List<String>>?
      choiceChipsmaxNoContiniousLeaveAllowedTypeValueController;
  String? get choiceChipsmaxNoContiniousLeaveAllowedTypeValue =>
      choiceChipsmaxNoContiniousLeaveAllowedTypeValueController
          ?.value?.firstOrNull;
  set choiceChipsmaxNoContiniousLeaveAllowedTypeValue(String? val) =>
      choiceChipsmaxNoContiniousLeaveAllowedTypeValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextFieldmaxNoContionousLeaveAllowedNo widget.
  FocusNode? textFieldmaxNoContionousLeaveAllowedNoFocusNode;
  TextEditingController? textFieldmaxNoContionousLeaveAllowedNoTextController;
  String? Function(BuildContext, String?)?
      textFieldmaxNoContionousLeaveAllowedNoTextControllerValidator;
  // State field(s) for ChoiceChipsmaxNoLeavesYearlyType widget.
  FormFieldController<List<String>>?
      choiceChipsmaxNoLeavesYearlyTypeValueController;
  String? get choiceChipsmaxNoLeavesYearlyTypeValue =>
      choiceChipsmaxNoLeavesYearlyTypeValueController?.value?.firstOrNull;
  set choiceChipsmaxNoLeavesYearlyTypeValue(String? val) =>
      choiceChipsmaxNoLeavesYearlyTypeValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextFieldmaxNoLeavesYearly widget.
  FocusNode? textFieldmaxNoLeavesYearlyFocusNode;
  TextEditingController? textFieldmaxNoLeavesYearlyTextController;
  String? Function(BuildContext, String?)?
      textFieldmaxNoLeavesYearlyTextControllerValidator;
  // State field(s) for ChoiceChipsmaxNoLeavesMonthlyType widget.
  FormFieldController<List<String>>?
      choiceChipsmaxNoLeavesMonthlyTypeValueController;
  String? get choiceChipsmaxNoLeavesMonthlyTypeValue =>
      choiceChipsmaxNoLeavesMonthlyTypeValueController?.value?.firstOrNull;
  set choiceChipsmaxNoLeavesMonthlyTypeValue(String? val) =>
      choiceChipsmaxNoLeavesMonthlyTypeValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextFieldmaxNoLeavesMonthly widget.
  FocusNode? textFieldmaxNoLeavesMonthlyFocusNode;
  TextEditingController? textFieldmaxNoLeavesMonthlyTextController;
  String? Function(BuildContext, String?)?
      textFieldmaxNoLeavesMonthlyTextControllerValidator;
  // State field(s) for ChoiceChipsempBackDtdLeaveYn widget.
  FormFieldController<List<String>>?
      choiceChipsempBackDtdLeaveYnValueController;
  String? get choiceChipsempBackDtdLeaveYnValue =>
      choiceChipsempBackDtdLeaveYnValueController?.value?.firstOrNull;
  set choiceChipsempBackDtdLeaveYnValue(String? val) =>
      choiceChipsempBackDtdLeaveYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextFieldempBackDtdLeaveNo widget.
  FocusNode? textFieldempBackDtdLeaveNoFocusNode;
  TextEditingController? textFieldempBackDtdLeaveNoTextController;
  String? Function(BuildContext, String?)?
      textFieldempBackDtdLeaveNoTextControllerValidator;
  // State field(s) for ChoiceChipsminDaysAdvncLeaveRqstType widget.
  FormFieldController<List<String>>?
      choiceChipsminDaysAdvncLeaveRqstTypeValueController;
  String? get choiceChipsminDaysAdvncLeaveRqstTypeValue =>
      choiceChipsminDaysAdvncLeaveRqstTypeValueController?.value?.firstOrNull;
  set choiceChipsminDaysAdvncLeaveRqstTypeValue(String? val) =>
      choiceChipsminDaysAdvncLeaveRqstTypeValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextFieldminDaysAdvncLeaveRqstNo widget.
  FocusNode? textFieldminDaysAdvncLeaveRqstNoFocusNode;
  TextEditingController? textFieldminDaysAdvncLeaveRqstNoTextController;
  String? Function(BuildContext, String?)?
      textFieldminDaysAdvncLeaveRqstNoTextControllerValidator;
  // State field(s) for ChoiceChipsempFutureDtdLeaveYn widget.
  FormFieldController<List<String>>?
      choiceChipsempFutureDtdLeaveYnValueController;
  String? get choiceChipsempFutureDtdLeaveYnValue =>
      choiceChipsempFutureDtdLeaveYnValueController?.value?.firstOrNull;
  set choiceChipsempFutureDtdLeaveYnValue(String? val) =>
      choiceChipsempFutureDtdLeaveYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsmngrFutureDtdLeaveYn widget.
  FormFieldController<List<String>>?
      choiceChipsmngrFutureDtdLeaveYnValueController;
  String? get choiceChipsmngrFutureDtdLeaveYnValue =>
      choiceChipsmngrFutureDtdLeaveYnValueController?.value?.firstOrNull;
  set choiceChipsmngrFutureDtdLeaveYnValue(String? val) =>
      choiceChipsmngrFutureDtdLeaveYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipshrFutureDtdLeaveYn widget.
  FormFieldController<List<String>>?
      choiceChipshrFutureDtdLeaveYnValueController;
  String? get choiceChipshrFutureDtdLeaveYnValue =>
      choiceChipshrFutureDtdLeaveYnValueController?.value?.firstOrNull;
  set choiceChipshrFutureDtdLeaveYnValue(String? val) =>
      choiceChipshrFutureDtdLeaveYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsmngrBackDtdLeaveYn widget.
  FormFieldController<List<String>>?
      choiceChipsmngrBackDtdLeaveYnValueController;
  String? get choiceChipsmngrBackDtdLeaveYnValue =>
      choiceChipsmngrBackDtdLeaveYnValueController?.value?.firstOrNull;
  set choiceChipsmngrBackDtdLeaveYnValue(String? val) =>
      choiceChipsmngrBackDtdLeaveYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextFieldmngrBackDtdLeaveNo widget.
  FocusNode? textFieldmngrBackDtdLeaveNoFocusNode;
  TextEditingController? textFieldmngrBackDtdLeaveNoTextController;
  String? Function(BuildContext, String?)?
      textFieldmngrBackDtdLeaveNoTextControllerValidator;
  // State field(s) for ChoiceChipshrBackDtdLeaveYn widget.
  FormFieldController<List<String>>? choiceChipshrBackDtdLeaveYnValueController;
  String? get choiceChipshrBackDtdLeaveYnValue =>
      choiceChipshrBackDtdLeaveYnValueController?.value?.firstOrNull;
  set choiceChipshrBackDtdLeaveYnValue(String? val) =>
      choiceChipshrBackDtdLeaveYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextFieldhrBackDtdLeaveNo widget.
  FocusNode? textFieldhrBackDtdLeaveNoFocusNode;
  TextEditingController? textFieldhrBackDtdLeaveNoTextController;
  String? Function(BuildContext, String?)?
      textFieldhrBackDtdLeaveNoTextControllerValidator;
  // State field(s) for ChoiceChipsleaveApplctnDocRequiredYn widget.
  FormFieldController<List<String>>?
      choiceChipsleaveApplctnDocRequiredYnValueController;
  String? get choiceChipsleaveApplctnDocRequiredYnValue =>
      choiceChipsleaveApplctnDocRequiredYnValueController?.value?.firstOrNull;
  set choiceChipsleaveApplctnDocRequiredYnValue(String? val) =>
      choiceChipsleaveApplctnDocRequiredYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextFielddocRequiredForLeavesNoAbove widget.
  FocusNode? textFielddocRequiredForLeavesNoAboveFocusNode;
  TextEditingController? textFielddocRequiredForLeavesNoAboveTextController;
  String? Function(BuildContext, String?)?
      textFielddocRequiredForLeavesNoAboveTextControllerValidator;
  // State field(s) for ChoiceChipsraiseLeaveRqstAftrAttdncProcessedYn widget.
  FormFieldController<List<String>>?
      choiceChipsraiseLeaveRqstAftrAttdncProcessedYnValueController;
  String? get choiceChipsraiseLeaveRqstAftrAttdncProcessedYnValue =>
      choiceChipsraiseLeaveRqstAftrAttdncProcessedYnValueController
          ?.value?.firstOrNull;
  set choiceChipsraiseLeaveRqstAftrAttdncProcessedYnValue(String? val) =>
      choiceChipsraiseLeaveRqstAftrAttdncProcessedYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsrestrictLeaveRqstOnPendingResignationYn widget.
  FormFieldController<List<String>>?
      choiceChipsrestrictLeaveRqstOnPendingResignationYnValueController;
  String? get choiceChipsrestrictLeaveRqstOnPendingResignationYnValue =>
      choiceChipsrestrictLeaveRqstOnPendingResignationYnValueController
          ?.value?.firstOrNull;
  set choiceChipsrestrictLeaveRqstOnPendingResignationYnValue(String? val) =>
      choiceChipsrestrictLeaveRqstOnPendingResignationYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsrestrictLeaveRqstAftrJoiningForSpecicPeriodType widget.
  FormFieldController<List<String>>?
      choiceChipsrestrictLeaveRqstAftrJoiningForSpecicPeriodTypeValueController;
  String? get choiceChipsrestrictLeaveRqstAftrJoiningForSpecicPeriodTypeValue =>
      choiceChipsrestrictLeaveRqstAftrJoiningForSpecicPeriodTypeValueController
          ?.value?.firstOrNull;
  set choiceChipsrestrictLeaveRqstAftrJoiningForSpecicPeriodTypeValue(
          String? val) =>
      choiceChipsrestrictLeaveRqstAftrJoiningForSpecicPeriodTypeValueController
          ?.value = val != null ? [val] : [];
  // State field(s) for TextFieldrestrictLeaveRqstAftrJoiningForSpecicPeriodDaysNo widget.
  FocusNode?
      textFieldrestrictLeaveRqstAftrJoiningForSpecicPeriodDaysNoFocusNode;
  TextEditingController?
      textFieldrestrictLeaveRqstAftrJoiningForSpecicPeriodDaysNoTextController;
  String? Function(BuildContext, String?)?
      textFieldrestrictLeaveRqstAftrJoiningForSpecicPeriodDaysNoTextControllerValidator;
  // State field(s) for CheckboxexcludeAbsentDaysYn widget.
  bool? checkboxexcludeAbsentDaysYnValue;
  // State field(s) for ChoiceChipsspecificEmpStatusLeaveApplicableYn widget.
  FormFieldController<List<String>>?
      choiceChipsspecificEmpStatusLeaveApplicableYnValueController;
  String? get choiceChipsspecificEmpStatusLeaveApplicableYnValue =>
      choiceChipsspecificEmpStatusLeaveApplicableYnValueController
          ?.value?.firstOrNull;
  set choiceChipsspecificEmpStatusLeaveApplicableYnValue(String? val) =>
      choiceChipsspecificEmpStatusLeaveApplicableYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for CheckboxempStatusProbationYn widget.
  bool? checkboxempStatusProbationYnValue;
  // State field(s) for CheckboxempStatusConfirmedYn widget.
  bool? checkboxempStatusConfirmedYnValue;
  // State field(s) for CheckboxempStatusResignedYn widget.
  bool? checkboxempStatusResignedYnValue;
  // State field(s) for ChoiceChipsleaveRqstApplicableType widget.
  FormFieldController<List<String>>?
      choiceChipsleaveRqstApplicableTypeValueController;
  String? get choiceChipsleaveRqstApplicableTypeValue =>
      choiceChipsleaveRqstApplicableTypeValueController?.value?.firstOrNull;
  set choiceChipsleaveRqstApplicableTypeValue(String? val) =>
      choiceChipsleaveRqstApplicableTypeValueController?.value =
          val != null ? [val] : [];
  // State field(s) for CheckboxapplicableToGenderYn widget.
  bool? checkboxapplicableToGenderYnValue;
  // State field(s) for CheckboxapplicabilityMaleYn widget.
  bool? checkboxapplicabilityMaleYnValue;
  // State field(s) for CheckboxapplicabilityFemaleYn widget.
  bool? checkboxapplicabilityFemaleYnValue;
  // State field(s) for CheckboxapplicabilityOtherYn widget.
  bool? checkboxapplicabilityOtherYnValue;
  // State field(s) for CheckboxenableThisLeaveBirthdayYn widget.
  bool? checkboxenableThisLeaveBirthdayYnValue;
  // State field(s) for TextFieldbirthdayLeaveAdvanceDays widget.
  FocusNode? textFieldbirthdayLeaveAdvanceDaysFocusNode;
  TextEditingController? textFieldbirthdayLeaveAdvanceDaysTextController;
  String? Function(BuildContext, String?)?
      textFieldbirthdayLeaveAdvanceDaysTextControllerValidator;
  // State field(s) for TextFieldbirthdayLeavePostDays widget.
  FocusNode? textFieldbirthdayLeavePostDaysFocusNode;
  TextEditingController? textFieldbirthdayLeavePostDaysTextController;
  String? Function(BuildContext, String?)?
      textFieldbirthdayLeavePostDaysTextControllerValidator;
  // State field(s) for CheckboxweddingAnniversaryLeaveYn widget.
  bool? checkboxweddingAnniversaryLeaveYnValue;
  // State field(s) for TextFieldweedingAnniversaryLeaveAdvanceDays widget.
  FocusNode? textFieldweedingAnniversaryLeaveAdvanceDaysFocusNode;
  TextEditingController?
      textFieldweedingAnniversaryLeaveAdvanceDaysTextController;
  String? Function(BuildContext, String?)?
      textFieldweedingAnniversaryLeaveAdvanceDaysTextControllerValidator;
  // State field(s) for TextFieldweddingAnniversaryLeavePostDays widget.
  FocusNode? textFieldweddingAnniversaryLeavePostDaysFocusNode;
  TextEditingController? textFieldweddingAnniversaryLeavePostDaysTextController;
  String? Function(BuildContext, String?)?
      textFieldweddingAnniversaryLeavePostDaysTextControllerValidator;
  // State field(s) for ChoiceChipsadvanceLeaveBalanceYn widget.
  FormFieldController<List<String>>?
      choiceChipsadvanceLeaveBalanceYnValueController;
  String? get choiceChipsadvanceLeaveBalanceYnValue =>
      choiceChipsadvanceLeaveBalanceYnValueController?.value?.firstOrNull;
  set choiceChipsadvanceLeaveBalanceYnValue(String? val) =>
      choiceChipsadvanceLeaveBalanceYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextFieldadvanceBalanceLimit widget.
  FocusNode? textFieldadvanceBalanceLimitFocusNode;
  TextEditingController? textFieldadvanceBalanceLimitTextController;
  String? Function(BuildContext, String?)?
      textFieldadvanceBalanceLimitTextControllerValidator;
  // State field(s) for ChoiceChipsblockClubbingWithOtherLeavesYn widget.
  FormFieldController<List<String>>?
      choiceChipsblockClubbingWithOtherLeavesYnValueController;
  String? get choiceChipsblockClubbingWithOtherLeavesYnValue =>
      choiceChipsblockClubbingWithOtherLeavesYnValueController
          ?.value?.firstOrNull;
  set choiceChipsblockClubbingWithOtherLeavesYnValue(String? val) =>
      choiceChipsblockClubbingWithOtherLeavesYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for DropDownleaveTypes widget.
  String? dropDownleaveTypesValue;
  FormFieldController<String>? dropDownleaveTypesValueController;
  // State field(s) for ChoiceChipsleaveDonationYn widget.
  FormFieldController<List<String>>? choiceChipsleaveDonationYnValueController;
  String? get choiceChipsleaveDonationYnValue =>
      choiceChipsleaveDonationYnValueController?.value?.firstOrNull;
  set choiceChipsleaveDonationYnValue(String? val) =>
      choiceChipsleaveDonationYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for CheckboxdonateLeaveEmpYn widget.
  bool? checkboxdonateLeaveEmpYnValue;
  // State field(s) for CheckboxdonateLeaveManagerYn widget.
  bool? checkboxdonateLeaveManagerYnValue;
  // State field(s) for CheckboxdonateLeaveHrYn widget.
  bool? checkboxdonateLeaveHrYnValue;
  // State field(s) for TextFieldmaxAnnualLeaveDonation widget.
  FocusNode? textFieldmaxAnnualLeaveDonationFocusNode;
  TextEditingController? textFieldmaxAnnualLeaveDonationTextController;
  String? Function(BuildContext, String?)?
      textFieldmaxAnnualLeaveDonationTextControllerValidator;
  // State field(s) for ChoiceChipsmaxCarryForwardLeavesType widget.
  FormFieldController<List<String>>?
      choiceChipsmaxCarryForwardLeavesTypeValueController;
  String? get choiceChipsmaxCarryForwardLeavesTypeValue =>
      choiceChipsmaxCarryForwardLeavesTypeValueController?.value?.firstOrNull;
  set choiceChipsmaxCarryForwardLeavesTypeValue(String? val) =>
      choiceChipsmaxCarryForwardLeavesTypeValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextFieldmaxCarryForwardLeavesBalance widget.
  FocusNode? textFieldmaxCarryForwardLeavesBalanceFocusNode;
  TextEditingController? textFieldmaxCarryForwardLeavesBalanceTextController;
  String? Function(BuildContext, String?)?
      textFieldmaxCarryForwardLeavesBalanceTextControllerValidator;
  // State field(s) for ChoiceChipscarryForwardMethod widget.
  FormFieldController<List<String>>?
      choiceChipscarryForwardMethodValueController;
  String? get choiceChipscarryForwardMethodValue =>
      choiceChipscarryForwardMethodValueController?.value?.firstOrNull;
  set choiceChipscarryForwardMethodValue(String? val) =>
      choiceChipscarryForwardMethodValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextFieldcarryForwardMethodDays widget.
  FocusNode? textFieldcarryForwardMethodDaysFocusNode;
  TextEditingController? textFieldcarryForwardMethodDaysTextController;
  String? Function(BuildContext, String?)?
      textFieldcarryForwardMethodDaysTextControllerValidator;
  // State field(s) for ChoiceChipsnextYearBalanceUsageOfCrntYearYn widget.
  FormFieldController<List<String>>?
      choiceChipsnextYearBalanceUsageOfCrntYearYnValueController;
  String? get choiceChipsnextYearBalanceUsageOfCrntYearYnValue =>
      choiceChipsnextYearBalanceUsageOfCrntYearYnValueController
          ?.value?.firstOrNull;
  set choiceChipsnextYearBalanceUsageOfCrntYearYnValue(String? val) =>
      choiceChipsnextYearBalanceUsageOfCrntYearYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextFieldnextYearBalanceUsageOfCrntYearLimit widget.
  FocusNode? textFieldnextYearBalanceUsageOfCrntYearLimitFocusNode;
  TextEditingController?
      textFieldnextYearBalanceUsageOfCrntYearLimitTextController;
  String? Function(BuildContext, String?)?
      textFieldnextYearBalanceUsageOfCrntYearLimitTextControllerValidator;
  // State field(s) for ChoiceChipsbackdatedLeaveCancellationAfterCarryForwardYn widget.
  FormFieldController<List<String>>?
      choiceChipsbackdatedLeaveCancellationAfterCarryForwardYnValueController;
  String? get choiceChipsbackdatedLeaveCancellationAfterCarryForwardYnValue =>
      choiceChipsbackdatedLeaveCancellationAfterCarryForwardYnValueController
          ?.value?.firstOrNull;
  set choiceChipsbackdatedLeaveCancellationAfterCarryForwardYnValue(
          String? val) =>
      choiceChipsbackdatedLeaveCancellationAfterCarryForwardYnValueController
          ?.value = val != null ? [val] : [];
  // State field(s) for ChoiceChipsallowBackdatedLeaveAfterCarryForward widget.
  FormFieldController<List<String>>?
      choiceChipsallowBackdatedLeaveAfterCarryForwardValueController;
  String? get choiceChipsallowBackdatedLeaveAfterCarryForwardValue =>
      choiceChipsallowBackdatedLeaveAfterCarryForwardValueController
          ?.value?.firstOrNull;
  set choiceChipsallowBackdatedLeaveAfterCarryForwardValue(String? val) =>
      choiceChipsallowBackdatedLeaveAfterCarryForwardValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipssendCarryForwardAlertYn widget.
  FormFieldController<List<String>>?
      choiceChipssendCarryForwardAlertYnValueController;
  String? get choiceChipssendCarryForwardAlertYnValue =>
      choiceChipssendCarryForwardAlertYnValueController?.value?.firstOrNull;
  set choiceChipssendCarryForwardAlertYnValue(String? val) =>
      choiceChipssendCarryForwardAlertYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextFieldnoOfDaysToSendAlertBeforeExpiry widget.
  FocusNode? textFieldnoOfDaysToSendAlertBeforeExpiryFocusNode;
  TextEditingController? textFieldnoOfDaysToSendAlertBeforeExpiryTextController;
  String? Function(BuildContext, String?)?
      textFieldnoOfDaysToSendAlertBeforeExpiryTextControllerValidator;
  // State field(s) for TextFieldalertMessage widget.
  FocusNode? textFieldalertMessageFocusNode;
  TextEditingController? textFieldalertMessageTextController;
  String? Function(BuildContext, String?)?
      textFieldalertMessageTextControllerValidator;
  // State field(s) for ChoiceChipsincludeWeeklyOffAsLeaveYn widget.
  FormFieldController<List<String>>?
      choiceChipsincludeWeeklyOffAsLeaveYnValueController;
  String? get choiceChipsincludeWeeklyOffAsLeaveYnValue =>
      choiceChipsincludeWeeklyOffAsLeaveYnValueController?.value?.firstOrNull;
  set choiceChipsincludeWeeklyOffAsLeaveYnValue(String? val) =>
      choiceChipsincludeWeeklyOffAsLeaveYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsSandwichLeaveYn widget.
  FormFieldController<List<String>>? choiceChipsSandwichLeaveYnValueController;
  String? get choiceChipsSandwichLeaveYnValue =>
      choiceChipsSandwichLeaveYnValueController?.value?.firstOrNull;
  set choiceChipsSandwichLeaveYnValue(String? val) =>
      choiceChipsSandwichLeaveYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsrequireAdvanceSubmissionToExcludeWeeklyOffType widget.
  FormFieldController<List<String>>?
      choiceChipsrequireAdvanceSubmissionToExcludeWeeklyOffTypeValueController;
  String? get choiceChipsrequireAdvanceSubmissionToExcludeWeeklyOffTypeValue =>
      choiceChipsrequireAdvanceSubmissionToExcludeWeeklyOffTypeValueController
          ?.value?.firstOrNull;
  set choiceChipsrequireAdvanceSubmissionToExcludeWeeklyOffTypeValue(
          String? val) =>
      choiceChipsrequireAdvanceSubmissionToExcludeWeeklyOffTypeValueController
          ?.value = val != null ? [val] : [];
  // State field(s) for TextFieldadvanceSubmissionDaysBeforeToExcludeWeeklyOff widget.
  FocusNode? textFieldadvanceSubmissionDaysBeforeToExcludeWeeklyOffFocusNode;
  TextEditingController?
      textFieldadvanceSubmissionDaysBeforeToExcludeWeeklyOffTextController;
  String? Function(BuildContext, String?)?
      textFieldadvanceSubmissionDaysBeforeToExcludeWeeklyOffTextControllerValidator;
  // State field(s) for ChoiceChipsholidaysInLeaveCountYn widget.
  FormFieldController<List<String>>?
      choiceChipsholidaysInLeaveCountYnValueController;
  String? get choiceChipsholidaysInLeaveCountYnValue =>
      choiceChipsholidaysInLeaveCountYnValueController?.value?.firstOrNull;
  set choiceChipsholidaysInLeaveCountYnValue(String? val) =>
      choiceChipsholidaysInLeaveCountYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsincludeWeekoffAndHolidayIfSpannedByLeaveYn widget.
  FormFieldController<List<String>>?
      choiceChipsincludeWeekoffAndHolidayIfSpannedByLeaveYnValueController;
  String? get choiceChipsincludeWeekoffAndHolidayIfSpannedByLeaveYnValue =>
      choiceChipsincludeWeekoffAndHolidayIfSpannedByLeaveYnValueController
          ?.value?.firstOrNull;
  set choiceChipsincludeWeekoffAndHolidayIfSpannedByLeaveYnValue(String? val) =>
      choiceChipsincludeWeekoffAndHolidayIfSpannedByLeaveYnValueController
          ?.value = val != null ? [val] : [];
  // State field(s) for ChoiceChipsrequireAdvanceSubmissionToExcludeWeekoffAndHolidayType widget.
  FormFieldController<List<String>>?
      choiceChipsrequireAdvanceSubmissionToExcludeWeekoffAndHolidayTypeValueController;
  String? get choiceChipsrequireAdvanceSubmissionToExcludeWeekoffAndHolidayTypeValue =>
      choiceChipsrequireAdvanceSubmissionToExcludeWeekoffAndHolidayTypeValueController
          ?.value?.firstOrNull;
  set choiceChipsrequireAdvanceSubmissionToExcludeWeekoffAndHolidayTypeValue(
          String? val) =>
      choiceChipsrequireAdvanceSubmissionToExcludeWeekoffAndHolidayTypeValueController
          ?.value = val != null ? [val] : [];
  // State field(s) for TextFieldadvanceSubmissionDaysBeforeToExcludeWeekoffAndHoliday widget.
  FocusNode?
      textFieldadvanceSubmissionDaysBeforeToExcludeWeekoffAndHolidayFocusNode;
  TextEditingController?
      textFieldadvanceSubmissionDaysBeforeToExcludeWeekoffAndHolidayTextController;
  String? Function(BuildContext, String?)?
      textFieldadvanceSubmissionDaysBeforeToExcludeWeekoffAndHolidayTextControllerValidator;
  // Stores action output result for [Backend Call - API (UpdateLeaveTypeFullConfiguration)] action in Button widget.
  ApiCallResponse? apiResulttUpdateFullConfiguration;
  // Stores action output result for [Backend Call - API (AddLeaveTypeFullConfiguration)] action in ButtonAdd widget.
  ApiCallResponse? apiResultt9s;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldEmpMaxNoRqstTenureFocusNode?.dispose();
    textFieldEmpMaxNoRqstTenureTextController?.dispose();

    textFieldEmpMaxNoRqstYearFocusNode?.dispose();
    textFieldEmpMaxNoRqstYearTextController?.dispose();

    textFieldEmpMaxNoRqstMonthFocusNode?.dispose();
    textFieldEmpMaxNoRqstMonthTextController?.dispose();

    textFieldempMinNoLeaveRequiredToRqstFocusNode?.dispose();
    textFieldempMinNoLeaveRequiredToRqstTextController?.dispose();

    textFieldmaxNoContionousLeaveAllowedNoFocusNode?.dispose();
    textFieldmaxNoContionousLeaveAllowedNoTextController?.dispose();

    textFieldmaxNoLeavesYearlyFocusNode?.dispose();
    textFieldmaxNoLeavesYearlyTextController?.dispose();

    textFieldmaxNoLeavesMonthlyFocusNode?.dispose();
    textFieldmaxNoLeavesMonthlyTextController?.dispose();

    textFieldempBackDtdLeaveNoFocusNode?.dispose();
    textFieldempBackDtdLeaveNoTextController?.dispose();

    textFieldminDaysAdvncLeaveRqstNoFocusNode?.dispose();
    textFieldminDaysAdvncLeaveRqstNoTextController?.dispose();

    textFieldmngrBackDtdLeaveNoFocusNode?.dispose();
    textFieldmngrBackDtdLeaveNoTextController?.dispose();

    textFieldhrBackDtdLeaveNoFocusNode?.dispose();
    textFieldhrBackDtdLeaveNoTextController?.dispose();

    textFielddocRequiredForLeavesNoAboveFocusNode?.dispose();
    textFielddocRequiredForLeavesNoAboveTextController?.dispose();

    textFieldrestrictLeaveRqstAftrJoiningForSpecicPeriodDaysNoFocusNode
        ?.dispose();
    textFieldrestrictLeaveRqstAftrJoiningForSpecicPeriodDaysNoTextController
        ?.dispose();

    textFieldbirthdayLeaveAdvanceDaysFocusNode?.dispose();
    textFieldbirthdayLeaveAdvanceDaysTextController?.dispose();

    textFieldbirthdayLeavePostDaysFocusNode?.dispose();
    textFieldbirthdayLeavePostDaysTextController?.dispose();

    textFieldweedingAnniversaryLeaveAdvanceDaysFocusNode?.dispose();
    textFieldweedingAnniversaryLeaveAdvanceDaysTextController?.dispose();

    textFieldweddingAnniversaryLeavePostDaysFocusNode?.dispose();
    textFieldweddingAnniversaryLeavePostDaysTextController?.dispose();

    textFieldadvanceBalanceLimitFocusNode?.dispose();
    textFieldadvanceBalanceLimitTextController?.dispose();

    textFieldmaxAnnualLeaveDonationFocusNode?.dispose();
    textFieldmaxAnnualLeaveDonationTextController?.dispose();

    textFieldmaxCarryForwardLeavesBalanceFocusNode?.dispose();
    textFieldmaxCarryForwardLeavesBalanceTextController?.dispose();

    textFieldcarryForwardMethodDaysFocusNode?.dispose();
    textFieldcarryForwardMethodDaysTextController?.dispose();

    textFieldnextYearBalanceUsageOfCrntYearLimitFocusNode?.dispose();
    textFieldnextYearBalanceUsageOfCrntYearLimitTextController?.dispose();

    textFieldnoOfDaysToSendAlertBeforeExpiryFocusNode?.dispose();
    textFieldnoOfDaysToSendAlertBeforeExpiryTextController?.dispose();

    textFieldalertMessageFocusNode?.dispose();
    textFieldalertMessageTextController?.dispose();

    textFieldadvanceSubmissionDaysBeforeToExcludeWeeklyOffFocusNode?.dispose();
    textFieldadvanceSubmissionDaysBeforeToExcludeWeeklyOffTextController
        ?.dispose();

    textFieldadvanceSubmissionDaysBeforeToExcludeWeekoffAndHolidayFocusNode
        ?.dispose();
    textFieldadvanceSubmissionDaysBeforeToExcludeWeekoffAndHolidayTextController
        ?.dispose();
  }
}
