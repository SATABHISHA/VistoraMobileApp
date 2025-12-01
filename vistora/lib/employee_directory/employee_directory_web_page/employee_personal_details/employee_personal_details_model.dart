import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/employee_directory/employee_directory_web_components/component_employee_salary/component_employee_salary_widget.dart';
import '/employee_directory/employee_directory_web_components/component_employee_salary_new_structure/component_employee_salary_new_structure_widget.dart';
import '/employee_directory/employee_directory_web_components/employee_details_bank_info_component/employee_details_bank_info_component_widget.dart';
import '/employee_directory/employee_directory_web_components/employee_details_component/employee_details_component_widget.dart';
import '/employee_directory/employee_directory_web_components/employee_family_details_component/employee_family_details_component_widget.dart';
import '/employee_directory/employee_directory_web_components/employee_statutory_component/employee_statutory_component_widget.dart';
import '/employee_directory/employee_directory_web_components/employment_details1/employment_details1_widget.dart';
import '/employee_directory/employee_directory_web_components/insurance_details_component/insurance_details_component_widget.dart';
import '/employee_directory/employee_directory_web_components/nominee_details_component/nominee_details_component_widget.dart';
import '/employee_directory/employee_directory_web_components/professional_information_component/professional_information_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import '/nav_bar_components/bottom_nav_bar_hr_desk_component/bottom_nav_bar_hr_desk_component_widget.dart';
import '/nav_bar_components/bottom_nav_bar_hr_desk_employee_list_component/bottom_nav_bar_hr_desk_employee_list_component_widget.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/request_manager.dart';

import 'employee_personal_details_widget.dart'
    show EmployeePersonalDetailsWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EmployeePersonalDetailsModel
    extends FlutterFlowModel<EmployeePersonalDetailsWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadFile = false;
  FFUploadedFile uploadedLocalFile_uploadFile =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Backend Call - API (AddEmployeeProfilePhoto)] action in ButtonAdd widget.
  ApiCallResponse? apiResultx32;
  // Stores action output result for [Backend Call - API (GetCurrentMonthYear)] action in SalaryDetails widget.
  ApiCallResponse? apiResultCurrentYearMonth;
  // Stores action output result for [Backend Call - API (FetchEmployeeSalaryStructure)] action in SalaryDetails widget.
  ApiCallResponse? apiResultEmployeeSalaryStructure;
  // Model for EmploymentDetails1 component.
  late EmploymentDetails1Model employmentDetails1Model;
  // Model for EmployeeStatutoryComponent component.
  late EmployeeStatutoryComponentModel employeeStatutoryComponentModel;
  // Model for NomineeDetailsComponent component.
  late NomineeDetailsComponentModel nomineeDetailsComponentModel;
  // Model for InsuranceDetailsComponent component.
  late InsuranceDetailsComponentModel insuranceDetailsComponentModel;
  // Model for EmployeeDetailsComponent component.
  late EmployeeDetailsComponentModel employeeDetailsComponentModel;
  // Model for ProfessionalInformationComponent component.
  late ProfessionalInformationComponentModel
      professionalInformationComponentModel;
  // Model for EmployeeDetailsBankInfoComponent component.
  late EmployeeDetailsBankInfoComponentModel
      employeeDetailsBankInfoComponentModel;
  // Model for EmployeeFamilyDetailsComponent component.
  late EmployeeFamilyDetailsComponentModel employeeFamilyDetailsComponentModel;
  // Model for ComponentEmployeeSalary component.
  late ComponentEmployeeSalaryModel componentEmployeeSalaryModel;
  // Model for ComponentEmployeeSalaryNewStructure component.
  late ComponentEmployeeSalaryNewStructureModel
      componentEmployeeSalaryNewStructureModel;
  // Model for BottomNavBarHrDeskComponent component.
  late BottomNavBarHrDeskComponentModel bottomNavBarHrDeskComponentModel;
  // Model for BottomNavBarHrDeskEmployeeListComponent component.
  late BottomNavBarHrDeskEmployeeListComponentModel
      bottomNavBarHrDeskEmployeeListComponentModel;

  /// Query cache managers for this widget.

  final _queryCacheEmpProfilePhotoManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheEmpProfilePhoto({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheEmpProfilePhotoManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheEmpProfilePhotoCache() =>
      _queryCacheEmpProfilePhotoManager.clear();
  void clearQueryCacheEmpProfilePhotoCacheKey(String? uniqueKey) =>
      _queryCacheEmpProfilePhotoManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    employmentDetails1Model =
        createModel(context, () => EmploymentDetails1Model());
    employeeStatutoryComponentModel =
        createModel(context, () => EmployeeStatutoryComponentModel());
    nomineeDetailsComponentModel =
        createModel(context, () => NomineeDetailsComponentModel());
    insuranceDetailsComponentModel =
        createModel(context, () => InsuranceDetailsComponentModel());
    employeeDetailsComponentModel =
        createModel(context, () => EmployeeDetailsComponentModel());
    professionalInformationComponentModel =
        createModel(context, () => ProfessionalInformationComponentModel());
    employeeDetailsBankInfoComponentModel =
        createModel(context, () => EmployeeDetailsBankInfoComponentModel());
    employeeFamilyDetailsComponentModel =
        createModel(context, () => EmployeeFamilyDetailsComponentModel());
    componentEmployeeSalaryModel =
        createModel(context, () => ComponentEmployeeSalaryModel());
    componentEmployeeSalaryNewStructureModel =
        createModel(context, () => ComponentEmployeeSalaryNewStructureModel());
    bottomNavBarHrDeskComponentModel =
        createModel(context, () => BottomNavBarHrDeskComponentModel());
    bottomNavBarHrDeskEmployeeListComponentModel = createModel(
        context, () => BottomNavBarHrDeskEmployeeListComponentModel());
  }

  @override
  void dispose() {
    employmentDetails1Model.dispose();
    employeeStatutoryComponentModel.dispose();
    nomineeDetailsComponentModel.dispose();
    insuranceDetailsComponentModel.dispose();
    employeeDetailsComponentModel.dispose();
    professionalInformationComponentModel.dispose();
    employeeDetailsBankInfoComponentModel.dispose();
    employeeFamilyDetailsComponentModel.dispose();
    componentEmployeeSalaryModel.dispose();
    componentEmployeeSalaryNewStructureModel.dispose();
    bottomNavBarHrDeskComponentModel.dispose();
    bottomNavBarHrDeskEmployeeListComponentModel.dispose();

    /// Dispose query cache managers for this widget.

    clearQueryCacheEmpProfilePhotoCache();
  }
}
