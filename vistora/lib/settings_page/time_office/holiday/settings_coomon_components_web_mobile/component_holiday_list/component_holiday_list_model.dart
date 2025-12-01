import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import '/settings_page/time_office/holiday/settings_coomon_components_web_mobile/component_holiday_delete/component_holiday_delete_widget.dart';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import 'component_holiday_list_widget.dart' show ComponentHolidayListWidget;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentHolidayListModel
    extends FlutterFlowModel<ComponentHolidayListWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey2 = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  // State field(s) for DropDownCompany widget.
  String? dropDownCompanyValue;
  FormFieldController<String>? dropDownCompanyValueController;
  // State field(s) for DropDownCountry widget.
  String? dropDownCountryValue;
  FormFieldController<String>? dropDownCountryValueController;
  // State field(s) for DropDownState widget.
  String? dropDownStateValue;
  FormFieldController<String>? dropDownStateValueController;
  // State field(s) for DropDownCity widget.
  String? dropDownCityValue;
  FormFieldController<String>? dropDownCityValueController;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  String? _textController1Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Holiday name is required';
    }

    return null;
  }

  // State field(s) for TextFieldDate widget.
  FocusNode? textFieldDateFocusNode;
  TextEditingController? textFieldDateTextController;
  String? Function(BuildContext, String?)? textFieldDateTextControllerValidator;
  String? _textFieldDateTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Date is required';
    }

    return null;
  }

  DateTime? datePicked;
  // State field(s) for DropDownHolidayType widget.
  String? dropDownHolidayTypeValue;
  FormFieldController<String>? dropDownHolidayTypeValueController;
  // State field(s) for DropDownYear widget.
  String? dropDownYearValue;
  FormFieldController<String>? dropDownYearValueController;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];
  // Stores action output result for [Backend Call - API (GeneratePublicUid)] action in Button widget.
  ApiCallResponse? apiResultPuid;
  // Stores action output result for [Backend Call - API (AddUpdateHolidayList)] action in Button widget.
  ApiCallResponse? apiResultHoliday;

  /// Query cache managers for this widget.

  final _queryCacheHolidayListManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheHolidayList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheHolidayListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheHolidayListCache() =>
      _queryCacheHolidayListManager.clear();
  void clearQueryCacheHolidayListCacheKey(String? uniqueKey) =>
      _queryCacheHolidayListManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    textController1Validator = _textController1Validator;
    textFieldDateTextControllerValidator =
        _textFieldDateTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController1?.dispose();

    textFieldDateFocusNode?.dispose();
    textFieldDateTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCacheHolidayListCache();
  }
}
