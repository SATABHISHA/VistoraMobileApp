import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_page/automation/role/common_components_web_mobile/employee_assign_add_role_component/employee_assign_add_role_component_widget.dart';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import 'automation_role_management_widget.dart'
    show AutomationRoleManagementWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AutomationRoleManagementModel
    extends FlutterFlowModel<AutomationRoleManagementWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // State field(s) for DropDown widget.
  String? dropDownValue1;
  FormFieldController<String>? dropDownValueController1;
  // State field(s) for DropDown widget.
  String? dropDownValue2;
  FormFieldController<String>? dropDownValueController2;

  /// Query cache managers for this widget.

  final _queryCacheEmployeeAssignedRoelsListManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheEmployeeAssignedRoelsList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheEmployeeAssignedRoelsListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheEmployeeAssignedRoelsListCache() =>
      _queryCacheEmployeeAssignedRoelsListManager.clear();
  void clearQueryCacheEmployeeAssignedRoelsListCacheKey(String? uniqueKey) =>
      _queryCacheEmployeeAssignedRoelsListManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCacheEmployeeAssignedRoelsListCache();
  }
}
