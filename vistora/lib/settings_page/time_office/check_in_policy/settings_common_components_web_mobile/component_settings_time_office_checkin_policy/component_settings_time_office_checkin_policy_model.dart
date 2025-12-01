import '/backend/api_requests/api_calls.dart';
import '/common_components/component_update_alert/component_update_alert_widget.dart';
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
import 'component_settings_time_office_checkin_policy_widget.dart'
    show ComponentSettingsTimeOfficeCheckinPolicyWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentSettingsTimeOfficeCheckinPolicyModel
    extends FlutterFlowModel<ComponentSettingsTimeOfficeCheckinPolicyWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextFieldPolicyName widget.
  FocusNode? textFieldPolicyNameFocusNode;
  TextEditingController? textFieldPolicyNameTextController;
  String? Function(BuildContext, String?)?
      textFieldPolicyNameTextControllerValidator;
  String? _textFieldPolicyNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter policy name is required';
    }

    return null;
  }

  // State field(s) for Checkbox_web_checkin_yn widget.
  bool? checkboxWebCheckinYnValue;
  // State field(s) for ChoiceChipsMaxPunchesAllowed widget.
  FormFieldController<List<String>>?
      choiceChipsMaxPunchesAllowedValueController;
  String? get choiceChipsMaxPunchesAllowedValue =>
      choiceChipsMaxPunchesAllowedValueController?.value?.firstOrNull;
  set choiceChipsMaxPunchesAllowedValue(String? val) =>
      choiceChipsMaxPunchesAllowedValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextFieldPunchesAllowed widget.
  FocusNode? textFieldPunchesAllowedFocusNode;
  TextEditingController? textFieldPunchesAllowedTextController;
  String? Function(BuildContext, String?)?
      textFieldPunchesAllowedTextControllerValidator;
  // State field(s) for ChoiceChips_restrict_emp_marking_attndc_yn widget.
  FormFieldController<List<String>>?
      choiceChipsRestrictEmpMarkingAttndcYnValueController;
  String? get choiceChipsRestrictEmpMarkingAttndcYnValue =>
      choiceChipsRestrictEmpMarkingAttndcYnValueController?.value?.firstOrNull;
  set choiceChipsRestrictEmpMarkingAttndcYnValue(String? val) =>
      choiceChipsRestrictEmpMarkingAttndcYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextField_punch_start_time widget.
  FocusNode? textFieldPunchStartTimeFocusNode;
  TextEditingController? textFieldPunchStartTimeTextController;
  String? Function(BuildContext, String?)?
      textFieldPunchStartTimeTextControllerValidator;
  // State field(s) for TextField_punch_end_time widget.
  FocusNode? textFieldPunchEndTimeFocusNode;
  TextEditingController? textFieldPunchEndTimeTextController;
  String? Function(BuildContext, String?)?
      textFieldPunchEndTimeTextControllerValidator;
  // State field(s) for ChoiceChips_IP_validation_yn widget.
  FormFieldController<List<String>>? choiceChipsIPValidationYnValueController;
  String? get choiceChipsIPValidationYnValue =>
      choiceChipsIPValidationYnValueController?.value?.firstOrNull;
  set choiceChipsIPValidationYnValue(String? val) =>
      choiceChipsIPValidationYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextField_from_ip widget.
  FocusNode? textFieldFromIpFocusNode;
  TextEditingController? textFieldFromIpTextController;
  String? Function(BuildContext, String?)?
      textFieldFromIpTextControllerValidator;
  // State field(s) for TextField_to_ip widget.
  FocusNode? textFieldToIpFocusNode;
  TextEditingController? textFieldToIpTextController;
  String? Function(BuildContext, String?)? textFieldToIpTextControllerValidator;
  // State field(s) for ChoiceChips_web_chckin_rqst_frm_whatsapp_yn widget.
  FormFieldController<List<String>>?
      choiceChipsWebChckinRqstFrmWhatsappYnValueController;
  String? get choiceChipsWebChckinRqstFrmWhatsappYnValue =>
      choiceChipsWebChckinRqstFrmWhatsappYnValueController?.value?.firstOrNull;
  set choiceChipsWebChckinRqstFrmWhatsappYnValue(String? val) =>
      choiceChipsWebChckinRqstFrmWhatsappYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChips_web_chckin_rqst_frm_teams_yn widget.
  FormFieldController<List<String>>?
      choiceChipsWebChckinRqstFrmTeamsYnValueController;
  String? get choiceChipsWebChckinRqstFrmTeamsYnValue =>
      choiceChipsWebChckinRqstFrmTeamsYnValueController?.value?.firstOrNull;
  set choiceChipsWebChckinRqstFrmTeamsYnValue(String? val) =>
      choiceChipsWebChckinRqstFrmTeamsYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for Checkbox_mobile_chckin_yn widget.
  bool? checkboxMobileChckinYnValue;
  // State field(s) for ChoiceChips_photo_attdnc_yn widget.
  FormFieldController<List<String>>? choiceChipsPhotoAttdncYnValueController;
  String? get choiceChipsPhotoAttdncYnValue =>
      choiceChipsPhotoAttdncYnValueController?.value?.firstOrNull;
  set choiceChipsPhotoAttdncYnValue(String? val) =>
      choiceChipsPhotoAttdncYnValueController?.value = val != null ? [val] : [];
  // State field(s) for TextField_no_of_photos widget.
  FocusNode? textFieldNoOfPhotosFocusNode;
  TextEditingController? textFieldNoOfPhotosTextController;
  String? Function(BuildContext, String?)?
      textFieldNoOfPhotosTextControllerValidator;
  // State field(s) for ChoiceChips_location_attdnc_yn widget.
  FormFieldController<List<String>>? choiceChipsLocationAttdncYnValueController;
  String? get choiceChipsLocationAttdncYnValue =>
      choiceChipsLocationAttdncYnValueController?.value?.firstOrNull;
  set choiceChipsLocationAttdncYnValue(String? val) =>
      choiceChipsLocationAttdncYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChips_adv_location_tracking_yn widget.
  FormFieldController<List<String>>?
      choiceChipsAdvLocationTrackingYnValueController;
  String? get choiceChipsAdvLocationTrackingYnValue =>
      choiceChipsAdvLocationTrackingYnValueController?.value?.firstOrNull;
  set choiceChipsAdvLocationTrackingYnValue(String? val) =>
      choiceChipsAdvLocationTrackingYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChips_specific_period_wrk_location_approval_yn widget.
  FormFieldController<List<String>>?
      choiceChipsSpecificPeriodWrkLocationApprovalYnValueController;
  String? get choiceChipsSpecificPeriodWrkLocationApprovalYnValue =>
      choiceChipsSpecificPeriodWrkLocationApprovalYnValueController
          ?.value?.firstOrNull;
  set choiceChipsSpecificPeriodWrkLocationApprovalYnValue(String? val) =>
      choiceChipsSpecificPeriodWrkLocationApprovalYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextField_location_approval_days_limit widget.
  FocusNode? textFieldLocationApprovalDaysLimitFocusNode;
  TextEditingController? textFieldLocationApprovalDaysLimitTextController;
  String? Function(BuildContext, String?)?
      textFieldLocationApprovalDaysLimitTextControllerValidator;
  // State field(s) for ChoiceChips_max_punches_allowed_yn widget.
  FormFieldController<List<String>>?
      choiceChipsMaxPunchesAllowedYnValueController;
  String? get choiceChipsMaxPunchesAllowedYnValue =>
      choiceChipsMaxPunchesAllowedYnValueController?.value?.firstOrNull;
  set choiceChipsMaxPunchesAllowedYnValue(String? val) =>
      choiceChipsMaxPunchesAllowedYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextField_punches_no_allowed widget.
  FocusNode? textFieldPunchesNoAllowedFocusNode;
  TextEditingController? textFieldPunchesNoAllowedTextController;
  String? Function(BuildContext, String?)?
      textFieldPunchesNoAllowedTextControllerValidator;
  // State field(s) for ChoiceChips_restrict_emp_attndc_yn widget.
  FormFieldController<List<String>>?
      choiceChipsRestrictEmpAttndcYnValueController;
  String? get choiceChipsRestrictEmpAttndcYnValue =>
      choiceChipsRestrictEmpAttndcYnValueController?.value?.firstOrNull;
  set choiceChipsRestrictEmpAttndcYnValue(String? val) =>
      choiceChipsRestrictEmpAttndcYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for Checkbox_attdnc_regularization_yn widget.
  bool? checkboxAttdncRegularizationYnValue;
  // State field(s) for ChoiceChips_emp_bck_dated_attdnc_regularization_yn widget.
  FormFieldController<List<String>>?
      choiceChipsEmpBckDatedAttdncRegularizationYnValueController;
  String? get choiceChipsEmpBckDatedAttdncRegularizationYnValue =>
      choiceChipsEmpBckDatedAttdncRegularizationYnValueController
          ?.value?.firstOrNull;
  set choiceChipsEmpBckDatedAttdncRegularizationYnValue(String? val) =>
      choiceChipsEmpBckDatedAttdncRegularizationYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextField_emp_bck_dated_attdnc_regularization_days widget.
  FocusNode? textFieldEmpBckDatedAttdncRegularizationDaysFocusNode;
  TextEditingController?
      textFieldEmpBckDatedAttdncRegularizationDaysTextController;
  String? Function(BuildContext, String?)?
      textFieldEmpBckDatedAttdncRegularizationDaysTextControllerValidator;
  // State field(s) for ChoiceChips_mngr_bck_dated_regularization_yn widget.
  FormFieldController<List<String>>?
      choiceChipsMngrBckDatedRegularizationYnValueController;
  String? get choiceChipsMngrBckDatedRegularizationYnValue =>
      choiceChipsMngrBckDatedRegularizationYnValueController
          ?.value?.firstOrNull;
  set choiceChipsMngrBckDatedRegularizationYnValue(String? val) =>
      choiceChipsMngrBckDatedRegularizationYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextField_mngr_bck_dated_regularization_days widget.
  FocusNode? textFieldMngrBckDatedRegularizationDaysFocusNode;
  TextEditingController? textFieldMngrBckDatedRegularizationDaysTextController;
  String? Function(BuildContext, String?)?
      textFieldMngrBckDatedRegularizationDaysTextControllerValidator;
  // State field(s) for ChoiceChips_hr_bck_dated_attdnc_regularization_yn widget.
  FormFieldController<List<String>>?
      choiceChipsHrBckDatedAttdncRegularizationYnValueController;
  String? get choiceChipsHrBckDatedAttdncRegularizationYnValue =>
      choiceChipsHrBckDatedAttdncRegularizationYnValueController
          ?.value?.firstOrNull;
  set choiceChipsHrBckDatedAttdncRegularizationYnValue(String? val) =>
      choiceChipsHrBckDatedAttdncRegularizationYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextField_hr_bck_dated_attdnc_regularization_days widget.
  FocusNode? textFieldHrBckDatedAttdncRegularizationDaysFocusNode;
  TextEditingController?
      textFieldHrBckDatedAttdncRegularizationDaysTextController;
  String? Function(BuildContext, String?)?
      textFieldHrBckDatedAttdncRegularizationDaysTextControllerValidator;
  // State field(s) for DropDown_attdnc_regularization_limit_type widget.
  String? dropDownAttdncRegularizationLimitTypeValue;
  FormFieldController<String>?
      dropDownAttdncRegularizationLimitTypeValueController;
  // State field(s) for TextField_attdnc_regularization_total_limit widget.
  FocusNode? textFieldAttdncRegularizationTotalLimitFocusNode;
  TextEditingController? textFieldAttdncRegularizationTotalLimitTextController;
  String? Function(BuildContext, String?)?
      textFieldAttdncRegularizationTotalLimitTextControllerValidator;
  // State field(s) for ChoiceChips_ar_aftr_attdnc_process_yn widget.
  FormFieldController<List<String>>?
      choiceChipsArAftrAttdncProcessYnValueController;
  String? get choiceChipsArAftrAttdncProcessYnValue =>
      choiceChipsArAftrAttdncProcessYnValueController?.value?.firstOrNull;
  set choiceChipsArAftrAttdncProcessYnValue(String? val) =>
      choiceChipsArAftrAttdncProcessYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChips_future_dtd_attdnc_regularization_yn widget.
  FormFieldController<List<String>>?
      choiceChipsFutureDtdAttdncRegularizationYnValueController;
  String? get choiceChipsFutureDtdAttdncRegularizationYnValue =>
      choiceChipsFutureDtdAttdncRegularizationYnValueController
          ?.value?.firstOrNull;
  set choiceChipsFutureDtdAttdncRegularizationYnValue(String? val) =>
      choiceChipsFutureDtdAttdncRegularizationYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChips_atleast_one_punch_attdnc_regularization_yn widget.
  FormFieldController<List<String>>?
      choiceChipsAtleastOnePunchAttdncRegularizationYnValueController;
  String? get choiceChipsAtleastOnePunchAttdncRegularizationYnValue =>
      choiceChipsAtleastOnePunchAttdncRegularizationYnValueController
          ?.value?.firstOrNull;
  set choiceChipsAtleastOnePunchAttdncRegularizationYnValue(String? val) =>
      choiceChipsAtleastOnePunchAttdncRegularizationYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChips_for_ar_attachment_yn widget.
  FormFieldController<List<String>>?
      choiceChipsForArAttachmentYnValueController;
  String? get choiceChipsForArAttachmentYnValue =>
      choiceChipsForArAttachmentYnValueController?.value?.firstOrNull;
  set choiceChipsForArAttachmentYnValue(String? val) =>
      choiceChipsForArAttachmentYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChips_whatsapp_ar_rqst_yn widget.
  FormFieldController<List<String>>? choiceChipsWhatsappArRqstYnValueController;
  String? get choiceChipsWhatsappArRqstYnValue =>
      choiceChipsWhatsappArRqstYnValueController?.value?.firstOrNull;
  set choiceChipsWhatsappArRqstYnValue(String? val) =>
      choiceChipsWhatsappArRqstYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChips_teams_ar_rqst_yn widget.
  FormFieldController<List<String>>? choiceChipsTeamsArRqstYnValueController;
  String? get choiceChipsTeamsArRqstYnValue =>
      choiceChipsTeamsArRqstYnValueController?.value?.firstOrNull;
  set choiceChipsTeamsArRqstYnValue(String? val) =>
      choiceChipsTeamsArRqstYnValueController?.value = val != null ? [val] : [];
  // State field(s) for Checkbox_ar_week_off_emp_restricted_yn widget.
  bool? checkboxArWeekOffEmpRestrictedYnValue;
  // State field(s) for Checkbox_ar_holidays_emp_restricted_yn widget.
  bool? checkboxArHolidaysEmpRestrictedYnValue;
  // State field(s) for Checkbox_on_duty_yn widget.
  bool? checkboxOnDutyYnValue;
  // State field(s) for ChoiceChips_emp_bck_dtd_onduty_rqst_yn widget.
  FormFieldController<List<String>>?
      choiceChipsEmpBckDtdOndutyRqstYnValueController;
  String? get choiceChipsEmpBckDtdOndutyRqstYnValue =>
      choiceChipsEmpBckDtdOndutyRqstYnValueController?.value?.firstOrNull;
  set choiceChipsEmpBckDtdOndutyRqstYnValue(String? val) =>
      choiceChipsEmpBckDtdOndutyRqstYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextField_emp_bck_dtd_onduty_rqst_days widget.
  FocusNode? textFieldEmpBckDtdOndutyRqstDaysFocusNode;
  TextEditingController? textFieldEmpBckDtdOndutyRqstDaysTextController;
  String? Function(BuildContext, String?)?
      textFieldEmpBckDtdOndutyRqstDaysTextControllerValidator;
  // State field(s) for ChoiceChips_mngr_bck_dtd_onduty_rqst_yn widget.
  FormFieldController<List<String>>?
      choiceChipsMngrBckDtdOndutyRqstYnValueController;
  String? get choiceChipsMngrBckDtdOndutyRqstYnValue =>
      choiceChipsMngrBckDtdOndutyRqstYnValueController?.value?.firstOrNull;
  set choiceChipsMngrBckDtdOndutyRqstYnValue(String? val) =>
      choiceChipsMngrBckDtdOndutyRqstYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextField_mngr_bck_dtd_onduty_rqst_days widget.
  FocusNode? textFieldMngrBckDtdOndutyRqstDaysFocusNode;
  TextEditingController? textFieldMngrBckDtdOndutyRqstDaysTextController;
  String? Function(BuildContext, String?)?
      textFieldMngrBckDtdOndutyRqstDaysTextControllerValidator;
  // State field(s) for ChoiceChips_hr_bck_dtd_onduty_rqst_yn widget.
  FormFieldController<List<String>>?
      choiceChipsHrBckDtdOndutyRqstYnValueController;
  String? get choiceChipsHrBckDtdOndutyRqstYnValue =>
      choiceChipsHrBckDtdOndutyRqstYnValueController?.value?.firstOrNull;
  set choiceChipsHrBckDtdOndutyRqstYnValue(String? val) =>
      choiceChipsHrBckDtdOndutyRqstYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for TextField_hr_bck_dtd_onduty_rqst_days widget.
  FocusNode? textFieldHrBckDtdOndutyRqstDaysFocusNode;
  TextEditingController? textFieldHrBckDtdOndutyRqstDaysTextController;
  String? Function(BuildContext, String?)?
      textFieldHrBckDtdOndutyRqstDaysTextControllerValidator;
  // State field(s) for ChoiceChips_configure_overall_onduty_limit_yn widget.
  FormFieldController<List<String>>?
      choiceChipsConfigureOverallOndutyLimitYnValueController;
  String? get choiceChipsConfigureOverallOndutyLimitYnValue =>
      choiceChipsConfigureOverallOndutyLimitYnValueController
          ?.value?.firstOrNull;
  set choiceChipsConfigureOverallOndutyLimitYnValue(String? val) =>
      choiceChipsConfigureOverallOndutyLimitYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChips_project_log_time_yn widget.
  FormFieldController<List<String>>? choiceChipsProjectLogTimeYnValueController;
  String? get choiceChipsProjectLogTimeYnValue =>
      choiceChipsProjectLogTimeYnValueController?.value?.firstOrNull;
  set choiceChipsProjectLogTimeYnValue(String? val) =>
      choiceChipsProjectLogTimeYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChips_raise_onduty_aftr_attdnc_process_yn widget.
  FormFieldController<List<String>>?
      choiceChipsRaiseOndutyAftrAttdncProcessYnValueController;
  String? get choiceChipsRaiseOndutyAftrAttdncProcessYnValue =>
      choiceChipsRaiseOndutyAftrAttdncProcessYnValueController
          ?.value?.firstOrNull;
  set choiceChipsRaiseOndutyAftrAttdncProcessYnValue(String? val) =>
      choiceChipsRaiseOndutyAftrAttdncProcessYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChips_future_dtd_onduty_yn widget.
  FormFieldController<List<String>>?
      choiceChipsFutureDtdOndutyYnValueController;
  String? get choiceChipsFutureDtdOndutyYnValue =>
      choiceChipsFutureDtdOndutyYnValueController?.value?.firstOrNull;
  set choiceChipsFutureDtdOndutyYnValue(String? val) =>
      choiceChipsFutureDtdOndutyYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChips_restrict_manager_onduty_beyond_limit_yn widget.
  FormFieldController<List<String>>?
      choiceChipsRestrictManagerOndutyBeyondLimitYnValueController;
  String? get choiceChipsRestrictManagerOndutyBeyondLimitYnValue =>
      choiceChipsRestrictManagerOndutyBeyondLimitYnValueController
          ?.value?.firstOrNull;
  set choiceChipsRestrictManagerOndutyBeyondLimitYnValue(String? val) =>
      choiceChipsRestrictManagerOndutyBeyondLimitYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChips_restrict_hr_onduty_beyond_limit_yn widget.
  FormFieldController<List<String>>?
      choiceChipsRestrictHrOndutyBeyondLimitYnValueController;
  String? get choiceChipsRestrictHrOndutyBeyondLimitYnValue =>
      choiceChipsRestrictHrOndutyBeyondLimitYnValueController
          ?.value?.firstOrNull;
  set choiceChipsRestrictHrOndutyBeyondLimitYnValue(String? val) =>
      choiceChipsRestrictHrOndutyBeyondLimitYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChips_attchmnt_for_od_yn widget.
  FormFieldController<List<String>>? choiceChipsAttchmntForOdYnValueController;
  String? get choiceChipsAttchmntForOdYnValue =>
      choiceChipsAttchmntForOdYnValueController?.value?.firstOrNull;
  set choiceChipsAttchmntForOdYnValue(String? val) =>
      choiceChipsAttchmntForOdYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChips_whatsapp_od_rqst_yn widget.
  FormFieldController<List<String>>? choiceChipsWhatsappOdRqstYnValueController;
  String? get choiceChipsWhatsappOdRqstYnValue =>
      choiceChipsWhatsappOdRqstYnValueController?.value?.firstOrNull;
  set choiceChipsWhatsappOdRqstYnValue(String? val) =>
      choiceChipsWhatsappOdRqstYnValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChips_teams_od_rqst_yn widget.
  FormFieldController<List<String>>? choiceChipsTeamsOdRqstYnValueController;
  String? get choiceChipsTeamsOdRqstYnValue =>
      choiceChipsTeamsOdRqstYnValueController?.value?.firstOrNull;
  set choiceChipsTeamsOdRqstYnValue(String? val) =>
      choiceChipsTeamsOdRqstYnValueController?.value = val != null ? [val] : [];
  // State field(s) for Checkbox_onduty_week_off_emp_restricted_yn widget.
  bool? checkboxOndutyWeekOffEmpRestrictedYnValue;
  // State field(s) for Checkbox_onduty_holidays_emp_restricted_yn widget.
  bool? checkboxOndutyHolidaysEmpRestrictedYnValue;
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
  // Stores action output result for [Backend Call - API (UpdateCheckInPolicy)] action in ButtonUpdate widget.
  ApiCallResponse? apiResultexa;
  // Stores action output result for [Backend Call - API (AddCheckInPolicy)] action in ButtonAdd widget.
  ApiCallResponse? apiResultm4j;

  @override
  void initState(BuildContext context) {
    textFieldPolicyNameTextControllerValidator =
        _textFieldPolicyNameTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldPolicyNameFocusNode?.dispose();
    textFieldPolicyNameTextController?.dispose();

    textFieldPunchesAllowedFocusNode?.dispose();
    textFieldPunchesAllowedTextController?.dispose();

    textFieldPunchStartTimeFocusNode?.dispose();
    textFieldPunchStartTimeTextController?.dispose();

    textFieldPunchEndTimeFocusNode?.dispose();
    textFieldPunchEndTimeTextController?.dispose();

    textFieldFromIpFocusNode?.dispose();
    textFieldFromIpTextController?.dispose();

    textFieldToIpFocusNode?.dispose();
    textFieldToIpTextController?.dispose();

    textFieldNoOfPhotosFocusNode?.dispose();
    textFieldNoOfPhotosTextController?.dispose();

    textFieldLocationApprovalDaysLimitFocusNode?.dispose();
    textFieldLocationApprovalDaysLimitTextController?.dispose();

    textFieldPunchesNoAllowedFocusNode?.dispose();
    textFieldPunchesNoAllowedTextController?.dispose();

    textFieldEmpBckDatedAttdncRegularizationDaysFocusNode?.dispose();
    textFieldEmpBckDatedAttdncRegularizationDaysTextController?.dispose();

    textFieldMngrBckDatedRegularizationDaysFocusNode?.dispose();
    textFieldMngrBckDatedRegularizationDaysTextController?.dispose();

    textFieldHrBckDatedAttdncRegularizationDaysFocusNode?.dispose();
    textFieldHrBckDatedAttdncRegularizationDaysTextController?.dispose();

    textFieldAttdncRegularizationTotalLimitFocusNode?.dispose();
    textFieldAttdncRegularizationTotalLimitTextController?.dispose();

    textFieldEmpBckDtdOndutyRqstDaysFocusNode?.dispose();
    textFieldEmpBckDtdOndutyRqstDaysTextController?.dispose();

    textFieldMngrBckDtdOndutyRqstDaysFocusNode?.dispose();
    textFieldMngrBckDtdOndutyRqstDaysTextController?.dispose();

    textFieldHrBckDtdOndutyRqstDaysFocusNode?.dispose();
    textFieldHrBckDtdOndutyRqstDaysTextController?.dispose();

    textFieldUpdateApplicabilityFocusNode?.dispose();
    textFieldUpdateApplicabilityTextController?.dispose();

    textFieldUpdateAdvanceApplicabilityFocusNode?.dispose();
    textFieldUpdateAdvanceApplicabilityTextController?.dispose();

    textFieldFromDaysFocusNode?.dispose();
    textFieldFromDaysTextController?.dispose();

    textFieldToDaysFocusNode?.dispose();
    textFieldToDaysTextController?.dispose();
  }
}
