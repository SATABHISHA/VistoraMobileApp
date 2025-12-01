import '/backend/api_requests/api_calls.dart';
import '/employee_directory/employee_directory_web_components/employee_education_component/employee_education_component_widget.dart';
import '/employee_directory/employee_directory_web_components/employee_skills_component/employee_skills_component_widget.dart';
import '/employee_directory/employee_directory_web_components/employee_work_experience_component/employee_work_experience_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import 'professional_information_component_widget.dart'
    show ProfessionalInformationComponentWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ProfessionalInformationComponentModel
    extends FlutterFlowModel<ProfessionalInformationComponentWidget> {
  /// Query cache managers for this widget.

  final _queryCacheSkillsListManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheSkillsList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheSkillsListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheSkillsListCache() => _queryCacheSkillsListManager.clear();
  void clearQueryCacheSkillsListCacheKey(String? uniqueKey) =>
      _queryCacheSkillsListManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearQueryCacheSkillsListCache();
  }
}
