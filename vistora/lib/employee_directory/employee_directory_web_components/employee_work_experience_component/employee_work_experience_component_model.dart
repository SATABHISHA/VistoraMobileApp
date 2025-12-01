import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/settings_components/component_successful_notification/component_successful_notification_widget.dart';
import 'dart:ui';
import 'employee_work_experience_component_widget.dart'
    show EmployeeWorkExperienceComponentWidget;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EmployeeWorkExperienceComponentModel
    extends FlutterFlowModel<EmployeeWorkExperienceComponentWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextFieldDesignation widget.
  FocusNode? textFieldDesignationFocusNode;
  TextEditingController? textFieldDesignationTextController;
  String? Function(BuildContext, String?)?
      textFieldDesignationTextControllerValidator;
  String? _textFieldDesignationTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for TextFieldCompanyName widget.
  FocusNode? textFieldCompanyNameFocusNode;
  TextEditingController? textFieldCompanyNameTextController;
  String? Function(BuildContext, String?)?
      textFieldCompanyNameTextControllerValidator;
  String? _textFieldCompanyNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for TextFieldFromDate widget.
  FocusNode? textFieldFromDateFocusNode;
  TextEditingController? textFieldFromDateTextController;
  String? Function(BuildContext, String?)?
      textFieldFromDateTextControllerValidator;
  String? _textFieldFromDateTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'dd/mm/yyyy is required';
    }

    return null;
  }

  DateTime? datePicked1;
  // State field(s) for TextFieldToDate widget.
  FocusNode? textFieldToDateFocusNode;
  TextEditingController? textFieldToDateTextController;
  String? Function(BuildContext, String?)?
      textFieldToDateTextControllerValidator;
  String? _textFieldToDateTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'dd/mm/yyyy is required';
    }

    return null;
  }

  DateTime? datePicked2;
  // State field(s) for TextFieldDescription widget.
  FocusNode? textFieldDescriptionFocusNode;
  TextEditingController? textFieldDescriptionTextController;
  String? Function(BuildContext, String?)?
      textFieldDescriptionTextControllerValidator;
  // Stores action output result for [Validate Form] action in Button widget.
  bool? validateWrkExpResultForm;
  // Stores action output result for [Backend Call - API (AddEmployeeWorkExperience)] action in Button widget.
  ApiCallResponse? apiResult7za;

  @override
  void initState(BuildContext context) {
    textFieldDesignationTextControllerValidator =
        _textFieldDesignationTextControllerValidator;
    textFieldCompanyNameTextControllerValidator =
        _textFieldCompanyNameTextControllerValidator;
    textFieldFromDateTextControllerValidator =
        _textFieldFromDateTextControllerValidator;
    textFieldToDateTextControllerValidator =
        _textFieldToDateTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldDesignationFocusNode?.dispose();
    textFieldDesignationTextController?.dispose();

    textFieldCompanyNameFocusNode?.dispose();
    textFieldCompanyNameTextController?.dispose();

    textFieldFromDateFocusNode?.dispose();
    textFieldFromDateTextController?.dispose();

    textFieldToDateFocusNode?.dispose();
    textFieldToDateTextController?.dispose();

    textFieldDescriptionFocusNode?.dispose();
    textFieldDescriptionTextController?.dispose();
  }
}
