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
import 'leave_type_widget.dart' show LeaveTypeWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class LeaveTypeModel extends FlutterFlowModel<LeaveTypeWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextFieldLeaveCode widget.
  FocusNode? textFieldLeaveCodeFocusNode;
  TextEditingController? textFieldLeaveCodeTextController;
  String? Function(BuildContext, String?)?
      textFieldLeaveCodeTextControllerValidator;
  String? _textFieldLeaveCodeTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter leave code is required';
    }

    return null;
  }

  // State field(s) for TextFieldLeaveName widget.
  FocusNode? textFieldLeaveNameFocusNode;
  TextEditingController? textFieldLeaveNameTextController;
  String? Function(BuildContext, String?)?
      textFieldLeaveNameTextControllerValidator;
  String? _textFieldLeaveNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter leave name is required';
    }

    return null;
  }

  // State field(s) for DropDownCycleStartMonth widget.
  String? dropDownCycleStartMonthValue;
  FormFieldController<String>? dropDownCycleStartMonthValueController;
  // State field(s) for DropDownCycleEndMonth widget.
  String? dropDownCycleEndMonthValue;
  FormFieldController<String>? dropDownCycleEndMonthValueController;
  // State field(s) for DropDownCreditedLeaveType widget.
  String? dropDownCreditedLeaveTypeValue;
  FormFieldController<String>? dropDownCreditedLeaveTypeValueController;
  // State field(s) for TextFieldLimitDays widget.
  FocusNode? textFieldLimitDaysFocusNode;
  TextEditingController? textFieldLimitDaysTextController;
  String? Function(BuildContext, String?)?
      textFieldLimitDaysTextControllerValidator;
  String? _textFieldLimitDaysTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter limit is required';
    }

    return null;
  }

  // State field(s) for ChoiceChipsLeaveType widget.
  FormFieldController<List<String>>? choiceChipsLeaveTypeValueController;
  String? get choiceChipsLeaveTypeValue =>
      choiceChipsLeaveTypeValueController?.value?.firstOrNull;
  set choiceChipsLeaveTypeValue(String? val) =>
      choiceChipsLeaveTypeValueController?.value = val != null ? [val] : [];
  // State field(s) for ChoiceChipsEnchashment widget.
  FormFieldController<List<String>>? choiceChipsEnchashmentValueController;
  String? get choiceChipsEnchashmentValue =>
      choiceChipsEnchashmentValueController?.value?.firstOrNull;
  set choiceChipsEnchashmentValue(String? val) =>
      choiceChipsEnchashmentValueController?.value = val != null ? [val] : [];
  // Stores action output result for [Backend Call - API (UpdateLeaveTypeBasicConfiguration)] action in Button widget.
  ApiCallResponse? apiResultjn0;
  // Stores action output result for [Backend Call - API (GeneratePublicUid)] action in Button widget.
  ApiCallResponse? publicUidResult;
  // Stores action output result for [Validate Form] action in Button widget.
  bool? formValidation;
  // Stores action output result for [Backend Call - API (AddLeaveTypeBasicConfiguration)] action in Button widget.
  ApiCallResponse? apiLeaveTypeBasicCnfgResult;

  @override
  void initState(BuildContext context) {
    textFieldLeaveCodeTextControllerValidator =
        _textFieldLeaveCodeTextControllerValidator;
    textFieldLeaveNameTextControllerValidator =
        _textFieldLeaveNameTextControllerValidator;
    textFieldLimitDaysTextControllerValidator =
        _textFieldLimitDaysTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldLeaveCodeFocusNode?.dispose();
    textFieldLeaveCodeTextController?.dispose();

    textFieldLeaveNameFocusNode?.dispose();
    textFieldLeaveNameTextController?.dispose();

    textFieldLimitDaysFocusNode?.dispose();
    textFieldLimitDaysTextController?.dispose();
  }
}
