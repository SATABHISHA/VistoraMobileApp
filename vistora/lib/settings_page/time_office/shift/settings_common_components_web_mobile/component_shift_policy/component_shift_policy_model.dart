import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/common_components/successful_deleted_component/successful_deleted_component_widget.dart';
import '/common_components/successful_update_component/successful_update_component_widget.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import '/settings_page/time_office/shift/settings_common_components_web_mobile/component_shift_policy_weekly_schedule/component_shift_policy_weekly_schedule_widget.dart';
import 'dart:ui';
import 'component_shift_policy_widget.dart' show ComponentShiftPolicyWidget;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentShiftPolicyModel
    extends FlutterFlowModel<ComponentShiftPolicyWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextFieldShiftCode widget.
  FocusNode? textFieldShiftCodeFocusNode;
  TextEditingController? textFieldShiftCodeTextController;
  String? Function(BuildContext, String?)?
      textFieldShiftCodeTextControllerValidator;
  String? _textFieldShiftCodeTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter shift code is required';
    }

    return null;
  }

  // State field(s) for TextFieldShiftName widget.
  FocusNode? textFieldShiftNameFocusNode;
  TextEditingController? textFieldShiftNameTextController;
  String? Function(BuildContext, String?)?
      textFieldShiftNameTextControllerValidator;
  String? _textFieldShiftNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter shift name is required';
    }

    return null;
  }

  // State field(s) for TextFieldShiftStartTime widget.
  FocusNode? textFieldShiftStartTimeFocusNode;
  TextEditingController? textFieldShiftStartTimeTextController;
  String? Function(BuildContext, String?)?
      textFieldShiftStartTimeTextControllerValidator;
  String? _textFieldShiftStartTimeTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return '00.00 is required';
    }

    return null;
  }

  DateTime? datePicked1;
  // State field(s) for TextFieldFirstHalf widget.
  FocusNode? textFieldFirstHalfFocusNode;
  TextEditingController? textFieldFirstHalfTextController;
  String? Function(BuildContext, String?)?
      textFieldFirstHalfTextControllerValidator;
  String? _textFieldFirstHalfTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return '00.00 is required';
    }

    return null;
  }

  DateTime? datePicked2;
  // State field(s) for TextFieldSecondHalf widget.
  FocusNode? textFieldSecondHalfFocusNode;
  TextEditingController? textFieldSecondHalfTextController;
  String? Function(BuildContext, String?)?
      textFieldSecondHalfTextControllerValidator;
  String? _textFieldSecondHalfTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return '00.00 is required';
    }

    return null;
  }

  DateTime? datePicked3;
  // State field(s) for TextFieldCheckInAllowedBefore widget.
  FocusNode? textFieldCheckInAllowedBeforeFocusNode;
  TextEditingController? textFieldCheckInAllowedBeforeTextController;
  String? Function(BuildContext, String?)?
      textFieldCheckInAllowedBeforeTextControllerValidator;
  String? _textFieldCheckInAllowedBeforeTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return '00.00 is required';
    }

    return null;
  }

  DateTime? datePicked4;
  // State field(s) for TextFieldGraceTimeEarly widget.
  FocusNode? textFieldGraceTimeEarlyFocusNode;
  TextEditingController? textFieldGraceTimeEarlyTextController;
  String? Function(BuildContext, String?)?
      textFieldGraceTimeEarlyTextControllerValidator;
  String? _textFieldGraceTimeEarlyTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return '00.00 is required';
    }

    return null;
  }

  DateTime? datePicked5;
  // State field(s) for TextFieldGraceTimeLate widget.
  FocusNode? textFieldGraceTimeLateFocusNode;
  TextEditingController? textFieldGraceTimeLateTextController;
  String? Function(BuildContext, String?)?
      textFieldGraceTimeLateTextControllerValidator;
  String? _textFieldGraceTimeLateTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return '00.00 is required';
    }

    return null;
  }

  DateTime? datePicked6;
  // State field(s) for TextFieldAbsenceHalfDayMinHrs widget.
  FocusNode? textFieldAbsenceHalfDayMinHrsFocusNode;
  TextEditingController? textFieldAbsenceHalfDayMinHrsTextController;
  String? Function(BuildContext, String?)?
      textFieldAbsenceHalfDayMinHrsTextControllerValidator;
  String? _textFieldAbsenceHalfDayMinHrsTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return '00.00 is required';
    }

    return null;
  }

  DateTime? datePicked7;
  // State field(s) for TextFieldAbsenceFullDayMinHrs widget.
  FocusNode? textFieldAbsenceFullDayMinHrsFocusNode;
  TextEditingController? textFieldAbsenceFullDayMinHrsTextController;
  String? Function(BuildContext, String?)?
      textFieldAbsenceFullDayMinHrsTextControllerValidator;
  String? _textFieldAbsenceFullDayMinHrsTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return '00.00 is required';
    }

    return null;
  }

  DateTime? datePicked8;
  // State field(s) for TextFieldAbsenceHalfDayAbsentAftr widget.
  FocusNode? textFieldAbsenceHalfDayAbsentAftrFocusNode;
  TextEditingController? textFieldAbsenceHalfDayAbsentAftrTextController;
  String? Function(BuildContext, String?)?
      textFieldAbsenceHalfDayAbsentAftrTextControllerValidator;
  String? _textFieldAbsenceHalfDayAbsentAftrTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return '00.00 is required';
    }

    return null;
  }

  DateTime? datePicked9;
  // State field(s) for TextFieldAbsenceFullDayAbsentAftr widget.
  FocusNode? textFieldAbsenceFullDayAbsentAftrFocusNode;
  TextEditingController? textFieldAbsenceFullDayAbsentAftrTextController;
  String? Function(BuildContext, String?)?
      textFieldAbsenceFullDayAbsentAftrTextControllerValidator;
  String? _textFieldAbsenceFullDayAbsentAftrTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return '00.00 is required';
    }

    return null;
  }

  DateTime? datePicked10;
  // State field(s) for TextFieldAbsenceSecondHalfAbsentIfCheckoutBefore widget.
  FocusNode? textFieldAbsenceSecondHalfAbsentIfCheckoutBeforeFocusNode;
  TextEditingController?
      textFieldAbsenceSecondHalfAbsentIfCheckoutBeforeTextController;
  String? Function(BuildContext, String?)?
      textFieldAbsenceSecondHalfAbsentIfCheckoutBeforeTextControllerValidator;
  String?
      _textFieldAbsenceSecondHalfAbsentIfCheckoutBeforeTextControllerValidator(
          BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return '00:00 is required';
    }

    return null;
  }

  DateTime? datePicked11;
  // State field(s) for ChoiceChipsShiftAllowance widget.
  FormFieldController<List<String>>? choiceChipsShiftAllowanceValueController;
  String? get choiceChipsShiftAllowanceValue =>
      choiceChipsShiftAllowanceValueController?.value?.firstOrNull;
  set choiceChipsShiftAllowanceValue(String? val) =>
      choiceChipsShiftAllowanceValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsRestrictMAnagerBackdate widget.
  FormFieldController<List<String>>?
      choiceChipsRestrictMAnagerBackdateValueController;
  String? get choiceChipsRestrictMAnagerBackdateValue =>
      choiceChipsRestrictMAnagerBackdateValueController?.value?.firstOrNull;
  set choiceChipsRestrictMAnagerBackdateValue(String? val) =>
      choiceChipsRestrictMAnagerBackdateValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsRestrictHrBackdate widget.
  FormFieldController<List<String>>?
      choiceChipsRestrictHrBackdateValueController;
  String? get choiceChipsRestrictHrBackdateValue =>
      choiceChipsRestrictHrBackdateValueController?.value?.firstOrNull;
  set choiceChipsRestrictHrBackdateValue(String? val) =>
      choiceChipsRestrictHrBackdateValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsRestrictManagerFuture widget.
  FormFieldController<List<String>>?
      choiceChipsRestrictManagerFutureValueController;
  String? get choiceChipsRestrictManagerFutureValue =>
      choiceChipsRestrictManagerFutureValueController?.value?.firstOrNull;
  set choiceChipsRestrictManagerFutureValue(String? val) =>
      choiceChipsRestrictManagerFutureValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsRestrictHrFuture widget.
  FormFieldController<List<String>>? choiceChipsRestrictHrFutureValueController;
  String? get choiceChipsRestrictHrFutureValue =>
      choiceChipsRestrictHrFutureValueController?.value?.firstOrNull;
  set choiceChipsRestrictHrFutureValue(String? val) =>
      choiceChipsRestrictHrFutureValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsShiftBreakdownDeduction widget.
  FormFieldController<List<String>>?
      choiceChipsShiftBreakdownDeductionValueController;
  String? get choiceChipsShiftBreakdownDeductionValue =>
      choiceChipsShiftBreakdownDeductionValueController?.value?.firstOrNull;
  set choiceChipsShiftBreakdownDeductionValue(String? val) =>
      choiceChipsShiftBreakdownDeductionValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsDeductTimeBeforeShift widget.
  FormFieldController<List<String>>?
      choiceChipsDeductTimeBeforeShiftValueController;
  String? get choiceChipsDeductTimeBeforeShiftValue =>
      choiceChipsDeductTimeBeforeShiftValueController?.value?.firstOrNull;
  set choiceChipsDeductTimeBeforeShiftValue(String? val) =>
      choiceChipsDeductTimeBeforeShiftValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsRestrictWorkAftrCutoff widget.
  FormFieldController<List<String>>?
      choiceChipsRestrictWorkAftrCutoffValueController;
  String? get choiceChipsRestrictWorkAftrCutoffValue =>
      choiceChipsRestrictWorkAftrCutoffValueController?.value?.firstOrNull;
  set choiceChipsRestrictWorkAftrCutoffValue(String? val) =>
      choiceChipsRestrictWorkAftrCutoffValueController?.value =
          val != null ? [val] : [];
  // State field(s) for ChoiceChipsVisibleinWrkPlanRequest widget.
  FormFieldController<List<String>>?
      choiceChipsVisibleinWrkPlanRequestValueController;
  String? get choiceChipsVisibleinWrkPlanRequestValue =>
      choiceChipsVisibleinWrkPlanRequestValueController?.value?.firstOrNull;
  set choiceChipsVisibleinWrkPlanRequestValue(String? val) =>
      choiceChipsVisibleinWrkPlanRequestValueController?.value =
          val != null ? [val] : [];
  // State field(s) for RadioButtonWeeklyOffPolicy widget.
  FormFieldController<String>? radioButtonWeeklyOffPolicyValueController;
  // Stores action output result for [Backend Call - API (DeleteShiftPolicyWeeklySchedule)] action in IconButton widget.
  ApiCallResponse? apiResultuuk;
  // Stores action output result for [Backend Call - API (DeleteShiftPolicyWeeklyScheduleByPuid)] action in ButtonCancel widget.
  ApiCallResponse? apiResultwoh;
  // Stores action output result for [Backend Call - API (AddShiftPolicy)] action in ButtonAdd widget.
  ApiCallResponse? apiResultv9m;
  // Stores action output result for [Backend Call - API (UpdateShiftPolicy)] action in ButtonUpdate widget.
  ApiCallResponse? apiResultv9mShiftPolicyUpdateResponse;

  @override
  void initState(BuildContext context) {
    textFieldShiftCodeTextControllerValidator =
        _textFieldShiftCodeTextControllerValidator;
    textFieldShiftNameTextControllerValidator =
        _textFieldShiftNameTextControllerValidator;
    textFieldShiftStartTimeTextControllerValidator =
        _textFieldShiftStartTimeTextControllerValidator;
    textFieldFirstHalfTextControllerValidator =
        _textFieldFirstHalfTextControllerValidator;
    textFieldSecondHalfTextControllerValidator =
        _textFieldSecondHalfTextControllerValidator;
    textFieldCheckInAllowedBeforeTextControllerValidator =
        _textFieldCheckInAllowedBeforeTextControllerValidator;
    textFieldGraceTimeEarlyTextControllerValidator =
        _textFieldGraceTimeEarlyTextControllerValidator;
    textFieldGraceTimeLateTextControllerValidator =
        _textFieldGraceTimeLateTextControllerValidator;
    textFieldAbsenceHalfDayMinHrsTextControllerValidator =
        _textFieldAbsenceHalfDayMinHrsTextControllerValidator;
    textFieldAbsenceFullDayMinHrsTextControllerValidator =
        _textFieldAbsenceFullDayMinHrsTextControllerValidator;
    textFieldAbsenceHalfDayAbsentAftrTextControllerValidator =
        _textFieldAbsenceHalfDayAbsentAftrTextControllerValidator;
    textFieldAbsenceFullDayAbsentAftrTextControllerValidator =
        _textFieldAbsenceFullDayAbsentAftrTextControllerValidator;
    textFieldAbsenceSecondHalfAbsentIfCheckoutBeforeTextControllerValidator =
        _textFieldAbsenceSecondHalfAbsentIfCheckoutBeforeTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldShiftCodeFocusNode?.dispose();
    textFieldShiftCodeTextController?.dispose();

    textFieldShiftNameFocusNode?.dispose();
    textFieldShiftNameTextController?.dispose();

    textFieldShiftStartTimeFocusNode?.dispose();
    textFieldShiftStartTimeTextController?.dispose();

    textFieldFirstHalfFocusNode?.dispose();
    textFieldFirstHalfTextController?.dispose();

    textFieldSecondHalfFocusNode?.dispose();
    textFieldSecondHalfTextController?.dispose();

    textFieldCheckInAllowedBeforeFocusNode?.dispose();
    textFieldCheckInAllowedBeforeTextController?.dispose();

    textFieldGraceTimeEarlyFocusNode?.dispose();
    textFieldGraceTimeEarlyTextController?.dispose();

    textFieldGraceTimeLateFocusNode?.dispose();
    textFieldGraceTimeLateTextController?.dispose();

    textFieldAbsenceHalfDayMinHrsFocusNode?.dispose();
    textFieldAbsenceHalfDayMinHrsTextController?.dispose();

    textFieldAbsenceFullDayMinHrsFocusNode?.dispose();
    textFieldAbsenceFullDayMinHrsTextController?.dispose();

    textFieldAbsenceHalfDayAbsentAftrFocusNode?.dispose();
    textFieldAbsenceHalfDayAbsentAftrTextController?.dispose();

    textFieldAbsenceFullDayAbsentAftrFocusNode?.dispose();
    textFieldAbsenceFullDayAbsentAftrTextController?.dispose();

    textFieldAbsenceSecondHalfAbsentIfCheckoutBeforeFocusNode?.dispose();
    textFieldAbsenceSecondHalfAbsentIfCheckoutBeforeTextController?.dispose();
  }

  /// Additional helper methods.
  String? get radioButtonWeeklyOffPolicyValue =>
      radioButtonWeeklyOffPolicyValueController?.value;
}
