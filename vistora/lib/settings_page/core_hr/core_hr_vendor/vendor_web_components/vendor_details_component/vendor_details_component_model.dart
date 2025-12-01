import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_page/core_hr/core_hr_organization/organization_common_components/country_location_components/settings_location_city_component/settings_location_city_component_widget.dart';
import '/settings_page/core_hr/core_hr_organization/organization_common_components/country_location_components/settings_location_country_component/settings_location_country_component_widget.dart';
import '/settings_page/core_hr/core_hr_organization/organization_common_components/country_location_components/settings_location_state_component/settings_location_state_component_widget.dart';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import 'vendor_details_component_widget.dart' show VendorDetailsComponentWidget;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class VendorDetailsComponentModel
    extends FlutterFlowModel<VendorDetailsComponentWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TxtFldVendorCode widget.
  FocusNode? txtFldVendorCodeFocusNode;
  TextEditingController? txtFldVendorCodeTextController;
  String? Function(BuildContext, String?)?
      txtFldVendorCodeTextControllerValidator;
  String? _txtFldVendorCodeTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for TxtFldCompanyName widget.
  FocusNode? txtFldCompanyNameFocusNode;
  TextEditingController? txtFldCompanyNameTextController;
  String? Function(BuildContext, String?)?
      txtFldCompanyNameTextControllerValidator;
  String? _txtFldCompanyNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for TxtFldVendorAddress widget.
  FocusNode? txtFldVendorAddressFocusNode;
  TextEditingController? txtFldVendorAddressTextController;
  String? Function(BuildContext, String?)?
      txtFldVendorAddressTextControllerValidator;
  String? _txtFldVendorAddressTextControllerValidator(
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
  // State field(s) for TxtFldPin widget.
  FocusNode? txtFldPinFocusNode;
  TextEditingController? txtFldPinTextController;
  String? Function(BuildContext, String?)? txtFldPinTextControllerValidator;
  // State field(s) for TxtFldGstin widget.
  FocusNode? txtFldGstinFocusNode;
  TextEditingController? txtFldGstinTextController;
  String? Function(BuildContext, String?)? txtFldGstinTextControllerValidator;
  // State field(s) for TxtFldPrimaryContactName widget.
  FocusNode? txtFldPrimaryContactNameFocusNode;
  TextEditingController? txtFldPrimaryContactNameTextController;
  String? Function(BuildContext, String?)?
      txtFldPrimaryContactNameTextControllerValidator;
  String? _txtFldPrimaryContactNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for TxtFldPrimaryMobileNo widget.
  FocusNode? txtFldPrimaryMobileNoFocusNode;
  TextEditingController? txtFldPrimaryMobileNoTextController;
  String? Function(BuildContext, String?)?
      txtFldPrimaryMobileNoTextControllerValidator;
  String? _txtFldPrimaryMobileNoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for TxtFldrimaryPhone widget.
  FocusNode? txtFldrimaryPhoneFocusNode;
  TextEditingController? txtFldrimaryPhoneTextController;
  String? Function(BuildContext, String?)?
      txtFldrimaryPhoneTextControllerValidator;
  // State field(s) for TxtFldrimaryEmailId widget.
  FocusNode? txtFldrimaryEmailIdFocusNode;
  TextEditingController? txtFldrimaryEmailIdTextController;
  String? Function(BuildContext, String?)?
      txtFldrimaryEmailIdTextControllerValidator;
  // State field(s) for TxtFldPrimaryContactFor widget.
  FocusNode? txtFldPrimaryContactForFocusNode;
  TextEditingController? txtFldPrimaryContactForTextController;
  String? Function(BuildContext, String?)?
      txtFldPrimaryContactForTextControllerValidator;
  // State field(s) for TxtFldSecondaryContactName widget.
  FocusNode? txtFldSecondaryContactNameFocusNode;
  TextEditingController? txtFldSecondaryContactNameTextController;
  String? Function(BuildContext, String?)?
      txtFldSecondaryContactNameTextControllerValidator;
  // State field(s) for TxtFldSecondaryMobilNo widget.
  FocusNode? txtFldSecondaryMobilNoFocusNode;
  TextEditingController? txtFldSecondaryMobilNoTextController;
  String? Function(BuildContext, String?)?
      txtFldSecondaryMobilNoTextControllerValidator;
  // State field(s) for TxtFldSecondaryPhoneNo widget.
  FocusNode? txtFldSecondaryPhoneNoFocusNode;
  TextEditingController? txtFldSecondaryPhoneNoTextController;
  String? Function(BuildContext, String?)?
      txtFldSecondaryPhoneNoTextControllerValidator;
  // State field(s) for TxtFldSecondaryEmailId widget.
  FocusNode? txtFldSecondaryEmailIdFocusNode;
  TextEditingController? txtFldSecondaryEmailIdTextController;
  String? Function(BuildContext, String?)?
      txtFldSecondaryEmailIdTextControllerValidator;
  // State field(s) for TxtFldSecondaryContactFor widget.
  FocusNode? txtFldSecondaryContactForFocusNode;
  TextEditingController? txtFldSecondaryContactForTextController;
  String? Function(BuildContext, String?)?
      txtFldSecondaryContactForTextControllerValidator;
  // Stores action output result for [Backend Call - API (AddVendor)] action in Button widget.
  ApiCallResponse? apiResultxl8;

  /// Query cache managers for this widget.

  final _queryCacheCountryDropDownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheCountryDropDown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheCountryDropDownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheCountryDropDownCache() =>
      _queryCacheCountryDropDownManager.clear();
  void clearQueryCacheCountryDropDownCacheKey(String? uniqueKey) =>
      _queryCacheCountryDropDownManager.clearRequest(uniqueKey);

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
    txtFldVendorCodeTextControllerValidator =
        _txtFldVendorCodeTextControllerValidator;
    txtFldCompanyNameTextControllerValidator =
        _txtFldCompanyNameTextControllerValidator;
    txtFldVendorAddressTextControllerValidator =
        _txtFldVendorAddressTextControllerValidator;
    txtFldPrimaryContactNameTextControllerValidator =
        _txtFldPrimaryContactNameTextControllerValidator;
    txtFldPrimaryMobileNoTextControllerValidator =
        _txtFldPrimaryMobileNoTextControllerValidator;
  }

  @override
  void dispose() {
    txtFldVendorCodeFocusNode?.dispose();
    txtFldVendorCodeTextController?.dispose();

    txtFldCompanyNameFocusNode?.dispose();
    txtFldCompanyNameTextController?.dispose();

    txtFldVendorAddressFocusNode?.dispose();
    txtFldVendorAddressTextController?.dispose();

    txtFldPinFocusNode?.dispose();
    txtFldPinTextController?.dispose();

    txtFldGstinFocusNode?.dispose();
    txtFldGstinTextController?.dispose();

    txtFldPrimaryContactNameFocusNode?.dispose();
    txtFldPrimaryContactNameTextController?.dispose();

    txtFldPrimaryMobileNoFocusNode?.dispose();
    txtFldPrimaryMobileNoTextController?.dispose();

    txtFldrimaryPhoneFocusNode?.dispose();
    txtFldrimaryPhoneTextController?.dispose();

    txtFldrimaryEmailIdFocusNode?.dispose();
    txtFldrimaryEmailIdTextController?.dispose();

    txtFldPrimaryContactForFocusNode?.dispose();
    txtFldPrimaryContactForTextController?.dispose();

    txtFldSecondaryContactNameFocusNode?.dispose();
    txtFldSecondaryContactNameTextController?.dispose();

    txtFldSecondaryMobilNoFocusNode?.dispose();
    txtFldSecondaryMobilNoTextController?.dispose();

    txtFldSecondaryPhoneNoFocusNode?.dispose();
    txtFldSecondaryPhoneNoTextController?.dispose();

    txtFldSecondaryEmailIdFocusNode?.dispose();
    txtFldSecondaryEmailIdTextController?.dispose();

    txtFldSecondaryContactForFocusNode?.dispose();
    txtFldSecondaryContactForTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCacheCountryDropDownCache();

    clearQueryCacheStateDropdownCache();

    clearQueryCacheCityDropdownCache();
  }
}
