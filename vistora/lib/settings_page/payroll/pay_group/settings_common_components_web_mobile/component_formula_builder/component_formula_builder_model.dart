import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/common_components/successful_deleted_component/successful_deleted_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import 'component_formula_builder_widget.dart'
    show ComponentFormulaBuilderWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentFormulaBuilderModel
    extends FlutterFlowModel<ComponentFormulaBuilderWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for DropDown widget.
  String? dropDownValue1;
  FormFieldController<String>? dropDownValueController1;
  // State field(s) for DropDown widget.
  String? dropDownValue2;
  FormFieldController<String>? dropDownValueController2;
  // State field(s) for DropDown widget.
  String? dropDownValue3;
  FormFieldController<String>? dropDownValueController3;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Backend Call - API (GeneratePublicUid)] action in Button widget.
  ApiCallResponse? apiResultPublicUid;
  // Stores action output result for [Backend Call - API (AddUpdateFormulaBuilder)] action in Button widget.
  ApiCallResponse? apiResultFormula;
  // Stores action output result for [Backend Call - API (DeleteFormulaBuilder)] action in IconButton widget.
  ApiCallResponse? apiDeleteFormulaBuilderResultf;

  /// Query cache managers for this widget.

  final _formulaBuilderQueryCacheManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> formulaBuilderQueryCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _formulaBuilderQueryCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearFormulaBuilderQueryCacheCache() =>
      _formulaBuilderQueryCacheManager.clear();
  void clearFormulaBuilderQueryCacheCacheKey(String? uniqueKey) =>
      _formulaBuilderQueryCacheManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    /// Dispose query cache managers for this widget.

    clearFormulaBuilderQueryCacheCache();
  }
}
