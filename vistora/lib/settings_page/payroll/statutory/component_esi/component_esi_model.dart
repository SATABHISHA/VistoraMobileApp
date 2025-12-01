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

import 'component_esi_widget.dart' show ComponentEsiWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentEsiModel extends FlutterFlowModel<ComponentEsiWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for DropDownCompany widget.
  String? dropDownCompanyValue;
  FormFieldController<String>? dropDownCompanyValueController;
  // State field(s) for DropDownState widget.
  String? dropDownStateValue;
  FormFieldController<String>? dropDownStateValueController;
  // State field(s) for TextFieldIncomeRamge widget.
  FocusNode? textFieldIncomeRamgeFocusNode;
  TextEditingController? textFieldIncomeRamgeTextController;
  String? Function(BuildContext, String?)?
      textFieldIncomeRamgeTextControllerValidator;
  // State field(s) for TextFieldEsi widget.
  FocusNode? textFieldEsiFocusNode;
  TextEditingController? textFieldEsiTextController;
  String? Function(BuildContext, String?)? textFieldEsiTextControllerValidator;
  // Stores action output result for [Backend Call - API (AddEsi)] action in Button widget.
  ApiCallResponse? apiResultEsi;
  // Stores action output result for [Backend Call - API (DeleteEsi)] action in IconButton widget.
  ApiCallResponse? apiResultDeleteEsi;

  /// Query cache managers for this widget.

  final _queryCacheEsiListManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheEsiList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheEsiListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheEsiListCache() => _queryCacheEsiListManager.clear();
  void clearQueryCacheEsiListCacheKey(String? uniqueKey) =>
      _queryCacheEsiListManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldIncomeRamgeFocusNode?.dispose();
    textFieldIncomeRamgeTextController?.dispose();

    textFieldEsiFocusNode?.dispose();
    textFieldEsiTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCacheEsiListCache();
  }
}
