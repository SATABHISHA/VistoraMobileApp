import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/employee_directory/dynamic_text_fields/component_custom_allowances_text_field/component_custom_allowances_text_field_widget.dart';
import '/employee_directory/dynamic_text_fields/component_custom_deductions_text_field/component_custom_deductions_text_field_widget.dart';
import '/employee_directory/dynamic_text_fields/component_custom_gross_text_field/component_custom_gross_text_field_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/request_manager.dart';

import 'component_employee_salary_widget.dart'
    show ComponentEmployeeSalaryWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentEmployeeSalaryModel
    extends FlutterFlowModel<ComponentEmployeeSalaryWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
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

  // State field(s) for TextFieldCtcYearly widget.
  FocusNode? textFieldCtcYearlyFocusNode;
  TextEditingController? textFieldCtcYearlyTextController;
  String? Function(BuildContext, String?)?
      textFieldCtcYearlyTextControllerValidator;
  String? _textFieldCtcYearlyTextControllerValidator(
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

  // State field(s) for TextFieldLeavecashOnGross widget.
  FocusNode? textFieldLeavecashOnGrossFocusNode;
  TextEditingController? textFieldLeavecashOnGrossTextController;
  String? Function(BuildContext, String?)?
      textFieldLeavecashOnGrossTextControllerValidator;
  // State field(s) for TextFieldPB widget.
  FocusNode? textFieldPBFocusNode;
  TextEditingController? textFieldPBTextController;
  String? Function(BuildContext, String?)? textFieldPBTextControllerValidator;
  // Stores action output result for [Backend Call - API (FetchEmployeeGross)] action in ButtonGenerate widget.
  ApiCallResponse? apiResultGross;
  // Stores action output result for [Backend Call - API (FetchOtherBenefitsAllowances)] action in ButtonGenerate widget.
  ApiCallResponse? apiResultOtherBenifitsAndAllowances;
  // Stores action output result for [Backend Call - API (FetchSalaryDeductions)] action in ButtonGenerate widget.
  ApiCallResponse? apiResultSalaryDeductions;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController8;
  String? Function(BuildContext, String?)? textController8Validator;
  // State field(s) for TextFieldAplb widget.
  FocusNode? textFieldAplbFocusNode;
  TextEditingController? textFieldAplbTextController;
  String? Function(BuildContext, String?)? textFieldAplbTextControllerValidator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController10;
  String? Function(BuildContext, String?)? textController10Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode3;
  TextEditingController? textController11;
  String? Function(BuildContext, String?)? textController11Validator;
  // Stores action output result for [Backend Call - API (GeneratePublicUid)] action in Button widget.
  ApiCallResponse? puidResponseResult;
  // Stores action output result for [Backend Call - API (AddUpdateEmployeeSalaryStructure)] action in Button widget.
  ApiCallResponse? employeeSalaryStructureresponseData;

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

  @override
  void initState(BuildContext context) {
    textFieldSalaryRevisionMonthTextControllerValidator =
        _textFieldSalaryRevisionMonthTextControllerValidator;
    textFieldArearWithEffectFromTextControllerValidator =
        _textFieldArearWithEffectFromTextControllerValidator;
    textFieldCtcTextControllerValidator = _textFieldCtcTextControllerValidator;
    textFieldCtcYearlyTextControllerValidator =
        _textFieldCtcYearlyTextControllerValidator;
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

    textFieldCtcYearlyFocusNode?.dispose();
    textFieldCtcYearlyTextController?.dispose();

    textFieldMonthlyBasicFocusNode?.dispose();
    textFieldMonthlyBasicTextController?.dispose();

    textFieldLeavecashOnGrossFocusNode?.dispose();
    textFieldLeavecashOnGrossTextController?.dispose();

    textFieldPBFocusNode?.dispose();
    textFieldPBTextController?.dispose();

    textFieldFocusNode1?.dispose();
    textController8?.dispose();

    textFieldAplbFocusNode?.dispose();
    textFieldAplbTextController?.dispose();

    textFieldFocusNode2?.dispose();
    textController10?.dispose();

    textFieldFocusNode3?.dispose();
    textController11?.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCachePayGroupNameCache();
  }
}
