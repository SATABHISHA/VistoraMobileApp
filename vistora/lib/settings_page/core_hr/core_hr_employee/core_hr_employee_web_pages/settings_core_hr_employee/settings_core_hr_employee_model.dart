import '/backend/api_requests/api_calls.dart';
import '/common_components/delete_component/delete_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/nav_bar_components/bottom_nav_bar_settings_component/bottom_nav_bar_settings_component_widget.dart';
import '/settings_components/component_employment_type/component_employment_type_widget.dart';
import '/settings_page/core_hr/core_hr_employee/core_hr_employee_add_job_function/add_job_function_common_components/job_function_component/job_function_component_widget.dart';
import '/settings_page/core_hr/core_hr_employee/core_hr_employee_black_list_component/black_list_component/black_list_component_widget.dart';
import '/settings_page/core_hr/core_hr_employee/core_hr_employee_documents/employee_documents_web_components/settings_core_hr_documents_mgmnt_form_component/settings_core_hr_documents_mgmnt_form_component_widget.dart';
import '/settings_page/core_hr/core_hr_employee/core_hr_employee_profile_access_component/profile_access_common_components/employee_profile_access_component/employee_profile_access_component_widget.dart';
import '/settings_page/core_hr/core_hr_employee/core_hr_employee_qualifications/employee_qualifications_common_components/employee_specialisations_component/employee_specialisations_component_widget.dart';
import '/settings_page/core_hr/core_hr_employee/core_hr_employee_qualifications/employee_qualifications_common_components/qualifications/qualifications_widget.dart';
import '/settings_page/core_hr/core_hr_employee/core_hr_employee_separation/employee_separation_common_components/separation_reason_component/separation_reason_component_widget.dart';
import '/settings_page/core_hr/core_hr_employee/core_hr_employee_skill/skill_common_components/add_skill_component/add_skill_component_widget.dart';
import '/settings_page/core_hr/core_hr_employee/core_hr_employee_skill_proficiency/skill_proficiency_common_components/add_skill_proficiency_component/add_skill_proficiency_component_widget.dart';
import '/settings_page/core_hr/core_hr_employee/core_hr_employee_social_profile_acess_component/social_profile_access_common_components/social_profile_access_component/social_profile_access_component_widget.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/request_manager.dart';

import 'settings_core_hr_employee_widget.dart'
    show SettingsCoreHrEmployeeWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SettingsCoreHrEmployeeModel
    extends FlutterFlowModel<SettingsCoreHrEmployeeWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for BottomNavBarSettingsComponent component.
  late BottomNavBarSettingsComponentModel bottomNavBarSettingsComponentModel;

  /// Query cache managers for this widget.

  final _queryCacheEmploymentTypeManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheEmploymentType({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheEmploymentTypeManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheEmploymentTypeCache() =>
      _queryCacheEmploymentTypeManager.clear();
  void clearQueryCacheEmploymentTypeCacheKey(String? uniqueKey) =>
      _queryCacheEmploymentTypeManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    bottomNavBarSettingsComponentModel =
        createModel(context, () => BottomNavBarSettingsComponentModel());
  }

  @override
  void dispose() {
    bottomNavBarSettingsComponentModel.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCacheEmploymentTypeCache();
  }
}
