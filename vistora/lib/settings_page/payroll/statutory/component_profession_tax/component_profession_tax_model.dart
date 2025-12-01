import '/backend/api_requests/api_calls.dart';
import '/common_components/component_sucessful_parameterised/component_sucessful_parameterised_widget.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import 'component_profession_tax_widget.dart' show ComponentProfessionTaxWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentProfessionTaxModel
    extends FlutterFlowModel<ComponentProfessionTaxWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for DropDownCompany widget.
  String? dropDownCompanyValue;
  FormFieldController<String>? dropDownCompanyValueController;
  // State field(s) for DropDownState widget.
  String? dropDownStateValue;
  FormFieldController<String>? dropDownStateValueController;
  // State field(s) for TextFieldTaxAmount widget.
  FocusNode? textFieldTaxAmountFocusNode;
  TextEditingController? textFieldTaxAmountTextController;
  String? Function(BuildContext, String?)?
      textFieldTaxAmountTextControllerValidator;
  String? _textFieldTaxAmountTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Tax Amount is required';
    }

    return null;
  }

  // State field(s) for TextFieldMinIncome widget.
  FocusNode? textFieldMinIncomeFocusNode;
  TextEditingController? textFieldMinIncomeTextController;
  String? Function(BuildContext, String?)?
      textFieldMinIncomeTextControllerValidator;
  // State field(s) for TextFieldMaxIncome widget.
  FocusNode? textFieldMaxIncomeFocusNode;
  TextEditingController? textFieldMaxIncomeTextController;
  String? Function(BuildContext, String?)?
      textFieldMaxIncomeTextControllerValidator;
  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // State field(s) for TextFieldAboveIncome widget.
  FocusNode? textFieldAboveIncomeFocusNode;
  TextEditingController? textFieldAboveIncomeTextController;
  String? Function(BuildContext, String?)?
      textFieldAboveIncomeTextControllerValidator;
  // Stores action output result for [Backend Call - API (AddProfessionalTax)] action in Button widget.
  ApiCallResponse? apiResultvl9;
  // Stores action output result for [Backend Call - API (DeleteProfessionalTax)] action in IconButton widget.
  ApiCallResponse? apiResultDelete;

  /// Query cache managers for this widget.

  final _queryCacheProfessionTaxListManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheProfessionTaxList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheProfessionTaxListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheProfessionTaxListCache() =>
      _queryCacheProfessionTaxListManager.clear();
  void clearQueryCacheProfessionTaxListCacheKey(String? uniqueKey) =>
      _queryCacheProfessionTaxListManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    textFieldTaxAmountTextControllerValidator =
        _textFieldTaxAmountTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldTaxAmountFocusNode?.dispose();
    textFieldTaxAmountTextController?.dispose();

    textFieldMinIncomeFocusNode?.dispose();
    textFieldMinIncomeTextController?.dispose();

    textFieldMaxIncomeFocusNode?.dispose();
    textFieldMaxIncomeTextController?.dispose();

    textFieldAboveIncomeFocusNode?.dispose();
    textFieldAboveIncomeTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCacheProfessionTaxListCache();
  }
}
