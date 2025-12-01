import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import '/settings_page/core_hr/core_hr_employee/core_hr_employee_skill/skill_common_components/add_skill_component/add_skill_component_widget.dart';
import '/settings_page/core_hr/core_hr_employee/core_hr_employee_skill_proficiency/skill_proficiency_common_components/add_skill_proficiency_component/add_skill_proficiency_component_widget.dart';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import 'employee_skills_component_widget.dart'
    show EmployeeSkillsComponentWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EmployeeSkillsComponentModel
    extends FlutterFlowModel<EmployeeSkillsComponentWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for DropDownSkill widget.
  String? dropDownSkillValue;
  FormFieldController<String>? dropDownSkillValueController;
  // State field(s) for DropDownSkillProficiency widget.
  String? dropDownSkillProficiencyValue;
  FormFieldController<String>? dropDownSkillProficiencyValueController;
  // State field(s) for TextFieldDescription widget.
  FocusNode? textFieldDescriptionFocusNode;
  TextEditingController? textFieldDescriptionTextController;
  String? Function(BuildContext, String?)?
      textFieldDescriptionTextControllerValidator;
  // Stores action output result for [Backend Call - API (AddEmployeeSkills)] action in ButtonSubmitSkills widget.
  ApiCallResponse? apiResultkqu;

  /// Query cache managers for this widget.

  final _queryCacheEmployeeSkillDropDownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheEmployeeSkillDropDown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheEmployeeSkillDropDownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheEmployeeSkillDropDownCache() =>
      _queryCacheEmployeeSkillDropDownManager.clear();
  void clearQueryCacheEmployeeSkillDropDownCacheKey(String? uniqueKey) =>
      _queryCacheEmployeeSkillDropDownManager.clearRequest(uniqueKey);

  final _queryCacheSkillProficiencyDropdownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheSkillProficiencyDropdown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheSkillProficiencyDropdownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheSkillProficiencyDropdownCache() =>
      _queryCacheSkillProficiencyDropdownManager.clear();
  void clearQueryCacheSkillProficiencyDropdownCacheKey(String? uniqueKey) =>
      _queryCacheSkillProficiencyDropdownManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldDescriptionFocusNode?.dispose();
    textFieldDescriptionTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCacheEmployeeSkillDropDownCache();

    clearQueryCacheSkillProficiencyDropdownCache();
  }
}
