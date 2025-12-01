import '/backend/api_requests/api_calls.dart';
import '/common_components/component_registration_successful/component_registration_successful_widget.dart';
import '/common_components/component_registration_unsucess/component_registration_unsucess_widget.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'vistora_registration_page_widget.dart'
    show VistoraRegistrationPageWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class VistoraRegistrationPageModel
    extends FlutterFlowModel<VistoraRegistrationPageWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for DropDownCorpId widget.
  String? dropDownCorpIdValue;
  FormFieldController<String>? dropDownCorpIdValueController;
  // Stores action output result for [Backend Call - API (FetchCompanyName)] action in DropDownCorpId widget.
  ApiCallResponse? apiResultnCompanyName;
  // State field(s) for DropDownCompanyName widget.
  String? dropDownCompanyNameValue;
  FormFieldController<String>? dropDownCompanyNameValueController;
  // Stores action output result for [Backend Call - API (FetchCorporateId)] action in DropDownCompanyName widget.
  ApiCallResponse? apiResultm1j;
  // State field(s) for TextFieldEmailAddress widget.
  FocusNode? textFieldEmailAddressFocusNode;
  TextEditingController? textFieldEmailAddressTextController;
  String? Function(BuildContext, String?)?
      textFieldEmailAddressTextControllerValidator;
  // State field(s) for TextFieldUserName widget.
  FocusNode? textFieldUserNameFocusNode;
  TextEditingController? textFieldUserNameTextController;
  String? Function(BuildContext, String?)?
      textFieldUserNameTextControllerValidator;
  // State field(s) for TextFieldPassword widget.
  FocusNode? textFieldPasswordFocusNode;
  TextEditingController? textFieldPasswordTextController;
  late bool textFieldPasswordVisibility;
  String? Function(BuildContext, String?)?
      textFieldPasswordTextControllerValidator;
  // State field(s) for TextFieldEmpCode widget.
  FocusNode? textFieldEmpCodeFocusNode;
  TextEditingController? textFieldEmpCodeTextController;
  String? Function(BuildContext, String?)?
      textFieldEmpCodeTextControllerValidator;
  // State field(s) for RadioButtonAdminPriviliges widget.
  FormFieldController<String>? radioButtonAdminPriviligesValueController;
  // State field(s) for RadioButtonSupervisor widget.
  FormFieldController<String>? radioButtonSupervisorValueController;
  // Stores action output result for [Backend Call - API (RegisterUser)] action in ButtonRegister widget.
  ApiCallResponse? apiResult4gv;

  /// Query cache managers for this widget.

  final _queryCacheCorporateDropdownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheCorporateDropdown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheCorporateDropdownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheCorporateDropdownCache() =>
      _queryCacheCorporateDropdownManager.clear();
  void clearQueryCacheCorporateDropdownCacheKey(String? uniqueKey) =>
      _queryCacheCorporateDropdownManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    textFieldPasswordVisibility = false;
  }

  @override
  void dispose() {
    textFieldEmailAddressFocusNode?.dispose();
    textFieldEmailAddressTextController?.dispose();

    textFieldUserNameFocusNode?.dispose();
    textFieldUserNameTextController?.dispose();

    textFieldPasswordFocusNode?.dispose();
    textFieldPasswordTextController?.dispose();

    textFieldEmpCodeFocusNode?.dispose();
    textFieldEmpCodeTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCacheCorporateDropdownCache();
  }

  /// Additional helper methods.
  String? get radioButtonAdminPriviligesValue =>
      radioButtonAdminPriviligesValueController?.value;
  String? get radioButtonSupervisorValue =>
      radioButtonSupervisorValueController?.value;
}
