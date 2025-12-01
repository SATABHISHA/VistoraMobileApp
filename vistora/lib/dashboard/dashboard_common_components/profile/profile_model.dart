import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/common_components/successful_update_component/successful_update_component_widget.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'profile_widget.dart' show ProfileWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ProfileModel extends FlutterFlowModel<ProfileWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for ChoiceChipsActiveYn widget.
  FormFieldController<List<String>>? choiceChipsActiveYnValueController;
  String? get choiceChipsActiveYnValue =>
      choiceChipsActiveYnValueController?.value?.firstOrNull;
  set choiceChipsActiveYnValue(String? val) =>
      choiceChipsActiveYnValueController?.value = val != null ? [val] : [];
  // State field(s) for ChoiceChipsAdminYn widget.
  FormFieldController<List<String>>? choiceChipsAdminYnValueController;
  String? get choiceChipsAdminYnValue =>
      choiceChipsAdminYnValueController?.value?.firstOrNull;
  set choiceChipsAdminYnValue(String? val) =>
      choiceChipsAdminYnValueController?.value = val != null ? [val] : [];
  // State field(s) for ChoiceChipsSupervisorYn widget.
  FormFieldController<List<String>>? choiceChipsSupervisorYnValueController;
  String? get choiceChipsSupervisorYnValue =>
      choiceChipsSupervisorYnValueController?.value?.firstOrNull;
  set choiceChipsSupervisorYnValue(String? val) =>
      choiceChipsSupervisorYnValueController?.value = val != null ? [val] : [];
  // Stores action output result for [Backend Call - API (UpdateUserProfile)] action in Button widget.
  ApiCallResponse? apiResultpw2;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();
  }
}
