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

import 'add_nominee_details_component_widget.dart'
    show AddNomineeDetailsComponentWidget;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AddNomineeDetailsComponentModel
    extends FlutterFlowModel<AddNomineeDetailsComponentWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Validate Form] action in IconButton widget.
  bool? nomineeFormValidate;
  // Stores action output result for [Backend Call - API (AddEmployeeNominee)] action in IconButton widget.
  ApiCallResponse? apiResult7uc;
  // State field(s) for TextFieldStatutoryType widget.
  FocusNode? textFieldStatutoryTypeFocusNode;
  TextEditingController? textFieldStatutoryTypeTextController;
  String? Function(BuildContext, String?)?
      textFieldStatutoryTypeTextControllerValidator;
  String? _textFieldStatutoryTypeTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Statutory Type(PF/Pension/Others) is required';
    }

    return null;
  }

  // State field(s) for TextFieldNomineeName widget.
  FocusNode? textFieldNomineeNameFocusNode;
  TextEditingController? textFieldNomineeNameTextController;
  String? Function(BuildContext, String?)?
      textFieldNomineeNameTextControllerValidator;
  String? _textFieldNomineeNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Nominee Name is required';
    }

    return null;
  }

  // State field(s) for DropDownRelation widget.
  String? dropDownRelationValue;
  FormFieldController<String>? dropDownRelationValueController;
  // State field(s) for TextFieldDOB widget.
  FocusNode? textFieldDOBFocusNode;
  TextEditingController? textFieldDOBTextController;
  String? Function(BuildContext, String?)? textFieldDOBTextControllerValidator;
  String? _textFieldDOBTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Date of Birth is required';
    }

    return null;
  }

  DateTime? datePicked;
  // State field(s) for DropDownGender widget.
  String? dropDownGenderValue;
  FormFieldController<String>? dropDownGenderValueController;
  // State field(s) for TextFieldSharePercent widget.
  FocusNode? textFieldSharePercentFocusNode;
  TextEditingController? textFieldSharePercentTextController;
  String? Function(BuildContext, String?)?
      textFieldSharePercentTextControllerValidator;
  String? _textFieldSharePercentTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Share Percentage is required';
    }

    return null;
  }

  // State field(s) for TextFieldContactNumber widget.
  FocusNode? textFieldContactNumberFocusNode;
  TextEditingController? textFieldContactNumberTextController;
  String? Function(BuildContext, String?)?
      textFieldContactNumberTextControllerValidator;
  String? _textFieldContactNumberTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Contact Number is required';
    }

    return null;
  }

  // State field(s) for TextFieldAddress widget.
  FocusNode? textFieldAddressFocusNode;
  TextEditingController? textFieldAddressTextController;
  String? Function(BuildContext, String?)?
      textFieldAddressTextControllerValidator;
  String? _textFieldAddressTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Address is required';
    }

    return null;
  }

  // State field(s) for TextFieldRemarks widget.
  FocusNode? textFieldRemarksFocusNode;
  TextEditingController? textFieldRemarksTextController;
  String? Function(BuildContext, String?)?
      textFieldRemarksTextControllerValidator;
  // State field(s) for CheckboxMinorYN widget.
  bool? checkboxMinorYNValue;

  /// Query cache managers for this widget.

  final _queryCacheNomineeRelationDropDownManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheNomineeRelationDropDown({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheNomineeRelationDropDownManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheNomineeRelationDropDownCache() =>
      _queryCacheNomineeRelationDropDownManager.clear();
  void clearQueryCacheNomineeRelationDropDownCacheKey(String? uniqueKey) =>
      _queryCacheNomineeRelationDropDownManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    textFieldStatutoryTypeTextControllerValidator =
        _textFieldStatutoryTypeTextControllerValidator;
    textFieldNomineeNameTextControllerValidator =
        _textFieldNomineeNameTextControllerValidator;
    textFieldDOBTextControllerValidator = _textFieldDOBTextControllerValidator;
    textFieldSharePercentTextControllerValidator =
        _textFieldSharePercentTextControllerValidator;
    textFieldContactNumberTextControllerValidator =
        _textFieldContactNumberTextControllerValidator;
    textFieldAddressTextControllerValidator =
        _textFieldAddressTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldStatutoryTypeFocusNode?.dispose();
    textFieldStatutoryTypeTextController?.dispose();

    textFieldNomineeNameFocusNode?.dispose();
    textFieldNomineeNameTextController?.dispose();

    textFieldDOBFocusNode?.dispose();
    textFieldDOBTextController?.dispose();

    textFieldSharePercentFocusNode?.dispose();
    textFieldSharePercentTextController?.dispose();

    textFieldContactNumberFocusNode?.dispose();
    textFieldContactNumberTextController?.dispose();

    textFieldAddressFocusNode?.dispose();
    textFieldAddressTextController?.dispose();

    textFieldRemarksFocusNode?.dispose();
    textFieldRemarksTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCacheNomineeRelationDropDownCache();
  }
}
