import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import '/settings_page/automation/work_flow/common_components_web_mobile/component_add_condition_type/component_add_condition_type_widget.dart';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import 'component_workflow_conditional_widget.dart'
    show ComponentWorkflowConditionalWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentWorkflowConditionalModel
    extends FlutterFlowModel<ComponentWorkflowConditionalWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for DropDownCondition widget.
  String? dropDownConditionValue;
  FormFieldController<String>? dropDownConditionValueController;
  // State field(s) for DropDownOperator widget.
  String? dropDownOperatorValue;
  FormFieldController<String>? dropDownOperatorValueController;
  // State field(s) for TextFieldValue widget.
  FocusNode? textFieldValueFocusNode;
  TextEditingController? textFieldValueTextController;
  String? Function(BuildContext, String?)?
      textFieldValueTextControllerValidator;
  String? _textFieldValueTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter value is required';
    }

    return null;
  }

  // State field(s) for DropDownRole widget.
  String? dropDownRoleValue;
  FormFieldController<String>? dropDownRoleValueController;
  // State field(s) for RadioButtonIntimation widget.
  FormFieldController<String>? radioButtonIntimationValueController;
  // State field(s) for TextFieldDueDay widget.
  FocusNode? textFieldDueDayFocusNode;
  TextEditingController? textFieldDueDayTextController;
  String? Function(BuildContext, String?)?
      textFieldDueDayTextControllerValidator;
  // State field(s) for TextFieldTat widget.
  FocusNode? textFieldTatFocusNode;
  TextEditingController? textFieldTatTextController;
  String? Function(BuildContext, String?)? textFieldTatTextControllerValidator;
  // Stores action output result for [Backend Call - API (AddConditionalWorkFlow)] action in Button widget.
  ApiCallResponse? apiResultbo8;

  /// Query cache managers for this widget.

  final _queryCacheConditionTypeDropdownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheConditionTypeDropdown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheConditionTypeDropdownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheConditionTypeDropdownCache() =>
      _queryCacheConditionTypeDropdownManager.clear();
  void clearQueryCacheConditionTypeDropdownCacheKey(String? uniqueKey) =>
      _queryCacheConditionTypeDropdownManager.clearRequest(uniqueKey);

  final _queryCacheRolesDropdownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheRolesDropdown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheRolesDropdownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheRolesDropdownCache() =>
      _queryCacheRolesDropdownManager.clear();
  void clearQueryCacheRolesDropdownCacheKey(String? uniqueKey) =>
      _queryCacheRolesDropdownManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    textFieldValueTextControllerValidator =
        _textFieldValueTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldValueFocusNode?.dispose();
    textFieldValueTextController?.dispose();

    textFieldDueDayFocusNode?.dispose();
    textFieldDueDayTextController?.dispose();

    textFieldTatFocusNode?.dispose();
    textFieldTatTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCacheConditionTypeDropdownCache();

    clearQueryCacheRolesDropdownCache();
  }

  /// Additional helper methods.
  String? get radioButtonIntimationValue =>
      radioButtonIntimationValueController?.value;
}
