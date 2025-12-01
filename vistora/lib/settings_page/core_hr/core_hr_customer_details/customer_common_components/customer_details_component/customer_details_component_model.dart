import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/common_components/successful_update_component/successful_update_component_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_page/core_hr/core_hr_organization/organization_common_components/country_location_components/settings_location_city_component/settings_location_city_component_widget.dart';
import '/settings_page/core_hr/core_hr_organization/organization_common_components/country_location_components/settings_location_country_component/settings_location_country_component_widget.dart';
import '/settings_page/core_hr/core_hr_organization/organization_common_components/country_location_components/settings_location_state_component/settings_location_state_component_widget.dart';
import 'dart:math';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import 'customer_details_component_widget.dart'
    show CustomerDetailsComponentWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CustomerDetailsComponentModel
    extends FlutterFlowModel<CustomerDetailsComponentWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextFieldCustName widget.
  FocusNode? textFieldCustNameFocusNode;
  TextEditingController? textFieldCustNameTextController;
  String? Function(BuildContext, String?)?
      textFieldCustNameTextControllerValidator;
  String? _textFieldCustNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for TextFieldCustCode widget.
  FocusNode? textFieldCustCodeFocusNode;
  TextEditingController? textFieldCustCodeTextController;
  String? Function(BuildContext, String?)?
      textFieldCustCodeTextControllerValidator;
  String? _textFieldCustCodeTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for TextFieldContactName widget.
  FocusNode? textFieldContactNameFocusNode;
  TextEditingController? textFieldContactNameTextController;
  String? Function(BuildContext, String?)?
      textFieldContactNameTextControllerValidator;
  String? _textFieldContactNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for TextFieldEmailId widget.
  FocusNode? textFieldEmailIdFocusNode;
  TextEditingController? textFieldEmailIdTextController;
  String? Function(BuildContext, String?)?
      textFieldEmailIdTextControllerValidator;
  String? _textFieldEmailIdTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for TextFieldPhnNumber widget.
  FocusNode? textFieldPhnNumberFocusNode;
  TextEditingController? textFieldPhnNumberTextController;
  String? Function(BuildContext, String?)?
      textFieldPhnNumberTextControllerValidator;
  String? _textFieldPhnNumberTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for TextFieldContactAddress widget.
  FocusNode? textFieldContactAddressFocusNode;
  TextEditingController? textFieldContactAddressTextController;
  String? Function(BuildContext, String?)?
      textFieldContactAddressTextControllerValidator;
  String? _textFieldContactAddressTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for DropDownCountry widget.
  String? dropDownCountryValue;
  FormFieldController<String>? dropDownCountryValueController;
  // State field(s) for DropDownState widget.
  String? dropDownStateValue;
  FormFieldController<String>? dropDownStateValueController;
  // State field(s) for DropDownCity widget.
  String? dropDownCityValue;
  FormFieldController<String>? dropDownCityValueController;
  // State field(s) for TextFieldPin widget.
  FocusNode? textFieldPinFocusNode;
  TextEditingController? textFieldPinTextController;
  String? Function(BuildContext, String?)? textFieldPinTextControllerValidator;
  String? _textFieldPinTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (AddCustomer)] action in Button widget.
  ApiCallResponse? apiResultmjk;
  // Stores action output result for [Backend Call - API (UpdateCustomer)] action in Button widget.
  ApiCallResponse? apiResultzcu;

  /// Query cache managers for this widget.

  final _queryCacheCountryDropdownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheCountryDropdown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheCountryDropdownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheCountryDropdownCache() =>
      _queryCacheCountryDropdownManager.clear();
  void clearQueryCacheCountryDropdownCacheKey(String? uniqueKey) =>
      _queryCacheCountryDropdownManager.clearRequest(uniqueKey);

  final _queryCacheStateDropdownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheStateDropdown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheStateDropdownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheStateDropdownCache() =>
      _queryCacheStateDropdownManager.clear();
  void clearQueryCacheStateDropdownCacheKey(String? uniqueKey) =>
      _queryCacheStateDropdownManager.clearRequest(uniqueKey);

  final _queryCacheCityDropdownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheCityDropdown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheCityDropdownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheCityDropdownCache() =>
      _queryCacheCityDropdownManager.clear();
  void clearQueryCacheCityDropdownCacheKey(String? uniqueKey) =>
      _queryCacheCityDropdownManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    textFieldCustNameTextControllerValidator =
        _textFieldCustNameTextControllerValidator;
    textFieldCustCodeTextControllerValidator =
        _textFieldCustCodeTextControllerValidator;
    textFieldContactNameTextControllerValidator =
        _textFieldContactNameTextControllerValidator;
    textFieldEmailIdTextControllerValidator =
        _textFieldEmailIdTextControllerValidator;
    textFieldPhnNumberTextControllerValidator =
        _textFieldPhnNumberTextControllerValidator;
    textFieldContactAddressTextControllerValidator =
        _textFieldContactAddressTextControllerValidator;
    textFieldPinTextControllerValidator = _textFieldPinTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldCustNameFocusNode?.dispose();
    textFieldCustNameTextController?.dispose();

    textFieldCustCodeFocusNode?.dispose();
    textFieldCustCodeTextController?.dispose();

    textFieldContactNameFocusNode?.dispose();
    textFieldContactNameTextController?.dispose();

    textFieldEmailIdFocusNode?.dispose();
    textFieldEmailIdTextController?.dispose();

    textFieldPhnNumberFocusNode?.dispose();
    textFieldPhnNumberTextController?.dispose();

    textFieldContactAddressFocusNode?.dispose();
    textFieldContactAddressTextController?.dispose();

    textFieldPinFocusNode?.dispose();
    textFieldPinTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCacheCountryDropdownCache();

    clearQueryCacheStateDropdownCache();

    clearQueryCacheCityDropdownCache();
  }
}
