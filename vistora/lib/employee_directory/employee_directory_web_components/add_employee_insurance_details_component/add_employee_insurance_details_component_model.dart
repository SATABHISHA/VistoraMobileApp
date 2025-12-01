import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import 'add_employee_insurance_details_component_widget.dart'
    show AddEmployeeInsuranceDetailsComponentWidget;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AddEmployeeInsuranceDetailsComponentModel
    extends FlutterFlowModel<AddEmployeeInsuranceDetailsComponentWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextFieldName widget.
  FocusNode? textFieldNameFocusNode;
  TextEditingController? textFieldNameTextController;
  String? Function(BuildContext, String?)? textFieldNameTextControllerValidator;
  // State field(s) for DropDownRelationship widget.
  String? dropDownRelationshipValue;
  FormFieldController<String>? dropDownRelationshipValueController;
  // State field(s) for TextFieldDOB widget.
  FocusNode? textFieldDOBFocusNode;
  TextEditingController? textFieldDOBTextController;
  String? Function(BuildContext, String?)? textFieldDOBTextControllerValidator;
  DateTime? datePicked1;
  // State field(s) for DropDownGender widget.
  String? dropDownGenderValue;
  FormFieldController<String>? dropDownGenderValueController;
  // State field(s) for TextFieldPolicyNumber widget.
  FocusNode? textFieldPolicyNumberFocusNode;
  TextEditingController? textFieldPolicyNumberTextController;
  String? Function(BuildContext, String?)?
      textFieldPolicyNumberTextControllerValidator;
  // State field(s) for DropDownInsuranceType widget.
  String? dropDownInsuranceTypeValue;
  FormFieldController<String>? dropDownInsuranceTypeValueController;
  // State field(s) for TextFieldAssuredSum widget.
  FocusNode? textFieldAssuredSumFocusNode;
  TextEditingController? textFieldAssuredSumTextController;
  String? Function(BuildContext, String?)?
      textFieldAssuredSumTextControllerValidator;
  // State field(s) for TextFieldPremium widget.
  FocusNode? textFieldPremiumFocusNode;
  TextEditingController? textFieldPremiumTextController;
  String? Function(BuildContext, String?)?
      textFieldPremiumTextControllerValidator;
  // State field(s) for TextFieldIssueDate widget.
  FocusNode? textFieldIssueDateFocusNode;
  TextEditingController? textFieldIssueDateTextController;
  String? Function(BuildContext, String?)?
      textFieldIssueDateTextControllerValidator;
  DateTime? datePicked2;
  // State field(s) for TextFieldValidUpto widget.
  FocusNode? textFieldValidUptoFocusNode;
  TextEditingController? textFieldValidUptoTextController;
  String? Function(BuildContext, String?)?
      textFieldValidUptoTextControllerValidator;
  DateTime? datePicked3;
  // Stores action output result for [Backend Call - API (AddEmployeeInsurancePolicy)] action in Button widget.
  ApiCallResponse? apiResulttlp;

  /// Query cache managers for this widget.

  final _queryCacheEmployeeInsuranceRelationDropDownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheEmployeeInsuranceRelationDropDown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheEmployeeInsuranceRelationDropDownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheEmployeeInsuranceRelationDropDownCache() =>
      _queryCacheEmployeeInsuranceRelationDropDownManager.clear();
  void clearQueryCacheEmployeeInsuranceRelationDropDownCacheKey(
          String? uniqueKey) =>
      _queryCacheEmployeeInsuranceRelationDropDownManager
          .clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldNameFocusNode?.dispose();
    textFieldNameTextController?.dispose();

    textFieldDOBFocusNode?.dispose();
    textFieldDOBTextController?.dispose();

    textFieldPolicyNumberFocusNode?.dispose();
    textFieldPolicyNumberTextController?.dispose();

    textFieldAssuredSumFocusNode?.dispose();
    textFieldAssuredSumTextController?.dispose();

    textFieldPremiumFocusNode?.dispose();
    textFieldPremiumTextController?.dispose();

    textFieldIssueDateFocusNode?.dispose();
    textFieldIssueDateTextController?.dispose();

    textFieldValidUptoFocusNode?.dispose();
    textFieldValidUptoTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCacheEmployeeInsuranceRelationDropDownCache();
  }
}
