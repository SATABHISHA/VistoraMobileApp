import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/upload_data.dart';
import '/settings_page/core_hr/core_hr_organization/organization_common_components/country_location_components/settings_location_city_component/settings_location_city_component_widget.dart';
import '/settings_page/core_hr/core_hr_organization/organization_common_components/country_location_components/settings_location_country_component/settings_location_country_component_widget.dart';
import '/settings_page/core_hr/core_hr_organization/organization_common_components/country_location_components/settings_location_state_component/settings_location_state_component_widget.dart';
import '/settings_page/core_hr/core_hr_organization/organization_common_components/settings_core_hr_add_industry_component/settings_core_hr_add_industry_component_widget.dart';
import '/settings_page/core_hr/core_hr_organization/organization_common_components/settings_core_hr_currency_component/settings_core_hr_currency_component_widget.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/request_manager.dart';

import 'settings_core_hr_company_component_widget.dart'
    show SettingsCoreHrCompanyComponentWidget;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SettingsCoreHrCompanyComponentModel
    extends FlutterFlowModel<SettingsCoreHrCompanyComponentWidget> {
  ///  Local state fields for this component.

  String? iconUrlPath;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  bool isDataUploading_uploadData = false;
  FFUploadedFile uploadedLocalFile_uploadData =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // State field(s) for TxtFldCompanyName widget.
  FocusNode? txtFldCompanyNameFocusNode;
  TextEditingController? txtFldCompanyNameTextController;
  String? Function(BuildContext, String?)?
      txtFldCompanyNameTextControllerValidator;
  // State field(s) for TxtFldRegisteredAddress widget.
  FocusNode? txtFldRegisteredAddressFocusNode;
  TextEditingController? txtFldRegisteredAddressTextController;
  String? Function(BuildContext, String?)?
      txtFldRegisteredAddressTextControllerValidator;
  // State field(s) for TxtFldPin widget.
  FocusNode? txtFldPinFocusNode;
  TextEditingController? txtFldPinTextController;
  String? Function(BuildContext, String?)? txtFldPinTextControllerValidator;
  // State field(s) for DropDownCountry widget.
  String? dropDownCountryValue;
  FormFieldController<String>? dropDownCountryValueController;
  // State field(s) for DropDownState widget.
  String? dropDownStateValue;
  FormFieldController<String>? dropDownStateValueController;
  // State field(s) for DropDownCity widget.
  String? dropDownCityValue;
  FormFieldController<String>? dropDownCityValueController;
  // State field(s) for TxtFldPhn widget.
  FocusNode? txtFldPhnFocusNode;
  TextEditingController? txtFldPhnTextController;
  String? Function(BuildContext, String?)? txtFldPhnTextControllerValidator;
  // State field(s) for TxtFldFax widget.
  FocusNode? txtFldFaxFocusNode;
  TextEditingController? txtFldFaxTextController;
  String? Function(BuildContext, String?)? txtFldFaxTextControllerValidator;
  // State field(s) for DropDownCurrency widget.
  String? dropDownCurrencyValue;
  FormFieldController<String>? dropDownCurrencyValueController;
  // State field(s) for TxtFldContactPerson widget.
  FocusNode? txtFldContactPersonFocusNode;
  TextEditingController? txtFldContactPersonTextController;
  String? Function(BuildContext, String?)?
      txtFldContactPersonTextControllerValidator;
  // State field(s) for DropDownIndustry widget.
  String? dropDownIndustryValue;
  FormFieldController<String>? dropDownIndustryValueController;
  // State field(s) for TxtFldSignatoryName widget.
  FocusNode? txtFldSignatoryNameFocusNode;
  TextEditingController? txtFldSignatoryNameTextController;
  String? Function(BuildContext, String?)?
      txtFldSignatoryNameTextControllerValidator;
  // State field(s) for TxtFldState widget.
  FocusNode? txtFldStateFocusNode;
  TextEditingController? txtFldStateTextController;
  String? Function(BuildContext, String?)? txtFldStateTextControllerValidator;
  // State field(s) for TxtFldGstIn widget.
  FocusNode? txtFldGstInFocusNode;
  TextEditingController? txtFldGstInTextController;
  String? Function(BuildContext, String?)? txtFldGstInTextControllerValidator;
  // State field(s) for TxtFldFcbUrl widget.
  FocusNode? txtFldFcbUrlFocusNode;
  TextEditingController? txtFldFcbUrlTextController;
  String? Function(BuildContext, String?)? txtFldFcbUrlTextControllerValidator;
  // State field(s) for TxtFldYoutubeUrl widget.
  FocusNode? txtFldYoutubeUrlFocusNode;
  TextEditingController? txtFldYoutubeUrlTextController;
  String? Function(BuildContext, String?)?
      txtFldYoutubeUrlTextControllerValidator;
  // State field(s) for TxtFldTwitterUrl widget.
  FocusNode? txtFldTwitterUrlFocusNode;
  TextEditingController? txtFldTwitterUrlTextController;
  String? Function(BuildContext, String?)?
      txtFldTwitterUrlTextControllerValidator;
  // State field(s) for TxtFldLinkedInUrl widget.
  FocusNode? txtFldLinkedInUrlFocusNode;
  TextEditingController? txtFldLinkedInUrlTextController;
  String? Function(BuildContext, String?)?
      txtFldLinkedInUrlTextControllerValidator;
  // State field(s) for TxtFldInstaUrl widget.
  FocusNode? txtFldInstaUrlFocusNode;
  TextEditingController? txtFldInstaUrlTextController;
  String? Function(BuildContext, String?)?
      txtFldInstaUrlTextControllerValidator;
  // Stores action output result for [Backend Call - API (RegisterCompanyDetails)] action in Button widget.
  ApiCallResponse? apiResult1h9;

  /// Query cache managers for this widget.

  final _quertCacheCountryDropDownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> quertCacheCountryDropDown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _quertCacheCountryDropDownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQuertCacheCountryDropDownCache() =>
      _quertCacheCountryDropDownManager.clear();
  void clearQuertCacheCountryDropDownCacheKey(String? uniqueKey) =>
      _quertCacheCountryDropDownManager.clearRequest(uniqueKey);

  final _queryCacheCurrencyManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheCurrency({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheCurrencyManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheCurrencyCache() => _queryCacheCurrencyManager.clear();
  void clearQueryCacheCurrencyCacheKey(String? uniqueKey) =>
      _queryCacheCurrencyManager.clearRequest(uniqueKey);

  final _queryCacheCityDropDownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheCityDropDown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheCityDropDownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheCityDropDownCache() =>
      _queryCacheCityDropDownManager.clear();
  void clearQueryCacheCityDropDownCacheKey(String? uniqueKey) =>
      _queryCacheCityDropDownManager.clearRequest(uniqueKey);

  final _queryCacheStateDropDownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheStateDropDown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheStateDropDownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheStateDropDownCache() =>
      _queryCacheStateDropDownManager.clear();
  void clearQueryCacheStateDropDownCacheKey(String? uniqueKey) =>
      _queryCacheStateDropDownManager.clearRequest(uniqueKey);

  final _queryCacheIndustryDropDownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheIndustryDropDown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheIndustryDropDownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheIndustryDropDownCache() =>
      _queryCacheIndustryDropDownManager.clear();
  void clearQueryCacheIndustryDropDownCacheKey(String? uniqueKey) =>
      _queryCacheIndustryDropDownManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    txtFldCompanyNameFocusNode?.dispose();
    txtFldCompanyNameTextController?.dispose();

    txtFldRegisteredAddressFocusNode?.dispose();
    txtFldRegisteredAddressTextController?.dispose();

    txtFldPinFocusNode?.dispose();
    txtFldPinTextController?.dispose();

    txtFldPhnFocusNode?.dispose();
    txtFldPhnTextController?.dispose();

    txtFldFaxFocusNode?.dispose();
    txtFldFaxTextController?.dispose();

    txtFldContactPersonFocusNode?.dispose();
    txtFldContactPersonTextController?.dispose();

    txtFldSignatoryNameFocusNode?.dispose();
    txtFldSignatoryNameTextController?.dispose();

    txtFldStateFocusNode?.dispose();
    txtFldStateTextController?.dispose();

    txtFldGstInFocusNode?.dispose();
    txtFldGstInTextController?.dispose();

    txtFldFcbUrlFocusNode?.dispose();
    txtFldFcbUrlTextController?.dispose();

    txtFldYoutubeUrlFocusNode?.dispose();
    txtFldYoutubeUrlTextController?.dispose();

    txtFldTwitterUrlFocusNode?.dispose();
    txtFldTwitterUrlTextController?.dispose();

    txtFldLinkedInUrlFocusNode?.dispose();
    txtFldLinkedInUrlTextController?.dispose();

    txtFldInstaUrlFocusNode?.dispose();
    txtFldInstaUrlTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearQuertCacheCountryDropDownCache();

    clearQueryCacheCurrencyCache();

    clearQueryCacheCityDropDownCache();

    clearQueryCacheStateDropDownCache();

    clearQueryCacheIndustryDropDownCache();
  }
}
