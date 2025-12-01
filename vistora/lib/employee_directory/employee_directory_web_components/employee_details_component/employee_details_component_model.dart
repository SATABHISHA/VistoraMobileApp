import '/backend/api_requests/api_calls.dart';
import '/common_components/component_update_alert/component_update_alert_widget.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/common_components/successful_update_component/successful_update_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_relation/component_relation_widget.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import 'employee_details_component_widget.dart'
    show EmployeeDetailsComponentWidget;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EmployeeDetailsComponentModel
    extends FlutterFlowModel<EmployeeDetailsComponentWidget> {
  ///  Local state fields for this component.

  int isEmployeeDetailsSubmitted = 0;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for DropDownPrefix widget.
  String? dropDownPrefixValue;
  FormFieldController<String>? dropDownPrefixValueController;
  // State field(s) for TextFieldFirstName widget.
  FocusNode? textFieldFirstNameFocusNode;
  TextEditingController? textFieldFirstNameTextController;
  String? Function(BuildContext, String?)?
      textFieldFirstNameTextControllerValidator;
  String? _textFieldFirstNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for TextFieldMiddleName widget.
  FocusNode? textFieldMiddleNameFocusNode;
  TextEditingController? textFieldMiddleNameTextController;
  String? Function(BuildContext, String?)?
      textFieldMiddleNameTextControllerValidator;
  // State field(s) for TextFieldLastName widget.
  FocusNode? textFieldLastNameFocusNode;
  TextEditingController? textFieldLastNameTextController;
  String? Function(BuildContext, String?)?
      textFieldLastNameTextControllerValidator;
  String? _textFieldLastNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for DropDownMaritalStatus widget.
  String? dropDownMaritalStatusValue;
  FormFieldController<String>? dropDownMaritalStatusValueController;
  // State field(s) for TextFieldDateOfBirth widget.
  FocusNode? textFieldDateOfBirthFocusNode;
  TextEditingController? textFieldDateOfBirthTextController;
  String? Function(BuildContext, String?)?
      textFieldDateOfBirthTextControllerValidator;
  String? _textFieldDateOfBirthTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'dd/MM/yyyy is required';
    }

    return null;
  }

  DateTime? datePicked1;
  // State field(s) for DropDownGender widget.
  String? dropDownGenderValue;
  FormFieldController<String>? dropDownGenderValueController;
  // State field(s) for DropDownBloodGroup widget.
  String? dropDownBloodGroupValue;
  FormFieldController<String>? dropDownBloodGroupValueController;
  // State field(s) for TextFieldNationality widget.
  FocusNode? textFieldNationalityFocusNode;
  TextEditingController? textFieldNationalityTextController;
  String? Function(BuildContext, String?)?
      textFieldNationalityTextControllerValidator;
  String? _textFieldNationalityTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for TextFieldWorkEmail widget.
  FocusNode? textFieldWorkEmailFocusNode;
  TextEditingController? textFieldWorkEmailTextController;
  String? Function(BuildContext, String?)?
      textFieldWorkEmailTextControllerValidator;
  String? _textFieldWorkEmailTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for TextFieldMobileNumber widget.
  FocusNode? textFieldMobileNumberFocusNode;
  TextEditingController? textFieldMobileNumberTextController;
  String? Function(BuildContext, String?)?
      textFieldMobileNumberTextControllerValidator;
  String? _textFieldMobileNumberTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for DropDownSkillType widget.
  String? dropDownSkillTypeValue;
  FormFieldController<String>? dropDownSkillTypeValueController;
  // State field(s) for TextFieldPanNumber widget.
  FocusNode? textFieldPanNumberFocusNode;
  TextEditingController? textFieldPanNumberTextController;
  String? Function(BuildContext, String?)?
      textFieldPanNumberTextControllerValidator;
  String? _textFieldPanNumberTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for TextFieldAdhaarNo widget.
  FocusNode? textFieldAdhaarNoFocusNode;
  TextEditingController? textFieldAdhaarNoTextController;
  String? Function(BuildContext, String?)?
      textFieldAdhaarNoTextControllerValidator;
  String? _textFieldAdhaarNoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for TextFieldPassportNo widget.
  FocusNode? textFieldPassportNoFocusNode;
  TextEditingController? textFieldPassportNoTextController;
  String? Function(BuildContext, String?)?
      textFieldPassportNoTextControllerValidator;
  String? _textFieldPassportNoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for TextFieldPassportExpDate widget.
  FocusNode? textFieldPassportExpDateFocusNode;
  TextEditingController? textFieldPassportExpDateTextController;
  String? Function(BuildContext, String?)?
      textFieldPassportExpDateTextControllerValidator;
  String? _textFieldPassportExpDateTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  DateTime? datePicked2;
  // State field(s) for TextFieldPersonalEmail widget.
  FocusNode? textFieldPersonalEmailFocusNode;
  TextEditingController? textFieldPersonalEmailTextController;
  String? Function(BuildContext, String?)?
      textFieldPersonalEmailTextControllerValidator;
  String? _textFieldPersonalEmailTextControllerValidator(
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

  // State field(s) for TextFieldContactNo widget.
  FocusNode? textFieldContactNoFocusNode;
  TextEditingController? textFieldContactNoTextController;
  String? Function(BuildContext, String?)?
      textFieldContactNoTextControllerValidator;
  String? _textFieldContactNoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for DropDownRelation widget.
  String? dropDownRelationValue;
  FormFieldController<String>? dropDownRelationValueController;
  // State field(s) for TextFieldAddressPmnt widget.
  FocusNode? textFieldAddressPmntFocusNode;
  TextEditingController? textFieldAddressPmntTextController;
  String? Function(BuildContext, String?)?
      textFieldAddressPmntTextControllerValidator;
  String? _textFieldAddressPmntTextControllerValidator(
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
  // State field(s) for TextFieldPincode widget.
  FocusNode? textFieldPincodeFocusNode;
  TextEditingController? textFieldPincodeTextController;
  String? Function(BuildContext, String?)?
      textFieldPincodeTextControllerValidator;
  String? _textFieldPincodeTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for CheckboxPermanantAddressYN widget.
  bool? checkboxPermanantAddressYNValue;
  // State field(s) for TextFieldCrrntAddr widget.
  FocusNode? textFieldCrrntAddrFocusNode;
  TextEditingController? textFieldCrrntAddrTextController;
  String? Function(BuildContext, String?)?
      textFieldCrrntAddrTextControllerValidator;
  // State field(s) for DropDownCountryCrrntAddr widget.
  String? dropDownCountryCrrntAddrValue;
  FormFieldController<String>? dropDownCountryCrrntAddrValueController;
  // State field(s) for DropDownStateCrrntAddr widget.
  String? dropDownStateCrrntAddrValue;
  FormFieldController<String>? dropDownStateCrrntAddrValueController;
  // State field(s) for DropDownCityCurrntAddr widget.
  String? dropDownCityCurrntAddrValue;
  FormFieldController<String>? dropDownCityCurrntAddrValueController;
  // State field(s) for TextFieldPincodeCrrntAddr widget.
  FocusNode? textFieldPincodeCrrntAddrFocusNode;
  TextEditingController? textFieldPincodeCrrntAddrTextController;
  String? Function(BuildContext, String?)?
      textFieldPincodeCrrntAddrTextControllerValidator;
  // Stores action output result for [Validate Form] action in ButtonAdd widget.
  bool? empDetailsFormValidation;
  // Stores action output result for [Backend Call - API (AddEmployeeDetails)] action in ButtonAdd widget.
  ApiCallResponse? apiResultgkp;
  // Stores action output result for [Backend Call - API (UpdateEmployeeDetails)] action in ButtonUpdate widget.
  ApiCallResponse? apiResultix4;

  /// Query cache managers for this widget.

  final _queryCacheSkillDropDownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheSkillDropDown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheSkillDropDownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheSkillDropDownCache() =>
      _queryCacheSkillDropDownManager.clear();
  void clearQueryCacheSkillDropDownCacheKey(String? uniqueKey) =>
      _queryCacheSkillDropDownManager.clearRequest(uniqueKey);

  final _queryCacheRelationManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheRelation({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheRelationManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheRelationCache() => _queryCacheRelationManager.clear();
  void clearQueryCacheRelationCacheKey(String? uniqueKey) =>
      _queryCacheRelationManager.clearRequest(uniqueKey);

  final _queryCacheCountryDropDownPmntAddrManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheCountryDropDownPmntAddr({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheCountryDropDownPmntAddrManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheCountryDropDownPmntAddrCache() =>
      _queryCacheCountryDropDownPmntAddrManager.clear();
  void clearQueryCacheCountryDropDownPmntAddrCacheKey(String? uniqueKey) =>
      _queryCacheCountryDropDownPmntAddrManager.clearRequest(uniqueKey);

  final _queryCacheStateDropDownPmntAddrManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheStateDropDownPmntAddr({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheStateDropDownPmntAddrManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheStateDropDownPmntAddrCache() =>
      _queryCacheStateDropDownPmntAddrManager.clear();
  void clearQueryCacheStateDropDownPmntAddrCacheKey(String? uniqueKey) =>
      _queryCacheStateDropDownPmntAddrManager.clearRequest(uniqueKey);

  final _queryCacheCityDropDownPmntAddrManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheCityDropDownPmntAddr({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheCityDropDownPmntAddrManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheCityDropDownPmntAddrCache() =>
      _queryCacheCityDropDownPmntAddrManager.clear();
  void clearQueryCacheCityDropDownPmntAddrCacheKey(String? uniqueKey) =>
      _queryCacheCityDropDownPmntAddrManager.clearRequest(uniqueKey);

  final _queryCacheCountryDropDownCrrntAddrManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheCountryDropDownCrrntAddr({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheCountryDropDownCrrntAddrManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheCountryDropDownCrrntAddrCache() =>
      _queryCacheCountryDropDownCrrntAddrManager.clear();
  void clearQueryCacheCountryDropDownCrrntAddrCacheKey(String? uniqueKey) =>
      _queryCacheCountryDropDownCrrntAddrManager.clearRequest(uniqueKey);

  final _queryCacheStateDropDownCrrntAddrManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheStateDropDownCrrntAddr({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheStateDropDownCrrntAddrManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheStateDropDownCrrntAddrCache() =>
      _queryCacheStateDropDownCrrntAddrManager.clear();
  void clearQueryCacheStateDropDownCrrntAddrCacheKey(String? uniqueKey) =>
      _queryCacheStateDropDownCrrntAddrManager.clearRequest(uniqueKey);

  final _queryCacheCityDropDownCrrntAddrManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheCityDropDownCrrntAddr({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheCityDropDownCrrntAddrManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheCityDropDownCrrntAddrCache() =>
      _queryCacheCityDropDownCrrntAddrManager.clear();
  void clearQueryCacheCityDropDownCrrntAddrCacheKey(String? uniqueKey) =>
      _queryCacheCityDropDownCrrntAddrManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    textFieldFirstNameTextControllerValidator =
        _textFieldFirstNameTextControllerValidator;
    textFieldLastNameTextControllerValidator =
        _textFieldLastNameTextControllerValidator;
    textFieldDateOfBirthTextControllerValidator =
        _textFieldDateOfBirthTextControllerValidator;
    textFieldNationalityTextControllerValidator =
        _textFieldNationalityTextControllerValidator;
    textFieldWorkEmailTextControllerValidator =
        _textFieldWorkEmailTextControllerValidator;
    textFieldMobileNumberTextControllerValidator =
        _textFieldMobileNumberTextControllerValidator;
    textFieldPanNumberTextControllerValidator =
        _textFieldPanNumberTextControllerValidator;
    textFieldAdhaarNoTextControllerValidator =
        _textFieldAdhaarNoTextControllerValidator;
    textFieldPassportNoTextControllerValidator =
        _textFieldPassportNoTextControllerValidator;
    textFieldPassportExpDateTextControllerValidator =
        _textFieldPassportExpDateTextControllerValidator;
    textFieldPersonalEmailTextControllerValidator =
        _textFieldPersonalEmailTextControllerValidator;
    textFieldContactNameTextControllerValidator =
        _textFieldContactNameTextControllerValidator;
    textFieldContactNoTextControllerValidator =
        _textFieldContactNoTextControllerValidator;
    textFieldAddressPmntTextControllerValidator =
        _textFieldAddressPmntTextControllerValidator;
    textFieldPincodeTextControllerValidator =
        _textFieldPincodeTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldFirstNameFocusNode?.dispose();
    textFieldFirstNameTextController?.dispose();

    textFieldMiddleNameFocusNode?.dispose();
    textFieldMiddleNameTextController?.dispose();

    textFieldLastNameFocusNode?.dispose();
    textFieldLastNameTextController?.dispose();

    textFieldDateOfBirthFocusNode?.dispose();
    textFieldDateOfBirthTextController?.dispose();

    textFieldNationalityFocusNode?.dispose();
    textFieldNationalityTextController?.dispose();

    textFieldWorkEmailFocusNode?.dispose();
    textFieldWorkEmailTextController?.dispose();

    textFieldMobileNumberFocusNode?.dispose();
    textFieldMobileNumberTextController?.dispose();

    textFieldPanNumberFocusNode?.dispose();
    textFieldPanNumberTextController?.dispose();

    textFieldAdhaarNoFocusNode?.dispose();
    textFieldAdhaarNoTextController?.dispose();

    textFieldPassportNoFocusNode?.dispose();
    textFieldPassportNoTextController?.dispose();

    textFieldPassportExpDateFocusNode?.dispose();
    textFieldPassportExpDateTextController?.dispose();

    textFieldPersonalEmailFocusNode?.dispose();
    textFieldPersonalEmailTextController?.dispose();

    textFieldContactNameFocusNode?.dispose();
    textFieldContactNameTextController?.dispose();

    textFieldContactNoFocusNode?.dispose();
    textFieldContactNoTextController?.dispose();

    textFieldAddressPmntFocusNode?.dispose();
    textFieldAddressPmntTextController?.dispose();

    textFieldPincodeFocusNode?.dispose();
    textFieldPincodeTextController?.dispose();

    textFieldCrrntAddrFocusNode?.dispose();
    textFieldCrrntAddrTextController?.dispose();

    textFieldPincodeCrrntAddrFocusNode?.dispose();
    textFieldPincodeCrrntAddrTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCacheSkillDropDownCache();

    clearQueryCacheRelationCache();

    clearQueryCacheCountryDropDownPmntAddrCache();

    clearQueryCacheStateDropDownPmntAddrCache();

    clearQueryCacheCityDropDownPmntAddrCache();

    clearQueryCacheCountryDropDownCrrntAddrCache();

    clearQueryCacheStateDropDownCrrntAddrCache();

    clearQueryCacheCityDropDownCrrntAddrCache();
  }
}
