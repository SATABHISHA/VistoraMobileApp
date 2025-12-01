import '/backend/api_requests/api_calls.dart';
import '/common_components/component_sucessful_parameterised/component_sucessful_parameterised_widget.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/employee_directory/dynamic_text_fields/component_custom_allowances_text_field/component_custom_allowances_text_field_widget.dart';
import '/employee_directory/dynamic_text_fields/component_custom_annual_allowances_text_field/component_custom_annual_allowances_text_field_widget.dart';
import '/employee_directory/dynamic_text_fields/component_custom_annual_deductions_text_field/component_custom_annual_deductions_text_field_widget.dart';
import '/employee_directory/dynamic_text_fields/component_custom_annual_gross_text_field/component_custom_annual_gross_text_field_widget.dart';
import '/employee_directory/dynamic_text_fields/component_custom_deductions_text_field/component_custom_deductions_text_field_widget.dart';
import '/employee_directory/dynamic_text_fields/component_custom_gross_text_field/component_custom_gross_text_field_widget.dart';
import '/employee_directory/employee_directory_web_components/component_salary_revision/component_salary_revision_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/request_manager.dart';

import 'component_employee_salary_new_structure_widget.dart'
    show ComponentEmployeeSalaryNewStructureWidget;
import 'dart:async';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentEmployeeSalaryNewStructureModel
    extends FlutterFlowModel<ComponentEmployeeSalaryNewStructureWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for DropDownYear widget.
  String? dropDownYearValue;
  FormFieldController<String>? dropDownYearValueController;
  bool apiRequestCompleted = false;
  String? apiRequestLastUniqueKey;
  // Stores action output result for [Backend Call - API (FetchEmployeeSalaryStructure)] action in DropDownYear widget.
  ApiCallResponse? apiResultEmployeeSalaryStructureByYear;
  // State field(s) for TextFieldSalaryRevisionMonth widget.
  FocusNode? textFieldSalaryRevisionMonthFocusNode;
  TextEditingController? textFieldSalaryRevisionMonthTextController;
  String? Function(BuildContext, String?)?
      textFieldSalaryRevisionMonthTextControllerValidator;
  String? _textFieldSalaryRevisionMonthTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  DateTime? datePicked1;
  // State field(s) for TextFieldArearWithEffectFrom widget.
  FocusNode? textFieldArearWithEffectFromFocusNode;
  TextEditingController? textFieldArearWithEffectFromTextController;
  String? Function(BuildContext, String?)?
      textFieldArearWithEffectFromTextControllerValidator;
  String? _textFieldArearWithEffectFromTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  DateTime? datePicked2;
  // State field(s) for DropDownPaygroup widget.
  String? dropDownPaygroupValue;
  FormFieldController<String>? dropDownPaygroupValueController;
  // State field(s) for TextFieldCtc widget.
  FocusNode? textFieldCtcFocusNode;
  TextEditingController? textFieldCtcTextController;
  String? Function(BuildContext, String?)? textFieldCtcTextControllerValidator;
  String? _textFieldCtcTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for TextFieldMonthlyBasic widget.
  FocusNode? textFieldMonthlyBasicFocusNode;
  TextEditingController? textFieldMonthlyBasicTextController;
  String? Function(BuildContext, String?)?
      textFieldMonthlyBasicTextControllerValidator;
  String? _textFieldMonthlyBasicTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for TextFieldPB widget.
  FocusNode? textFieldPBFocusNode;
  TextEditingController? textFieldPBTextController;
  String? Function(BuildContext, String?)? textFieldPBTextControllerValidator;
  // State field(s) for TextFieldLeavecashOnGross widget.
  FocusNode? textFieldLeavecashOnGrossFocusNode;
  TextEditingController? textFieldLeavecashOnGrossTextController;
  String? Function(BuildContext, String?)?
      textFieldLeavecashOnGrossTextControllerValidator;
  // Stores action output result for [Backend Call - API (FetchCompleteImprovedSalaryStructure)] action in ButtonGenerate widget.
  ApiCallResponse? apiResultCompelteImprovedSalaryStructure;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController7;
  String? Function(BuildContext, String?)? textController7Validator;
  // State field(s) for TextFieldAplb widget.
  FocusNode? textFieldAplbFocusNode;
  TextEditingController? textFieldAplbTextController;
  String? Function(BuildContext, String?)? textFieldAplbTextControllerValidator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController9;
  String? Function(BuildContext, String?)? textController9Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode3;
  TextEditingController? textController10;
  String? Function(BuildContext, String?)? textController10Validator;
  // Stores action output result for [Backend Call - API (GeneratePublicUid)] action in Button widget.
  ApiCallResponse? puidResponseResult;
  // Stores action output result for [Backend Call - API (AddUpdateEmployeeSalaryStructure)] action in Button widget.
  ApiCallResponse? employeeSalaryStructureresponseData;
  // Stores action output result for [Backend Call - API (FetchEmployeeSalaryStructure)] action in Button widget.
  ApiCallResponse? apiResultEmployeeSalaryStructureFromComponent;

  /// Query cache managers for this widget.

  final _queryCachePayGroupNameManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCachePayGroupName({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCachePayGroupNameManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCachePayGroupNameCache() =>
      _queryCachePayGroupNameManager.clear();
  void clearQueryCachePayGroupNameCacheKey(String? uniqueKey) =>
      _queryCachePayGroupNameManager.clearRequest(uniqueKey);

  final _queryCacheCtcComponentManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheCtcComponent({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheCtcComponentManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheCtcComponentCache() =>
      _queryCacheCtcComponentManager.clear();
  void clearQueryCacheCtcComponentCacheKey(String? uniqueKey) =>
      _queryCacheCtcComponentManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    textFieldSalaryRevisionMonthTextControllerValidator =
        _textFieldSalaryRevisionMonthTextControllerValidator;
    textFieldArearWithEffectFromTextControllerValidator =
        _textFieldArearWithEffectFromTextControllerValidator;
    textFieldCtcTextControllerValidator = _textFieldCtcTextControllerValidator;
    textFieldMonthlyBasicTextControllerValidator =
        _textFieldMonthlyBasicTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldSalaryRevisionMonthFocusNode?.dispose();
    textFieldSalaryRevisionMonthTextController?.dispose();

    textFieldArearWithEffectFromFocusNode?.dispose();
    textFieldArearWithEffectFromTextController?.dispose();

    textFieldCtcFocusNode?.dispose();
    textFieldCtcTextController?.dispose();

    textFieldMonthlyBasicFocusNode?.dispose();
    textFieldMonthlyBasicTextController?.dispose();

    textFieldPBFocusNode?.dispose();
    textFieldPBTextController?.dispose();

    textFieldLeavecashOnGrossFocusNode?.dispose();
    textFieldLeavecashOnGrossTextController?.dispose();

    textFieldFocusNode1?.dispose();
    textController7?.dispose();

    textFieldAplbFocusNode?.dispose();
    textFieldAplbTextController?.dispose();

    textFieldFocusNode2?.dispose();
    textController9?.dispose();

    textFieldFocusNode3?.dispose();
    textController10?.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCachePayGroupNameCache();

    clearQueryCacheCtcComponentCache();
  }

  /// Additional helper methods.
  Future waitForApiRequestCompleted({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = apiRequestCompleted;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
