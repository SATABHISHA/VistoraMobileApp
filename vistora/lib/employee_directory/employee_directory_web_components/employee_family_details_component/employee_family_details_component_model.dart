import '/backend/api_requests/api_calls.dart';
import '/common_components/component_update_alert/component_update_alert_widget.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/common_components/successful_update_component/successful_update_component_widget.dart';
import '/employee_directory/employee_directory_web_components/employees_child_component/employees_child_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import 'employee_family_details_component_widget.dart'
    show EmployeeFamilyDetailsComponentWidget;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EmployeeFamilyDetailsComponentModel
    extends FlutterFlowModel<EmployeeFamilyDetailsComponentWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextFieldFatherName widget.
  FocusNode? textFieldFatherNameFocusNode;
  TextEditingController? textFieldFatherNameTextController;
  String? Function(BuildContext, String?)?
      textFieldFatherNameTextControllerValidator;
  // State field(s) for TextFieldFatherDob widget.
  FocusNode? textFieldFatherDobFocusNode;
  TextEditingController? textFieldFatherDobTextController;
  String? Function(BuildContext, String?)?
      textFieldFatherDobTextControllerValidator;
  DateTime? datePicked1;
  // State field(s) for TextFieldMotherName widget.
  FocusNode? textFieldMotherNameFocusNode;
  TextEditingController? textFieldMotherNameTextController;
  String? Function(BuildContext, String?)?
      textFieldMotherNameTextControllerValidator;
  // State field(s) for TextFieldMotherDob widget.
  FocusNode? textFieldMotherDobFocusNode;
  TextEditingController? textFieldMotherDobTextController;
  String? Function(BuildContext, String?)?
      textFieldMotherDobTextControllerValidator;
  DateTime? datePicked2;
  // State field(s) for DropDownMaritalStatus widget.
  String? dropDownMaritalStatusValue;
  FormFieldController<String>? dropDownMaritalStatusValueController;
  // State field(s) for TextFieldSpouseName widget.
  FocusNode? textFieldSpouseNameFocusNode;
  TextEditingController? textFieldSpouseNameTextController;
  String? Function(BuildContext, String?)?
      textFieldSpouseNameTextControllerValidator;
  // State field(s) for TextFieldSpouseDob widget.
  FocusNode? textFieldSpouseDobFocusNode;
  TextEditingController? textFieldSpouseDobTextController;
  String? Function(BuildContext, String?)?
      textFieldSpouseDobTextControllerValidator;
  DateTime? datePicked3;
  // State field(s) for TextFieldDateOfMarriage widget.
  FocusNode? textFieldDateOfMarriageFocusNode;
  TextEditingController? textFieldDateOfMarriageTextController;
  String? Function(BuildContext, String?)?
      textFieldDateOfMarriageTextControllerValidator;
  DateTime? datePicked4;
  // State field(s) for TextFieldDependentName widget.
  FocusNode? textFieldDependentNameFocusNode;
  TextEditingController? textFieldDependentNameTextController;
  String? Function(BuildContext, String?)?
      textFieldDependentNameTextControllerValidator;
  // State field(s) for DropDownDependentRelation widget.
  String? dropDownDependentRelationValue;
  FormFieldController<String>? dropDownDependentRelationValueController;
  // State field(s) for TextFieldDependentDob widget.
  FocusNode? textFieldDependentDobFocusNode;
  TextEditingController? textFieldDependentDobTextController;
  String? Function(BuildContext, String?)?
      textFieldDependentDobTextControllerValidator;
  DateTime? datePicked5;
  // State field(s) for DropDownDependentGender widget.
  String? dropDownDependentGenderValue;
  FormFieldController<String>? dropDownDependentGenderValueController;
  // State field(s) for TextFieldDependentRemarks widget.
  FocusNode? textFieldDependentRemarksFocusNode;
  TextEditingController? textFieldDependentRemarksTextController;
  String? Function(BuildContext, String?)?
      textFieldDependentRemarksTextControllerValidator;
  // Stores action output result for [Backend Call - API (AddEmployeeFamily)] action in ButtonAdd widget.
  ApiCallResponse? apiResultecw;
  // Stores action output result for [Backend Call - API (UpdateEmployeeFamily)] action in ButtonUpdate widget.
  ApiCallResponse? apiResulteoy;

  /// Query cache managers for this widget.

  final _queryCacheFecthFamilyDetailsManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheFecthFamilyDetails({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheFecthFamilyDetailsManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheFecthFamilyDetailsCache() =>
      _queryCacheFecthFamilyDetailsManager.clear();
  void clearQueryCacheFecthFamilyDetailsCacheKey(String? uniqueKey) =>
      _queryCacheFecthFamilyDetailsManager.clearRequest(uniqueKey);

  final _queryCacheCheckFamilyDetailsEnterdOrNotManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheCheckFamilyDetailsEnterdOrNot({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheCheckFamilyDetailsEnterdOrNotManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheCheckFamilyDetailsEnterdOrNotCache() =>
      _queryCacheCheckFamilyDetailsEnterdOrNotManager.clear();
  void clearQueryCacheCheckFamilyDetailsEnterdOrNotCacheKey(
          String? uniqueKey) =>
      _queryCacheCheckFamilyDetailsEnterdOrNotManager.clearRequest(uniqueKey);

  final _queryCacheDropDownRelationManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheDropDownRelation({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheDropDownRelationManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheDropDownRelationCache() =>
      _queryCacheDropDownRelationManager.clear();
  void clearQueryCacheDropDownRelationCacheKey(String? uniqueKey) =>
      _queryCacheDropDownRelationManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFatherNameFocusNode?.dispose();
    textFieldFatherNameTextController?.dispose();

    textFieldFatherDobFocusNode?.dispose();
    textFieldFatherDobTextController?.dispose();

    textFieldMotherNameFocusNode?.dispose();
    textFieldMotherNameTextController?.dispose();

    textFieldMotherDobFocusNode?.dispose();
    textFieldMotherDobTextController?.dispose();

    textFieldSpouseNameFocusNode?.dispose();
    textFieldSpouseNameTextController?.dispose();

    textFieldSpouseDobFocusNode?.dispose();
    textFieldSpouseDobTextController?.dispose();

    textFieldDateOfMarriageFocusNode?.dispose();
    textFieldDateOfMarriageTextController?.dispose();

    textFieldDependentNameFocusNode?.dispose();
    textFieldDependentNameTextController?.dispose();

    textFieldDependentDobFocusNode?.dispose();
    textFieldDependentDobTextController?.dispose();

    textFieldDependentRemarksFocusNode?.dispose();
    textFieldDependentRemarksTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCacheFecthFamilyDetailsCache();

    clearQueryCacheCheckFamilyDetailsEnterdOrNotCache();

    clearQueryCacheDropDownRelationCache();
  }
}
