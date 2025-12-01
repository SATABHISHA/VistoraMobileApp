import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import '_/api_manager.dart';

export '_/api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start VistoraApi Group Code

class VistoraApiGroup {
  static String getBaseUrl({
    String? appBaseUrl,
  }) {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    return '${appBaseUrl}';
  }

  static Map<String, String> headers = {
    'Content-Type': 'application/json',
  };
  static LoginCall loginCall = LoginCall();
  static AddCountryCall addCountryCall = AddCountryCall();
  static AddStateCall addStateCall = AddStateCall();
  static AddCityCall addCityCall = AddCityCall();
  static AddIndustryCall addIndustryCall = AddIndustryCall();
  static RegisterCompanyDetailsCall registerCompanyDetailsCall =
      RegisterCompanyDetailsCall();
  static AllCountriesCall allCountriesCall = AllCountriesCall();
  static AllStatesCall allStatesCall = AllStatesCall();
  static AllCitiesCall allCitiesCall = AllCitiesCall();
  static AddCurrencyCall addCurrencyCall = AddCurrencyCall();
  static AllCurrencyCall allCurrencyCall = AllCurrencyCall();
  static AllIndustryCall allIndustryCall = AllIndustryCall();
  static FetchCompanyDetailsByCorpIdCall fetchCompanyDetailsByCorpIdCall =
      FetchCompanyDetailsByCorpIdCall();
  static AddBusinessUnitCall addBusinessUnitCall = AddBusinessUnitCall();
  static AddDepartmentCall addDepartmentCall = AddDepartmentCall();
  static AddSubDepartmentCall addSubDepartmentCall = AddSubDepartmentCall();
  static FetchSubDepartmentByCorpIdCall fetchSubDepartmentByCorpIdCall =
      FetchSubDepartmentByCorpIdCall();
  static FetchDepartmentByCoprIdCall fetchDepartmentByCoprIdCall =
      FetchDepartmentByCoprIdCall();
  static AddDesignationCall addDesignationCall = AddDesignationCall();
  static FetchBusinessUnitCall fetchBusinessUnitCall = FetchBusinessUnitCall();
  static FetchAllDesignationByCorpIdCall fetchAllDesignationByCorpIdCall =
      FetchAllDesignationByCorpIdCall();
  static AddGradeCall addGradeCall = AddGradeCall();
  static FetchGradeByCorpIdCall fetchGradeByCorpIdCall =
      FetchGradeByCorpIdCall();
  static DocumentTypeAddCall documentTypeAddCall = DocumentTypeAddCall();
  static FecthDocumentTypeCall fecthDocumentTypeCall = FecthDocumentTypeCall();
  static DeleteDocumentTypeCall deleteDocumentTypeCall =
      DeleteDocumentTypeCall();
  static AddDocumentFormListCall addDocumentFormListCall =
      AddDocumentFormListCall();
  static FetchDocumentFormListCall fetchDocumentFormListCall =
      FetchDocumentFormListCall();
  static DeleteDocumentFormListCall deleteDocumentFormListCall =
      DeleteDocumentFormListCall();
  static AddDocumentFieldCall addDocumentFieldCall = AddDocumentFieldCall();
  static FetchDocumentFieldListCall fetchDocumentFieldListCall =
      FetchDocumentFieldListCall();
  static DeleteDocumentFieldListCall deleteDocumentFieldListCall =
      DeleteDocumentFieldListCall();
  static EmployeeFetchDocumentsCall employeeFetchDocumentsCall =
      EmployeeFetchDocumentsCall();
  static AddDocumentsCall addDocumentsCall = AddDocumentsCall();
  static AddQualificationCall addQualificationCall = AddQualificationCall();
  static FetchQualificationCall fetchQualificationCall =
      FetchQualificationCall();
  static AddSpecializationCall addSpecializationCall = AddSpecializationCall();
  static FetchSpecializationQualificationsCall
      fetchSpecializationQualificationsCall =
      FetchSpecializationQualificationsCall();
  static AddBlackListCall addBlackListCall = AddBlackListCall();
  static FetchBlackListCall fetchBlackListCall = FetchBlackListCall();
  static AddJobFunctionCall addJobFunctionCall = AddJobFunctionCall();
  static FetchJobFunctionCall fetchJobFunctionCall = FetchJobFunctionCall();
  static DeleteJobFunctionCall deleteJobFunctionCall = DeleteJobFunctionCall();
  static AddSkillCall addSkillCall = AddSkillCall();
  static FetchSkillsCall fetchSkillsCall = FetchSkillsCall();
  static DeleteSkillsCall deleteSkillsCall = DeleteSkillsCall();
  static AddSkillProficiencyCall addSkillProficiencyCall =
      AddSkillProficiencyCall();
  static DeleteSkillProficiencyCall deleteSkillProficiencyCall =
      DeleteSkillProficiencyCall();
  static FetchSkillProficiencyCall fetchSkillProficiencyCall =
      FetchSkillProficiencyCall();
  static AddBankCall addBankCall = AddBankCall();
  static FetchBankNamesCall fetchBankNamesCall = FetchBankNamesCall();
  static AddBankChallanReportCall addBankChallanReportCall =
      AddBankChallanReportCall();
  static FetchBankChallanReportCall fetchBankChallanReportCall =
      FetchBankChallanReportCall();
  static DeleteBankChallanReportCall deleteBankChallanReportCall =
      DeleteBankChallanReportCall();
  static AddPaymentbankDetailsCall addPaymentbankDetailsCall =
      AddPaymentbankDetailsCall();
  static UpdatePaymentBankDetailsCall updatePaymentBankDetailsCall =
      UpdatePaymentBankDetailsCall();
  static DeletePaymentBankCall deletePaymentBankCall = DeletePaymentBankCall();
  static FetchPaymentBankCall fetchPaymentBankCall = FetchPaymentBankCall();
  static AddVendorCall addVendorCall = AddVendorCall();
  static FetchVendorCall fetchVendorCall = FetchVendorCall();
  static UpdateVendorCall updateVendorCall = UpdateVendorCall();
  static DeleteVendorCall deleteVendorCall = DeleteVendorCall();
  static AddCustomerCall addCustomerCall = AddCustomerCall();
  static FetchCustomerCall fetchCustomerCall = FetchCustomerCall();
  static UpdateCustomerCall updateCustomerCall = UpdateCustomerCall();
  static DeleteCustomersCall deleteCustomersCall = DeleteCustomersCall();
  static AddEmployeeProfileAccessCall addEmployeeProfileAccessCall =
      AddEmployeeProfileAccessCall();
  static FetchAllEmployeeProfileAccessCall fetchAllEmployeeProfileAccessCall =
      FetchAllEmployeeProfileAccessCall();
  static UpdateEmployeeProfileAccessCall updateEmployeeProfileAccessCall =
      UpdateEmployeeProfileAccessCall();
  static DeleteEmployeeProfileAccessCall deleteEmployeeProfileAccessCall =
      DeleteEmployeeProfileAccessCall();
  static AddSocialProfileAccessCall addSocialProfileAccessCall =
      AddSocialProfileAccessCall();
  static FetchSocialProfileAccessCall fetchSocialProfileAccessCall =
      FetchSocialProfileAccessCall();
  static UpdateSocialProfileAccessCall updateSocialProfileAccessCall =
      UpdateSocialProfileAccessCall();
  static DeleteSocialProfileAccessCall deleteSocialProfileAccessCall =
      DeleteSocialProfileAccessCall();
  static EmployeeUpdateDocumentCall employeeUpdateDocumentCall =
      EmployeeUpdateDocumentCall();
  static EmployeeDeleteDocumentCall employeeDeleteDocumentCall =
      EmployeeDeleteDocumentCall();
  static DeleteCompanyDetailsByCompanyIdCall
      deleteCompanyDetailsByCompanyIdCall =
      DeleteCompanyDetailsByCompanyIdCall();
  static DeleteBusinessUnitByIdCall deleteBusinessUnitByIdCall =
      DeleteBusinessUnitByIdCall();
  static DeleteDepartmentCall deleteDepartmentCall = DeleteDepartmentCall();
  static DeleteSubDepartmentIdCall deleteSubDepartmentIdCall =
      DeleteSubDepartmentIdCall();
  static DeleteDesignationByIdCall deleteDesignationByIdCall =
      DeleteDesignationByIdCall();
  static DeleteGradeByIdCall deleteGradeByIdCall = DeleteGradeByIdCall();
  static AddRegionCall addRegionCall = AddRegionCall();
  static AllRegionCall allRegionCall = AllRegionCall();
  static AddBranchCall addBranchCall = AddBranchCall();
  static AllBranchCall allBranchCall = AllBranchCall();
  static AddSubBranchCall addSubBranchCall = AddSubBranchCall();
  static AllSubBranchCall allSubBranchCall = AllSubBranchCall();
  static AddEmploymentTypeCall addEmploymentTypeCall = AddEmploymentTypeCall();
  static AllEmploymentTypeCall allEmploymentTypeCall = AllEmploymentTypeCall();
  static AddEmploymentStatusCall addEmploymentStatusCall =
      AddEmploymentStatusCall();
  static AllEmploymentStatusCall allEmploymentStatusCall =
      AllEmploymentStatusCall();
  static AddConfirmationStatusCall addConfirmationStatusCall =
      AddConfirmationStatusCall();
  static AllConfirmationStatusByCorpIdCall allConfirmationStatusByCorpIdCall =
      AllConfirmationStatusByCorpIdCall();
  static AddRelationCall addRelationCall = AddRelationCall();
  static AllRelationsByCorpIdCall allRelationsByCorpIdCall =
      AllRelationsByCorpIdCall();
  static AddCorporateCall addCorporateCall = AddCorporateCall();
  static FetchCorporateIdCall fetchCorporateIdCall = FetchCorporateIdCall();
  static DeleteIndustryCall deleteIndustryCall = DeleteIndustryCall();
  static AddRoleCall addRoleCall = AddRoleCall();
  static AllRolesByCorpIdCall allRolesByCorpIdCall = AllRolesByCorpIdCall();
  static AddEmployeeAssignedRolesCall addEmployeeAssignedRolesCall =
      AddEmployeeAssignedRolesCall();
  static UpdateEmployeeAssignedRolesCall updateEmployeeAssignedRolesCall =
      UpdateEmployeeAssignedRolesCall();
  static FetchAllEmployeeAssignedRolesByCorpIdCall
      fetchAllEmployeeAssignedRolesByCorpIdCall =
      FetchAllEmployeeAssignedRolesByCorpIdCall();
  static FetchEmployeeDetailsWithEmpCodeByCorpIdCall
      fetchEmployeeDetailsWithEmpCodeByCorpIdCall =
      FetchEmployeeDetailsWithEmpCodeByCorpIdCall();
  static AddLevelCall addLevelCall = AddLevelCall();
  static FetchAllLevelsByCorpIdCall fetchAllLevelsByCorpIdCall =
      FetchAllLevelsByCorpIdCall();
  static DeleteLevelByCorpIdCall deleteLevelByCorpIdCall =
      DeleteLevelByCorpIdCall();
  static AddWorkflowNameCall addWorkflowNameCall = AddWorkflowNameCall();
  static FetchWorkFlowNameCall fetchWorkFlowNameCall = FetchWorkFlowNameCall();
  static DeleteWorkFlowNameCall deleteWorkFlowNameCall =
      DeleteWorkFlowNameCall();
  static AddRequestTypeCall addRequestTypeCall = AddRequestTypeCall();
  static DeleteRequestTypeCall deleteRequestTypeCall = DeleteRequestTypeCall();
  static FetchRequestTypeCall fetchRequestTypeCall = FetchRequestTypeCall();
  static AddApproverCall addApproverCall = AddApproverCall();
  static DeleteApproverCall deleteApproverCall = DeleteApproverCall();
  static FetchApproverCall fetchApproverCall = FetchApproverCall();
  static AddConditionalWorkFlowCall addConditionalWorkFlowCall =
      AddConditionalWorkFlowCall();
  static UpdateConditionalWorkFlowCall updateConditionalWorkFlowCall =
      UpdateConditionalWorkFlowCall();
  static FetchConditionalWorkFlowCall fetchConditionalWorkFlowCall =
      FetchConditionalWorkFlowCall();
  static DeleteConditionalWorkFlowCall deleteConditionalWorkFlowCall =
      DeleteConditionalWorkFlowCall();
  static DeleteEmploymentTypeCall deleteEmploymentTypeCall =
      DeleteEmploymentTypeCall();
  static AddConditionTypeCall addConditionTypeCall = AddConditionTypeCall();
  static AllConditionTypeCall allConditionTypeCall = AllConditionTypeCall();
  static DeleteConditionTypeCall deleteConditionTypeCall =
      DeleteConditionTypeCall();
  static AddWorkFlowAutomationCall addWorkFlowAutomationCall =
      AddWorkFlowAutomationCall();
  static FetchWorkFlowAutomationCall fetchWorkFlowAutomationCall =
      FetchWorkFlowAutomationCall();
  static GeneratePublicUidCall generatePublicUidCall = GeneratePublicUidCall();
  static UpdateApproverCall updateApproverCall = UpdateApproverCall();
  static UpdateWorkflowAutomationCall updateWorkflowAutomationCall =
      UpdateWorkflowAutomationCall();
  static DeleteWorkFlowAutomationCall deleteWorkFlowAutomationCall =
      DeleteWorkFlowAutomationCall();
  static AddCustomCountryCall addCustomCountryCall = AddCustomCountryCall();
  static FetchCustomCountryCall fetchCustomCountryCall =
      FetchCustomCountryCall();
  static DeleteCustomCountryCall deleteCustomCountryCall =
      DeleteCustomCountryCall();
  static AddCustomStateCall addCustomStateCall = AddCustomStateCall();
  static FetchCustomStateCall fetchCustomStateCall = FetchCustomStateCall();
  static DeleteCustomStateCall deleteCustomStateCall = DeleteCustomStateCall();
  static AddCustomCityCall addCustomCityCall = AddCustomCityCall();
  static FetchCustomCityCall fetchCustomCityCall = FetchCustomCityCall();
  static AddShiftPolicyWeeklyScheduleCall addShiftPolicyWeeklyScheduleCall =
      AddShiftPolicyWeeklyScheduleCall();
  static UpdateShiftPolicyWeeklyScheduleCall
      updateShiftPolicyWeeklyScheduleCall =
      UpdateShiftPolicyWeeklyScheduleCall();
  static DeleteShiftPolicyWeeklyScheduleCall
      deleteShiftPolicyWeeklyScheduleCall =
      DeleteShiftPolicyWeeklyScheduleCall();
  static FetchShiftPolicyWeeklyScheduleCall fetchShiftPolicyWeeklyScheduleCall =
      FetchShiftPolicyWeeklyScheduleCall();
  static AddShiftPolicyCall addShiftPolicyCall = AddShiftPolicyCall();
  static UpdateShiftPolicyCall updateShiftPolicyCall = UpdateShiftPolicyCall();
  static FetchShiftPolicyByCorpIdCall fetchShiftPolicyByCorpIdCall =
      FetchShiftPolicyByCorpIdCall();
  static DeleteShiftPolicyCall deleteShiftPolicyCall = DeleteShiftPolicyCall();
  static DeleteShiftPolicyWeeklyScheduleByPuidCall
      deleteShiftPolicyWeeklyScheduleByPuidCall =
      DeleteShiftPolicyWeeklyScheduleByPuidCall();
  static AddCheckInPolicyCall addCheckInPolicyCall = AddCheckInPolicyCall();
  static UpdateCheckInPolicyCall updateCheckInPolicyCall =
      UpdateCheckInPolicyCall();
  static FetchCheckInPolicyCall fetchCheckInPolicyCall =
      FetchCheckInPolicyCall();
  static DeleteCheckInPolicyCall deleteCheckInPolicyCall =
      DeleteCheckInPolicyCall();
  static AddLeaveTypeBasicConfigurationCall addLeaveTypeBasicConfigurationCall =
      AddLeaveTypeBasicConfigurationCall();
  static UpdateLeaveTypeBasicConfigurationCall
      updateLeaveTypeBasicConfigurationCall =
      UpdateLeaveTypeBasicConfigurationCall();
  static DeleteLeaveTypeBasicConfigurationCall
      deleteLeaveTypeBasicConfigurationCall =
      DeleteLeaveTypeBasicConfigurationCall();
  static FetchLeaveTypeBasicConfigurationByCorpIdCall
      fetchLeaveTypeBasicConfigurationByCorpIdCall =
      FetchLeaveTypeBasicConfigurationByCorpIdCall();
  static FetchEmploymentSummaryByCorpIdCall fetchEmploymentSummaryByCorpIdCall =
      FetchEmploymentSummaryByCorpIdCall();
  static AddLeaveTypeFullConfigurationCall addLeaveTypeFullConfigurationCall =
      AddLeaveTypeFullConfigurationCall();
  static UpdateLeaveTypeFullConfigurationCall
      updateLeaveTypeFullConfigurationCall =
      UpdateLeaveTypeFullConfigurationCall();
  static DeleteLeaveTypeFullConfigurationCall
      deleteLeaveTypeFullConfigurationCall =
      DeleteLeaveTypeFullConfigurationCall();
  static FetchLeaveTypeFullConfigurationByPuidCall
      fetchLeaveTypeFullConfigurationByPuidCall =
      FetchLeaveTypeFullConfigurationByPuidCall();
  static AddLeavePolicyCall addLeavePolicyCall = AddLeavePolicyCall();
  static UpdateLeavePolicyCall updateLeavePolicyCall = UpdateLeavePolicyCall();
  static DeleteLeavePolicyCall deleteLeavePolicyCall = DeleteLeavePolicyCall();
  static FetchLeavePolicyByCorpIdCall fetchLeavePolicyByCorpIdCall =
      FetchLeavePolicyByCorpIdCall();
  static AddUpdateComponentTypeCall addUpdateComponentTypeCall =
      AddUpdateComponentTypeCall();
  static FetchComponentTypeCall fetchComponentTypeCall =
      FetchComponentTypeCall();
  static AddUpdatePayComponentCall addUpdatePayComponentCall =
      AddUpdatePayComponentCall();
  static FetchPayComponentCall fetchPayComponentCall = FetchPayComponentCall();
  static FetchPayComponentByPuidCall fetchPayComponentByPuidCall =
      FetchPayComponentByPuidCall();
  static AddUpdatePayGroupConfigurationCall addUpdatePayGroupConfigurationCall =
      AddUpdatePayGroupConfigurationCall();
  static FetchPayGroupConfigurationCall fetchPayGroupConfigurationCall =
      FetchPayGroupConfigurationCall();
  static FetchPayGroupConfigurationByPuidCall
      fetchPayGroupConfigurationByPuidCall =
      FetchPayGroupConfigurationByPuidCall();
  static DeletePayGroupConfigurationCall deletePayGroupConfigurationCall =
      DeletePayGroupConfigurationCall();
  static FetchPayGroupComponentsByPuidCall fetchPayGroupComponentsByPuidCall =
      FetchPayGroupComponentsByPuidCall();
  static DeletePayComponentByPuidCall deletePayComponentByPuidCall =
      DeletePayComponentByPuidCall();
  static AddUpdateFormulaBuilderCall addUpdateFormulaBuilderCall =
      AddUpdateFormulaBuilderCall();
  static FetchFormulaBuilderCall fetchFormulaBuilderCall =
      FetchFormulaBuilderCall();
  static DeleteFormulaBuilderCall deleteFormulaBuilderCall =
      DeleteFormulaBuilderCall();
  static FetchUserLoginCall fetchUserLoginCall = FetchUserLoginCall();
  static FetchShiftCodeCall fetchShiftCodeCall = FetchShiftCodeCall();
  static FetchShiftNamesCall fetchShiftNamesCall = FetchShiftNamesCall();
  static AddCompanyShiftPolicyCall addCompanyShiftPolicyCall =
      AddCompanyShiftPolicyCall();
  static DeleteCompanyShiftPolicyCall deleteCompanyShiftPolicyCall =
      DeleteCompanyShiftPolicyCall();
  static FetchCompanyShiftPolicyByCorpIdCall
      fetchCompanyShiftPolicyByCorpIdCall =
      FetchCompanyShiftPolicyByCorpIdCall();
  static AddLeaveRequestCall addLeaveRequestCall = AddLeaveRequestCall();
  static FetchLeaveRequestsByFilteringCall fetchLeaveRequestsByFilteringCall =
      FetchLeaveRequestsByFilteringCall();
  static UpdateLeaveRequestByAdminAndSupervisorsCall
      updateLeaveRequestByAdminAndSupervisorsCall =
      UpdateLeaveRequestByAdminAndSupervisorsCall();
  static FetchLeaveRequestByCorpCompanyEmpcodeCall
      fetchLeaveRequestByCorpCompanyEmpcodeCall =
      FetchLeaveRequestByCorpCompanyEmpcodeCall();
  static FetchLeaveTodayCall fetchLeaveTodayCall = FetchLeaveTodayCall();
  static FetchLeaveTodayByCompanyAllAccessCall
      fetchLeaveTodayByCompanyAllAccessCall =
      FetchLeaveTodayByCompanyAllAccessCall();
  static AttendanceSummaryBulkInsertCall attendanceSummaryBulkInsertCall =
      AttendanceSummaryBulkInsertCall();
  static AttendanceSummaryBulkInsertShiftPolicyFallbackCall
      attendanceSummaryBulkInsertShiftPolicyFallbackCall =
      AttendanceSummaryBulkInsertShiftPolicyFallbackCall();
  static AttendanceSummaryByCorpIdCompanyMonthAndYearCall
      attendanceSummaryByCorpIdCompanyMonthAndYearCall =
      AttendanceSummaryByCorpIdCompanyMonthAndYearCall();
  static AttendanceSummaryByCorpIdCompanyMonthAndYearRecalculationCall
      attendanceSummaryByCorpIdCompanyMonthAndYearRecalculationCall =
      AttendanceSummaryByCorpIdCompanyMonthAndYearRecalculationCall();
  static AttendanceSummaryByCorpIdCall attendanceSummaryByCorpIdCall =
      AttendanceSummaryByCorpIdCall();
  static CheckAttendanceSummaryExistanceCall
      checkAttendanceSummaryExistanceCall =
      CheckAttendanceSummaryExistanceCall();
  static AttendanceSummaryUpdateCall attendanceSummaryUpdateCall =
      AttendanceSummaryUpdateCall();
  static AddProfessionalTaxCall addProfessionalTaxCall =
      AddProfessionalTaxCall();
  static GetProfessionalTaxByCorpCompanyCall
      getProfessionalTaxByCorpCompanyCall =
      GetProfessionalTaxByCorpCompanyCall();
  static DeleteProfessionalTaxCall deleteProfessionalTaxCall =
      DeleteProfessionalTaxCall();
  static EditProfessionalTaxCall editProfessionalTaxCall =
      EditProfessionalTaxCall();
  static GetProfessionalTaxByCorpIdCall getProfessionalTaxByCorpIdCall =
      GetProfessionalTaxByCorpIdCall();
  static AddEsiCall addEsiCall = AddEsiCall();
  static GetEsiByCordIdCall getEsiByCordIdCall = GetEsiByCordIdCall();
  static DeleteEsiCall deleteEsiCall = DeleteEsiCall();
  static ExportEmployeeAttendanceInExcelCall
      exportEmployeeAttendanceInExcelCall =
      ExportEmployeeAttendanceInExcelCall();
  static ImportEmployeeAttendanceExcelCall importEmployeeAttendanceExcelCall =
      ImportEmployeeAttendanceExcelCall();
  static ExportEmployeeAttendanceExcelGetMethodCall
      exportEmployeeAttendanceExcelGetMethodCall =
      ExportEmployeeAttendanceExcelGetMethodCall();
}

class LoginCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? emailId = '',
    String? password = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "email_id": "${escapeStringForJson(emailId)}",
  "password": "${escapeStringForJson(password)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Login',
      apiUrl: '${baseUrl}userlogin/login',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? corpId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.corp_id''',
      ));
  String? userEmail(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.email_id''',
      ));
  int? userAdminYN(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.user.admin_yn''',
      ));
  int? userSupervisorYN(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.user.supervisor_yn''',
      ));
  String? loginResponseMessage(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  String? loginUserName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.username''',
      ));
  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  dynamic? user(dynamic response) => getJsonField(
        response,
        r'''$.user''',
      );
  int? activeyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.user.active_yn''',
      ));
  int? userloginid(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.user.user_login_id''',
      ));
  String? empcode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.empcode''',
      ));
  String? companyname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.company_name''',
      ));
}

class AddCountryCall {
  Future<ApiCallResponse> call({
    String? countryName = '',
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "country_name": "${escapeStringForJson(countryName)}",
  "corp_id": "${escapeStringForJson(corpId)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddCountry',
      apiUrl: '${baseUrl}location/add-country',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? countryName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.country.country_name''',
      ));
  String? countryMessage(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  int? countryId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.country.country_id''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.country.corp_id''',
      ));
  dynamic? country(dynamic response) => getJsonField(
        response,
        r'''$.country''',
      );
}

class AddStateCall {
  Future<ApiCallResponse> call({
    String? stateName = '',
    int? countryId,
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "state_name": "${escapeStringForJson(stateName)}",
  "country_id": "${countryId}",
  "corp_id": "${escapeStringForJson(corpId)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddState',
      apiUrl: '${baseUrl}location/add-state',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? state(dynamic response) => getJsonField(
        response,
        r'''$.state''',
      );
  String? statename(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.state.state_name''',
      ));
}

class AddCityCall {
  Future<ApiCallResponse> call({
    String? cityName = '',
    int? countryId,
    String? corpId = '',
    int? stateId,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "city_name": "${escapeStringForJson(cityName)}",
  "state_id": "${stateId}",
  "country_id": "${countryId}",
  "corp_id": "${escapeStringForJson(corpId)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddCity',
      apiUrl: '${baseUrl}location/add-city',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? cityApiMessage(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  int? cityId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.city.city_id''',
      ));
  String? cityname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.city.city_name''',
      ));
  dynamic? city(dynamic response) => getJsonField(
        response,
        r'''$.city''',
      );
}

class AddIndustryCall {
  Future<ApiCallResponse> call({
    String? industryName = '',
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "industry_name": "${escapeStringForJson(industryName)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddIndustry',
      apiUrl: '${baseUrl}industry/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? industryApiMessage(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  String? industryName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.industry.industry_name''',
      ));
  int? industryId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.industry.industry_id''',
      ));
}

class RegisterCompanyDetailsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    FFUploadedFile? companyLogo,
    String? registeredAddress = '',
    int? pin,
    String? country = '',
    String? state = '',
    String? city = '',
    int? phone,
    String? fax = '',
    String? currency = '',
    String? contactPerson = '',
    String? industry = '',
    String? signatoryName = '',
    String? gstin = '',
    String? fcbkUrl = '',
    String? youtubeUrl = '',
    String? twiterUrl = '',
    String? instaUrl = '',
    int? activeYn,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'RegisterCompanyDetails',
      apiUrl: '${baseUrl}company/register_company_details',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'company_name': companyName,
        'registered_address': registeredAddress,
        'pin': pin,
        'country': country,
        'state': state,
        'city': city,
        'phone': phone,
        'fax': fax,
        'currency': currency,
        'contact_person': contactPerson,
        'industry': industry,
        'signatory_name': signatoryName,
        'gstin': gstin,
        'fcbk_url': fcbkUrl,
        'youtube_url': youtubeUrl,
        'twiter_url': twiterUrl,
        'insta_url': instaUrl,
        'active_yn': activeYn,
        'company_logo': companyLogo,
      },
      bodyType: BodyType.MULTIPART,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? company(dynamic response) => getJsonField(
        response,
        r'''$.company''',
      );
  String? companycorpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.company.corp_id''',
      ));
  String? companycompanyname(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.company.company_name''',
      ));
  String? companyregisteredaddress(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.company.registered_address''',
      ));
  String? companypin(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.company.pin''',
      ));
  String? companyphone(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.company.phone''',
      ));
  String? companycity(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.company.city''',
      ));
  String? companystate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.company.state''',
      ));
  String? companycountry(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.company.country''',
      ));
  String? companyfax(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.company.fax''',
      ));
  String? companycurrency(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.company.currency''',
      ));
  String? companycontactperson(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.company.contact_person''',
      ));
  String? companysignatoryname(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.company.signatory_name''',
      ));
  String? companyindustry(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.company.industry''',
      ));
  String? companygstin(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.company.gstin''',
      ));
  String? companyactiveyn(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.company.active_yn''',
      ));
  String? companyupdatedat(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.company.updated_at''',
      ));
  String? companycreatedat(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.company.created_at''',
      ));
  int? companycompanyid(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.company.company_id''',
      ));
}

class AllCountriesCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'AllCountries',
      apiUrl: '${baseUrl}location/countries/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<String>? countryname(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].country_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? countryid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].country_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class AllStatesCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? countryId,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'AllStates',
      apiUrl: '${baseUrl}location/states/${corpId}/${countryId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'country_id': countryId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? stateid(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].state_id''',
      ));
  String? statename(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].state_name''',
      ));
  int? countryid(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].country_id''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
}

class AllCitiesCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? stateId,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'AllCities',
      apiUrl: '${baseUrl}location/cities/${corpId}/${stateId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'state_id': stateId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? cityid(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].city_id''',
      ));
  String? cityname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].city_name''',
      ));
  int? countryid(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].country_id''',
      ));
  int? stateid(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].state_id''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
}

class AddCurrencyCall {
  Future<ApiCallResponse> call({
    String? name = '',
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "name": "${escapeStringForJson(name)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddCurrency',
      apiUrl: '${baseUrl}currency/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? currency(dynamic response) => getJsonField(
        response,
        r'''$.currency''',
      );
  String? currencyname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.currency.name''',
      ));
}

class AllCurrencyCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'AllCurrency',
      apiUrl: '${baseUrl}currency/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? name(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class AllIndustryCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'AllIndustry',
      apiUrl: '${baseUrl}industry/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? industryid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].industry_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? industryname(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].industry_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class FetchCompanyDetailsByCorpIdCall {
  Future<ApiCallResponse> call({
    String? corpId = 'test',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchCompanyDetailsByCorpId',
      apiUrl: '${baseUrl}company/details/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? companyid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].company_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? companyname(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].company_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? contactperson(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].contact_person''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? industry(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].industry''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? activeyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].active_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
}

class AddBusinessUnitCall {
  Future<ApiCallResponse> call({
    String? companyName = '',
    String? businessUnitName = '',
    String? activeYn = '',
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "company_name": "${escapeStringForJson(companyName)}",
  "business_unit_name": "${escapeStringForJson(businessUnitName)}",
  "active_yn": "${escapeStringForJson(activeYn)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddBusinessUnit',
      apiUrl: '${baseUrl}business_unit/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? unit(dynamic response) => getJsonField(
        response,
        r'''$.unit''',
      );
  String? unitcompanyname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.unit.company_name''',
      ));
  String? unitbusinessunitname(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.unit.business_unit_name''',
      ));
  String? unitactiveyn(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.unit.active_yn''',
      ));
  String? unitupdatedat(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.unit.updated_at''',
      ));
  String? unitcreatedat(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.unit.created_at''',
      ));
}

class AddDepartmentCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? departmentName = '',
    int? activeYn,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "department_name": "${escapeStringForJson(departmentName)}",
  "active_yn": ${activeYn}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddDepartment',
      apiUrl: '${baseUrl}department/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? department(dynamic response) => getJsonField(
        response,
        r'''$.department''',
      );
  String? departmentcorpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.department.corp_id''',
      ));
  String? departmentname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.department.department_name''',
      ));
  int? activeyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.department.active_yn''',
      ));
}

class AddSubDepartmentCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? departmentName = '',
    String? subDepartmentName = '',
    int? activeYn,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "department_name": "${escapeStringForJson(departmentName)}",
  "sub_department_name": "${escapeStringForJson(subDepartmentName)}",
  "active_yn": ${activeYn}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddSubDepartment',
      apiUrl: '${baseUrl}subdepartment/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? subdepartment(dynamic response) => getJsonField(
        response,
        r'''$.subdepartment''',
      );
  String? subdepartmentcorpid(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.subdepartment.corp_id''',
      ));
  String? departmentname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.subdepartment.department_name''',
      ));
  String? subdepartmentname(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.subdepartment.sub_department_name''',
      ));
  int? activeyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.subdepartment.active_yn''',
      ));
}

class FetchSubDepartmentByCorpIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchSubDepartmentByCorpId',
      apiUrl: '${baseUrl}subdepartment/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<String>? departmentname(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].department_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? subdepartmentname(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].sub_department_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? activeyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].active_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? subdeptid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].sub_dept_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class FetchDepartmentByCoprIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchDepartmentByCoprId',
      apiUrl: '${baseUrl}department/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? departmentid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].department_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? departmentname(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].department_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? activeyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].active_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
}

class AddDesignationCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? designationName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "designation_name": "${escapeStringForJson(designationName)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddDesignation',
      apiUrl: '${baseUrl}designation/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? designation(dynamic response) => getJsonField(
        response,
        r'''$.designation''',
      );
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.designation.corp_id''',
      ));
  String? designationname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.designation.designation_name''',
      ));
  int? designationid(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.designation.id''',
      ));
}

class FetchBusinessUnitCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchBusinessUnit',
      apiUrl: '${baseUrl}business_unit/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<String>? companyname(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].company_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? businessunitname(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].business_unit_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? activeyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].active_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? businessunitid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].business_unit_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
}

class FetchAllDesignationByCorpIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchAllDesignationByCorpId',
      apiUrl: '${baseUrl}designation/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<String>? designationname(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].designation_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class AddGradeCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? grade = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "grade": "${escapeStringForJson(grade)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddGrade',
      apiUrl: '${baseUrl}grade/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? grade(dynamic response) => getJsonField(
        response,
        r'''$.grade''',
      );
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.grade.corp_id''',
      ));
  String? zgradegrad(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.zgrade.grade''',
      ));
  int? gradegradeid(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.grade.grade_id''',
      ));
}

class FetchGradeByCorpIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchGradeByCorpId',
      apiUrl: '${baseUrl}grade/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<String>? grade(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].grade''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? gradeid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].grade_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class DocumentTypeAddCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? name = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "name": "${escapeStringForJson(name)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'DocumentTypeAdd',
      apiUrl: '${baseUrl}document_type/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FecthDocumentTypeCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FecthDocumentType',
      apiUrl: '${baseUrl}document_type/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
  String? name(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].name''',
      ));
}

class DeleteDocumentTypeCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? id,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteDocumentType',
      apiUrl: '${baseUrl}document_type/delete/${corpId}/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AddDocumentFormListCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? name = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "name": "${escapeStringForJson(name)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddDocumentFormList',
      apiUrl: '${baseUrl}document_form_list/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchDocumentFormListCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchDocumentFormList',
      apiUrl: '${baseUrl}document_form_list/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
  String? name(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].name''',
      ));
  List<String>? createdat(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].created_at''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? updatedat(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].updated_at''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class DeleteDocumentFormListCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? id,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteDocumentFormList',
      apiUrl: '${baseUrl}document_form_list/delete/${corpId}/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AddDocumentFieldCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? name = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "name": "${escapeStringForJson(name)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddDocumentField',
      apiUrl: '${baseUrl}document_field_list/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchDocumentFieldListCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchDocumentFieldList',
      apiUrl: '${baseUrl}document_field_list/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  String? name(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].name''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
}

class DeleteDocumentFieldListCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? id,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteDocumentFieldList',
      apiUrl: '${baseUrl}document_field_list/delete/${corpId}/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class EmployeeFetchDocumentsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'EmployeeFetchDocuments',
      apiUrl: '${baseUrl}document/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? dataid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? name(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? doctype(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].doc_type''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? tracksendalertyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].track_send_alert_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? candidateviewyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].candidate_view_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? candidateedityn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].candidate_edit_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? empviewyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].emp_view_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? empedityn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].emp_edit_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? mandatoryemployeeyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].mandatory_employee_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? mandatorycandidateyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].mandatory_candidate_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? mandatorytoconvertempyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].mandatory_to_convert_emp_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? mandatoryupcomingjoinyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].mandatory_upcoming_join_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? formlist(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].form_list''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? fieldlist(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].field_list''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? docupload(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].doc_upload''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? createdat(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].created_at''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? updatedat(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].updated_at''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class AddDocumentsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? name = '',
    String? docType = '',
    int? trackSendAlertYn,
    int? candidateViewYn,
    int? candidateEditYn,
    int? empViewYn,
    int? empEditYn,
    int? mandatoryEmployeeYn,
    int? mandatoryCandidateYn,
    int? mandatoryToConvertEmpYn,
    int? mandatoryUpcomingJoinYn,
    String? formList = '',
    String? fieldList = '',
    FFUploadedFile? docUpload,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'AddDocuments',
      apiUrl: '${baseUrl}document/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'name': name,
        'doc_type': docType,
        'track_send_alert_yn': trackSendAlertYn,
        'candidate_view_yn': candidateViewYn,
        'candidate_edit_yn': candidateEditYn,
        'emp_view_yn': empViewYn,
        'emp_edit_yn': empEditYn,
        'mandatory_employee_yn': mandatoryEmployeeYn,
        'mandatory_candidate_yn': mandatoryCandidateYn,
        'mandatory_to_convert_emp_yn': mandatoryToConvertEmpYn,
        'mandatory_upcoming_join_yn': mandatoryUpcomingJoinYn,
        'form_list': formList,
        'field_list': fieldList,
        'doc_upload': docUpload,
      },
      bodyType: BodyType.MULTIPART,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AddQualificationCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? qualificationName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "qualification_name": "${escapeStringForJson(qualificationName)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddQualification',
      apiUrl: '${baseUrl}qualification/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? qualification(dynamic response) => getJsonField(
        response,
        r'''$.qualification''',
      );
  String? qualificationname(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.qualification.qualification_name''',
      ));
}

class FetchQualificationCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchQualification',
      apiUrl: '${baseUrl}qualification/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  String? qualificationname(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].qualification_name''',
      ));
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
}

class AddSpecializationCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? qualificationName = '',
    String? specializationName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "qualification_name": "${escapeStringForJson(qualificationName)}",
  "specialization_name": "${escapeStringForJson(specializationName)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddSpecialization',
      apiUrl: '${baseUrl}specialization/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? specialization(dynamic response) => getJsonField(
        response,
        r'''$.specialization''',
      );
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.specialization.corp_id''',
      ));
  String? specializationname(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.specialization.specialization_name''',
      ));
  String? qualificationname(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.specialization.qualification_name''',
      ));
}

class FetchSpecializationQualificationsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchSpecializationQualifications',
      apiUrl: '${baseUrl}specialization/qualifications/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  String? qualificationname(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].qualification_name''',
      ));
  int? specializationcount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].specialization_count''',
      ));
  List? specializations(dynamic response) => getJsonField(
        response,
        r'''$.data[:].specializations''',
        true,
      ) as List?;
  List<int>? specializationsid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].specializations[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? specializationsspecializationname(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].specializations[:].specialization_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class AddBlackListCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? blacklistName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "blacklist_name": "${escapeStringForJson(blacklistName)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddBlackList',
      apiUrl: '${baseUrl}blacklist/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? blacklist(dynamic response) => getJsonField(
        response,
        r'''$.blacklist''',
      );
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.blacklist.corp_id''',
      ));
  String? blacklistname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.blacklist.blacklist_name''',
      ));
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.blacklist.id''',
      ));
}

class FetchBlackListCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchBlackList',
      apiUrl: '${baseUrl}blacklist/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
  String? blacklistname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].blacklist_name''',
      ));
}

class AddJobFunctionCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? jobfunctionName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "jobfunction_name": "${escapeStringForJson(jobfunctionName)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddJobFunction',
      apiUrl: '${baseUrl}jobfunction/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? jobfunction(dynamic response) => getJsonField(
        response,
        r'''$.job_function''',
      );
  String? jobfunctionname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.job_function.jobfunction_name''',
      ));
}

class FetchJobFunctionCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchJobFunction',
      apiUrl: '${baseUrl}jobfunction/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
  String? jobfunctionname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].jobfunction_name''',
      ));
  String? createdat(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].created_at''',
      ));
}

class DeleteJobFunctionCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? id,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteJobFunction',
      apiUrl: '${baseUrl}jobfunction/delete/${corpId}/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AddSkillCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? skillName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "skill_name": "${escapeStringForJson(skillName)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddSkill',
      apiUrl: '${baseUrl}skill/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class FetchSkillsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchSkills',
      apiUrl: '${baseUrl}skill/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? skillname(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].skill_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? createdat(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].created_at''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class DeleteSkillsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? id,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteSkills',
      apiUrl: '${baseUrl}skill/delete/${corpId}/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AddSkillProficiencyCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? skillproficiencyName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "skillproficiency_name": "${escapeStringForJson(skillproficiencyName)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddSkillProficiency',
      apiUrl: '${baseUrl}skillproficiency/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class DeleteSkillProficiencyCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? id,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteSkillProficiency',
      apiUrl: '${baseUrl}skillproficiency/delete/${corpId}/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class FetchSkillProficiencyCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchSkillProficiency',
      apiUrl: '${baseUrl}skillproficiency/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? skillproficiencyname(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].skillproficiency_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? createdat(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].created_at''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class AddBankCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? bankName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "bank_name": "${escapeStringForJson(bankName)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddBank',
      apiUrl: '${baseUrl}bank/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class FetchBankNamesCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchBankNames',
      apiUrl: '${baseUrl}bank/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
  String? bankname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].bank_name''',
      ));
}

class AddBankChallanReportCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? bankchallanreportName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "bankchallanreport_name": "${escapeStringForJson(bankchallanreportName)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddBankChallanReport',
      apiUrl: '${baseUrl}bankchallanreport/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class FetchBankChallanReportCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchBankChallanReport',
      apiUrl: '${baseUrl}bankchallanreport/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  String? bankchallanreportname(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].bankchallanreport_name''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
}

class DeleteBankChallanReportCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? id,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteBankChallanReport',
      apiUrl: '${baseUrl}bankchallanreport/delete/${corpId}/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AddPaymentbankDetailsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? bankName = '',
    String? aliasName = '',
    String? accountNo = '',
    String? challanReportFormat = '',
    String? challanReport = '',
    String? transactionType = '',
    String? branchName = '',
    String? bsrCode = '',
    String? ifscCode = '',
    String? micrCode = '',
    String? ibanNo = '',
    String? location = '',
    int? activeyn,
    String? address = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "bank_name": "${escapeStringForJson(bankName)}",
  "alias_name": "${escapeStringForJson(aliasName)}",
  "account_no": "${escapeStringForJson(accountNo)}",
  "challan_report_format": "${escapeStringForJson(challanReportFormat)}",
  "challan_report": "${escapeStringForJson(challanReport)}",
  "transaction_type": "${escapeStringForJson(transactionType)}",
  "branch_name": "${escapeStringForJson(branchName)}",
  "bsr_code": "${escapeStringForJson(bsrCode)}",
  "ifsc_code": "${escapeStringForJson(ifscCode)}",
  "micr_code": "${escapeStringForJson(micrCode)}",
  "iban_no": "${escapeStringForJson(ibanNo)}",
  "location": "${escapeStringForJson(location)}",
  "address": "${escapeStringForJson(address)}",
  "activeyn": ${activeyn}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddPaymentbankDetails',
      apiUrl: '${baseUrl}paymentbank/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdatePaymentBankDetailsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? id,
    String? bankName = '',
    String? aliasName = '',
    String? accountNo = '',
    String? challanReportFormat = '',
    String? challanReport = '',
    String? transactionType = '',
    String? branchName = '',
    String? bsrCode = '',
    String? ifscCode = '',
    String? micrCode = '',
    String? ibanNo = '',
    String? location = '',
    String? address = '',
    int? activeyn,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "bank_name": "${escapeStringForJson(bankName)}",
  "alias_name": "${escapeStringForJson(aliasName)}",
  "account_no": "${escapeStringForJson(accountNo)}",
  "challan_report_format": "${escapeStringForJson(challanReportFormat)}",
  "challan_report": "${escapeStringForJson(challanReport)}",
  "transaction_type": "${escapeStringForJson(transactionType)}",
  "branch_name": "${escapeStringForJson(branchName)}",
  "bsr_code": "${escapeStringForJson(bsrCode)}",
  "ifsc_code": "${escapeStringForJson(ifscCode)}",
  "micr_code": "${escapeStringForJson(micrCode)}",
  "iban_no": "${escapeStringForJson(ibanNo)}",
  "location": "${escapeStringForJson(location)}",
  "address": "${escapeStringForJson(address)}",
  "activeyn": ${activeyn}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdatePaymentBankDetails',
      apiUrl: '${baseUrl}paymentbank/update/${corpId}/${id}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeletePaymentBankCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? id,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeletePaymentBank',
      apiUrl: '${baseUrl}paymentbank/delete/${corpId}/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchPaymentBankCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchPaymentBank',
      apiUrl: '${baseUrl}paymentbank/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  String? bankname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].bank_name''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
  String? aliasname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].alias_name''',
      ));
  String? accountno(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].account_no''',
      ));
  String? challanreportformat(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].challan_report_format''',
      ));
  String? challanreport(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].challan_report''',
      ));
  String? transactiontype(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].transaction_type''',
      ));
  String? branchname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].branch_name''',
      ));
  String? bsrcode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].bsr_code''',
      ));
  String? ifsccode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].ifsc_code''',
      ));
  String? micrcode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].micr_code''',
      ));
  String? ibanno(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].iban_no''',
      ));
  String? location(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].location''',
      ));
  String? address(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].address''',
      ));
  int? activeyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].activeyn''',
      ));
  String? createdat(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].created_at''',
      ));
}

class AddVendorCall {
  Future<ApiCallResponse> call({
    int? activeYn,
    String? corpId = '',
    String? vendorCode = '',
    String? companyName = '',
    String? vendorAddress = '',
    String? country = '',
    String? state = '',
    String? city = '',
    String? pin = '',
    String? gstin = '',
    String? primaryContactName = '',
    String? primaryMobileNo = '',
    String? primaryPhone = '',
    String? primaryEmailId = '',
    String? primaryContactFor = '',
    String? secondaryContactName = '',
    String? secondaryMobileNo = '',
    String? secondaryPhone = '',
    String? secondaryEmailId = '',
    String? secondaryContactFor = '',
    String? vendorField1 = '',
    String? vendorField2 = '',
    String? vendorField3 = '',
    String? vendorField4 = '',
    String? vendorField5 = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "activeYn": ${activeYn},
  "corp_id": "${escapeStringForJson(corpId)}",
  "vendor_code": "${escapeStringForJson(vendorCode)}",
  "company_name": "${escapeStringForJson(companyName)}",
  "vendor_address": "${escapeStringForJson(vendorAddress)}",
  "country": "${escapeStringForJson(country)}",
  "state": "${escapeStringForJson(state)}",
  "city": "${escapeStringForJson(city)}",
  "pin": "${escapeStringForJson(pin)}",
  "gstin": "${escapeStringForJson(gstin)}",
  "primary_contact_name": "${escapeStringForJson(primaryContactName)}",
  "primary_mobile_no": "${escapeStringForJson(primaryMobileNo)}",
  "primary_phone": "${escapeStringForJson(primaryPhone)}",
  "primary_email_id": "${escapeStringForJson(primaryEmailId)}",
  "primary_contact_for": "${escapeStringForJson(primaryContactFor)}",
  "secondary_contact_name": "${escapeStringForJson(secondaryContactName)}",
  "secondary_mobile_no": "${escapeStringForJson(secondaryMobileNo)}",
  "secondary_phone": "${escapeStringForJson(secondaryPhone)}",
  "secondary_email_id": "${escapeStringForJson(secondaryEmailId)}",
  "secondary_contact_for": "${escapeStringForJson(secondaryContactFor)}",
  "vendor_field1": "${escapeStringForJson(vendorField1)}",
  "vendor_field2": "${escapeStringForJson(vendorField2)}",
  "vendor_field3": "${escapeStringForJson(vendorField3)}",
  "vendor_field4": "${escapeStringForJson(vendorField4)}",
  "vendor_field5": "${escapeStringForJson(vendorField5)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddVendor',
      apiUrl: '${baseUrl}vendor/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
}

class FetchVendorCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchVendor',
      apiUrl: '${baseUrl}vendor/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  int? activeYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].activeYn''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
  String? vendorcode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].vendor_code''',
      ));
  String? companyname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].company_name''',
      ));
  String? vendoraddress(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].vendor_address''',
      ));
  String? country(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].country''',
      ));
  String? state(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].state''',
      ));
  String? city(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].city''',
      ));
  String? pin(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].pin''',
      ));
  String? gstin(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].gstin''',
      ));
  String? primarycontactname(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].primary_contact_name''',
      ));
  String? primaryphone(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].primary_phone''',
      ));
  String? primarymobileno(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].primary_mobile_no''',
      ));
  String? primaryemailid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].primary_email_id''',
      ));
  String? primarycontactfor(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].primary_contact_for''',
      ));
  String? createdat(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].created_at''',
      ));
  String? updatedat(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].updated_at''',
      ));
}

class UpdateVendorCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? id,
    int? activeYn,
    String? vendorCode = '',
    String? companyName = '',
    String? vendorAddress = '',
    String? country = '',
    String? state = '',
    String? city = '',
    String? pin = '',
    String? gstin = '',
    String? primaryContactName = '',
    String? primaryMobileNo = '',
    String? primaryPhone = '',
    String? primaryEmailId = '',
    String? primaryContactFor = '',
    String? secondaryContactName = '',
    String? secondaryMobileNo = '',
    String? secondaryPhone = '',
    String? secondaryEmailId = '',
    String? secondaryContactFor = '',
    String? vendorField1 = '',
    String? vendorField2 = '',
    String? vendorField3 = '',
    String? vendorField4 = '',
    String? vendorField5 = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "activeYn": ${activeYn},
  "vendor_code": "${escapeStringForJson(vendorCode)}",
  "company_name": "${escapeStringForJson(companyName)}",
  "vendor_address": "${escapeStringForJson(vendorAddress)}",
  "country": "${escapeStringForJson(country)}",
  "state": "${escapeStringForJson(state)}",
  "city": "${escapeStringForJson(city)}",
  "pin": "${escapeStringForJson(pin)}",
  "gstin": "${escapeStringForJson(gstin)}",
  "primary_contact_name": "${escapeStringForJson(primaryContactName)}",
  "primary_mobile_no": "${escapeStringForJson(primaryMobileNo)}",
  "primary_phone": "${escapeStringForJson(primaryPhone)}",
  "primary_email_id": "${escapeStringForJson(primaryEmailId)}",
  "primary_contact_for": "${escapeStringForJson(primaryContactFor)}",
  "secondary_contact_name": "${escapeStringForJson(secondaryContactName)}",
  "secondary_mobile_no": "${escapeStringForJson(secondaryMobileNo)}",
  "secondary_phone": "${escapeStringForJson(secondaryPhone)}",
  "secondary_email_id": "${escapeStringForJson(secondaryEmailId)}",
  "secondary_contact_for": "${escapeStringForJson(secondaryContactFor)}",
  "vendor_field1": "${escapeStringForJson(vendorField1)}",
  "vendor_field2": "${escapeStringForJson(vendorField2)}",
  "vendor_field3": "${escapeStringForJson(vendorField3)}",
  "vendor_field4": "${escapeStringForJson(vendorField4)}",
  "vendor_field5": "${escapeStringForJson(vendorField5)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateVendor',
      apiUrl: '${baseUrl}vendor/update/${corpId}/${id}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class DeleteVendorCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? id,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteVendor',
      apiUrl: '${baseUrl}vendor/delete/${corpId}/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AddCustomerCall {
  Future<ApiCallResponse> call({
    int? activeYn,
    String? corpId = '',
    String? custName = '',
    String? custCode = '',
    String? contactName = '',
    String? emailId = '',
    String? phone = '',
    String? custAddr = '',
    String? country = '',
    String? state = '',
    String? city = '',
    String? pin = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "activeYn": ${activeYn},
  "corp_id": "${escapeStringForJson(corpId)}",
  "cust_name": "${escapeStringForJson(custName)}",
  "cust_code": "${escapeStringForJson(custCode)}",
  "contact_name": "${escapeStringForJson(contactName)}",
  "email_id": "${escapeStringForJson(emailId)}",
  "phone": "${escapeStringForJson(phone)}",
  "cust_addr": "${escapeStringForJson(custAddr)}",
  "country": "${escapeStringForJson(country)}",
  "state": "${escapeStringForJson(state)}",
  "city": "${escapeStringForJson(city)}",
  "pin": "${escapeStringForJson(pin)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddCustomer',
      apiUrl: '${baseUrl}customer/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
}

class FetchCustomerCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchCustomer',
      apiUrl: '${baseUrl}customer/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  int? activeYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].activeYn''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
  String? custname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].cust_name''',
      ));
  String? custcode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].cust_code''',
      ));
  String? contactname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].contact_name''',
      ));
  String? emailid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].email_id''',
      ));
  String? phone(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].phone''',
      ));
  String? custaddr(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].cust_addr''',
      ));
  String? country(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].country''',
      ));
  String? state(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].state''',
      ));
  String? pin(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].pin''',
      ));
  String? city(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].city''',
      ));
  String? createdat(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].created_at''',
      ));
  String? updatedat(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].updated_at''',
      ));
}

class UpdateCustomerCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? id,
    int? activeYn,
    String? custName = '',
    String? custCode = '',
    String? contactName = '',
    String? emailId = '',
    String? phone = '',
    String? custAddr = '',
    String? country = '',
    String? state = '',
    String? city = '',
    String? pin = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "activeYn": ${activeYn},
  "corp_id": "${escapeStringForJson(corpId)}",
  "cust_name": "${escapeStringForJson(custName)}",
  "cust_code": "${escapeStringForJson(custCode)}",
  "contact_name": "${escapeStringForJson(contactName)}",
  "email_id": "${escapeStringForJson(emailId)}",
  "phone": "${escapeStringForJson(phone)}",
  "cust_addr": "${escapeStringForJson(custAddr)}",
  "country": "${escapeStringForJson(country)}",
  "state": "${escapeStringForJson(state)}",
  "city": "${escapeStringForJson(city)}",
  "pin": "${escapeStringForJson(pin)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateCustomer',
      apiUrl: '${baseUrl}customer/update/${corpId}/${id}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteCustomersCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? id,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteCustomers',
      apiUrl: '${baseUrl}customer/delete/${corpId}/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AddEmployeeProfileAccessCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? profileTabName = '',
    int? employeeAccessYn,
    int? managerAccessYn,
    int? otherAccessYn,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "profile_tab_name": "${escapeStringForJson(profileTabName)}",
  "employee_access_yn": ${employeeAccessYn},
  "manager_access_yn": ${managerAccessYn},
  "other_access_yn": ${otherAccessYn}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddEmployeeProfileAccess',
      apiUrl: '${baseUrl}profileaccess/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchAllEmployeeProfileAccessCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchAllEmployeeProfileAccess',
      apiUrl: '${baseUrl}profileaccess/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
  String? profiletabname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].profile_tab_name''',
      ));
  int? employeeaccessyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].employee_access_yn''',
      ));
  int? manageraccessyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].manager_access_yn''',
      ));
  int? otheraccessyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].other_access_yn''',
      ));
  String? createdat(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].created_at''',
      ));
  String? updatedat(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].updated_at''',
      ));
}

class UpdateEmployeeProfileAccessCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? id,
    String? profileTabName = '',
    int? employeeAccessYn,
    int? managerAccessYn,
    int? otherAccessYn,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "profile_tab_name": "${escapeStringForJson(profileTabName)}",
  "employee_access_yn": ${employeeAccessYn},
  "manager_access_yn": ${managerAccessYn},
  "other_access_yn": ${otherAccessYn}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateEmployeeProfileAccess',
      apiUrl: '${baseUrl}profileaccess/update/${corpId}/${id}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteEmployeeProfileAccessCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? id,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteEmployeeProfileAccess',
      apiUrl: '${baseUrl}profileaccess/delete/${corpId}/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AddSocialProfileAccessCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? profileMenuName = '',
    int? socialProfileVisibleYn,
    int? hideYn,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "profile_menu_name": "${escapeStringForJson(profileMenuName)}",
  "social_profile_visible_yn": ${socialProfileVisibleYn},
  "hide_yn": ${hideYn}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddSocialProfileAccess',
      apiUrl: '${baseUrl}socialprofileaccess/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchSocialProfileAccessCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchSocialProfileAccess',
      apiUrl: '${baseUrl}socialprofileaccess/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
  String? profilemenuname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].profile_menu_name''',
      ));
  int? socialprofilevisibleyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].social_profile_visible_yn''',
      ));
  int? hideyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].hide_yn''',
      ));
  String? createdat(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].created_at''',
      ));
  String? updatedat(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].updated_at''',
      ));
}

class UpdateSocialProfileAccessCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? id,
    String? profileMenuName = '',
    int? socialProfileVisibleYn,
    int? hideYn,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "profile_menu_name": "${escapeStringForJson(profileMenuName)}",
  "social_profile_visible_yn": ${socialProfileVisibleYn},
  "hide_yn": ${hideYn}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateSocialProfileAccess',
      apiUrl: '${baseUrl}socialprofileaccess/update/${corpId}/${id}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteSocialProfileAccessCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? id,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteSocialProfileAccess',
      apiUrl: '${baseUrl}socialprofileaccess/delete/${corpId}/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class EmployeeUpdateDocumentCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? id,
    String? name = '',
    String? docType = '',
    int? trackSendAlertYn,
    int? candidateViewYn,
    int? candidateEditYn,
    int? empViewYn,
    int? empEditYn,
    int? mandatoryEmployeeYn,
    int? mandatoryCandidateYn,
    int? mandatoryToConvertEmpYn,
    int? mandatoryUpcomingJoinYn,
    String? formList = '',
    String? fieldList = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "name": "${escapeStringForJson(name)}",
  "doc_type": "${escapeStringForJson(docType)}",
  "track_send_alert_yn": ${trackSendAlertYn},
  "candidate_view_yn": ${candidateViewYn},
  "candidate_edit_yn": ${candidateEditYn},
  "emp_view_yn": ${empViewYn},
  "emp_edit_yn": ${empEditYn},
  "mandatory_employee_yn": ${mandatoryEmployeeYn},
  "mandatory_candidate_yn": ${mandatoryCandidateYn},
  "mandatory_to_convert_emp_yn": ${mandatoryToConvertEmpYn},
  "mandatory_upcoming_join_yn": ${mandatoryUpcomingJoinYn},
  "form_list": "${escapeStringForJson(formList)}",
  "field_list": "${escapeStringForJson(fieldList)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'EmployeeUpdateDocument',
      apiUrl: '${baseUrl}document/update/${corpId}/${id}',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class EmployeeDeleteDocumentCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? id,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'EmployeeDeleteDocument',
      apiUrl: '${baseUrl}document/delete/${corpId}/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteCompanyDetailsByCompanyIdCall {
  Future<ApiCallResponse> call({
    String? companyId = '',
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteCompanyDetailsByCompanyId',
      apiUrl: '${baseUrl}company/delete/${companyId}/${corpId}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'company_id': companyId,
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class DeleteBusinessUnitByIdCall {
  Future<ApiCallResponse> call({
    int? businessUnitId,
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteBusinessUnitById',
      apiUrl: '${baseUrl}business_unit/delete/${corpId}/${businessUnitId}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'business_unit_id': businessUnitId,
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class DeleteDepartmentCall {
  Future<ApiCallResponse> call({
    int? departmentId,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteDepartment',
      apiUrl: '${baseUrl}department/delete/${departmentId}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'department_id': departmentId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteSubDepartmentIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? subDeptId,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteSubDepartmentId',
      apiUrl: '${baseUrl}subdepartment/delete/${corpId}/${subDeptId}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'sub_dept_id': subDeptId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteDesignationByIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? id,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteDesignationById',
      apiUrl: '${baseUrl}designation/delete/${corpId}/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class DeleteGradeByIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? gradeId,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteGradeById',
      apiUrl: '${baseUrl}grade/delete/${corpId}/${gradeId}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'grade_id': gradeId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AddRegionCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? region = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "region": "${escapeStringForJson(region)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddRegion',
      apiUrl: '${baseUrl}region/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corp_id''',
      ));
  String? region(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.region''',
      ));
}

class AllRegionCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'AllRegion',
      apiUrl: '${baseUrl}region/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? region(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].region''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class AddBranchCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? branch = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "branch": "${escapeStringForJson(branch)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddBranch',
      apiUrl: '${baseUrl}branch/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.corp_id''',
      ));
  String? branch(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.branch''',
      ));
}

class AllBranchCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'AllBranch',
      apiUrl: '${baseUrl}branch/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? branch(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].branch''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class AddSubBranchCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? subbranch = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "subbranch": "${escapeStringForJson(subbranch)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddSubBranch',
      apiUrl: '${baseUrl}subbranch/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.corp_id''',
      ));
  String? subbranch(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.subbranch''',
      ));
}

class AllSubBranchCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'AllSubBranch',
      apiUrl: '${baseUrl}subbranch/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? subbranch(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].subbranch''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class AddEmploymentTypeCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? emptype = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "emptype": "${escapeStringForJson(emptype)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddEmploymentType',
      apiUrl: '${baseUrl}employment-type/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.corp_id''',
      ));
  String? emptype(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.emptype''',
      ));
}

class AllEmploymentTypeCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'AllEmploymentType',
      apiUrl: '${baseUrl}employment-type/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? emptype(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].emptype''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class AddEmploymentStatusCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empStatus = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "emp_status": "${escapeStringForJson(empStatus)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddEmploymentStatus',
      apiUrl: '${baseUrl}employment-status/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.corp_id''',
      ));
  String? empstatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.emp_status''',
      ));
}

class AllEmploymentStatusCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'AllEmploymentStatus',
      apiUrl: '${baseUrl}employment-status/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List<String>? empstatus(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].emp_status''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
}

class AddConfirmationStatusCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? confirmationStatus = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "confirmation_status": "${escapeStringForJson(confirmationStatus)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddConfirmationStatus',
      apiUrl: '${baseUrl}confirmation-status/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.corp_id''',
      ));
  String? confirmationstatus(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.confirmation_status''',
      ));
}

class AllConfirmationStatusByCorpIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'AllConfirmationStatusByCorpId',
      apiUrl: '${baseUrl}confirmation-status/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? confirmationstatus(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].confirmation_status''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class AddRelationCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? relationName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "relation_name": "${escapeStringForJson(relationName)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddRelation',
      apiUrl: '${baseUrl}relation/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AllRelationsByCorpIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'AllRelationsByCorpId',
      apiUrl: '${baseUrl}relation/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? relationname(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].relation_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class AddCorporateCall {
  Future<ApiCallResponse> call({
    String? corpIdName = '',
    String? createdDate = '',
    int? activeYn = 1,
    int? oneTimePaymentYn = 0,
    int? subscriptionYn = 1,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id_name": "${escapeStringForJson(corpIdName)}",
  "created_date": "${escapeStringForJson(createdDate)}",
  "active_yn": ${activeYn},
  "one_time_payment_yn": ${oneTimePaymentYn},
  "subscription_yn": ${subscriptionYn}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddCorporate',
      apiUrl: '${baseUrl}corporateid/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? corpidname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corp_id_name''',
      ));
  String? createddate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.created_date''',
      ));
  int? activeyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.active_yn''',
      ));
  int? onetimepaymentyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.one_time_payment_yn''',
      ));
  int? subscriptionyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.subscription_yn''',
      ));
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.id''',
      ));
}

class FetchCorporateIdCall {
  Future<ApiCallResponse> call({
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchCorporateId',
      apiUrl: '${baseUrl}corporateid/all',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  String? corpidname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id_name''',
      ));
  String? createddate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].created_date''',
      ));
  int? activeyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].active_yn''',
      ));
  int? onetimepaymentyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].one_time_payment_yn''',
      ));
  int? subscriptionyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].subscription_yn''',
      ));
}

class DeleteIndustryCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? industryId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteIndustry',
      apiUrl: '${baseUrl}industry/delete/${corpId}/${industryId}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'industry_id': industryId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AddRoleCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? roleName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "role_name": "${escapeStringForJson(roleName)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddRole',
      apiUrl: '${baseUrl}role/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AllRolesByCorpIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'AllRolesByCorpId',
      apiUrl: '${baseUrl}role/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? rolename(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].role_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class AddEmployeeAssignedRolesCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? roleName = '',
    String? employeeName = '',
    String? empcode = '',
    String? companyNames = '',
    String? businessUnit = '',
    String? department = '',
    String? subDepartmentNames = '',
    String? designation = '',
    String? grade = '',
    String? level = '',
    String? region = '',
    String? branch = '',
    String? subBranch = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "role_name": "${escapeStringForJson(roleName)}",
  "employee_name": "${escapeStringForJson(employeeName)}",
  "empcode": "${escapeStringForJson(empcode)}",
  "company_names": "${escapeStringForJson(companyNames)}",
  "business_unit": "${escapeStringForJson(businessUnit)}",
  "department": "${escapeStringForJson(department)}",
  "sub_department_names": "${escapeStringForJson(subDepartmentNames)}",
  "designation": "${escapeStringForJson(designation)}",
  "grade": "${escapeStringForJson(grade)}",
  "level": "${escapeStringForJson(level)}",
  "region": "${escapeStringForJson(region)}",
  "branch": "${escapeStringForJson(branch)}",
  "sub_branch": "${escapeStringForJson(subBranch)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddEmployeeAssignedRoles',
      apiUrl: '${baseUrl}employee-assigned-role/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  List<String>? skippedempcodes(dynamic response) => (getJsonField(
        response,
        r'''$.skipped_empcodes''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
}

class UpdateEmployeeAssignedRolesCall {
  Future<ApiCallResponse> call({
    int? id,
    String? corpId = '',
    String? roleName = '',
    String? employeeName = '',
    String? empcode = '',
    String? companyNames = '',
    String? businessUnit = '',
    String? department = '',
    String? subDepartmentNames = '',
    String? designation = '',
    String? grade = '',
    String? level = '',
    String? region = '',
    String? branch = '',
    String? subBranch = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "role_name": "${escapeStringForJson(roleName)}",
  "employee_name": "${escapeStringForJson(employeeName)}",
  "empcode": "${escapeStringForJson(empcode)}",
  "company_names": "${escapeStringForJson(companyNames)}",
  "business_unit": "${escapeStringForJson(businessUnit)}",
  "department": "${escapeStringForJson(department)}",
  "sub_department_names": "${escapeStringForJson(subDepartmentNames)}",
  "designation": "${escapeStringForJson(designation)}",
  "grade": "${escapeStringForJson(grade)}",
  "level": "${escapeStringForJson(level)}",
  "region": "${escapeStringForJson(region)}",
  "branch": "${escapeStringForJson(branch)}",
  "sub_branch": "${escapeStringForJson(subBranch)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateEmployeeAssignedRoles',
      apiUrl: '${baseUrl}employee-assigned-role/update/${corpId}/${id}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchAllEmployeeAssignedRolesByCorpIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchAllEmployeeAssignedRolesByCorpId',
      apiUrl: '${baseUrl}employee-assigned-role/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  String? rolename(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].role_name''',
      ));
  List? nestedData(dynamic response) => getJsonField(
        response,
        r'''$.data[:].data''',
        true,
      ) as List?;
  List<String>? employeename(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].data[:].employee_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? empcode(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].data[:].empcode''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? companynames(dynamic response) => getJsonField(
        response,
        r'''$.data[:].data[:].company_names''',
        true,
      ) as List?;
  List? businessunit(dynamic response) => getJsonField(
        response,
        r'''$.data[:].data[:].business_unit''',
        true,
      ) as List?;
  List? department(dynamic response) => getJsonField(
        response,
        r'''$.data[:].data[:].department''',
        true,
      ) as List?;
  List? subdepartmentnames(dynamic response) => getJsonField(
        response,
        r'''$.data[:].data[:].sub_department_names''',
        true,
      ) as List?;
  List? designation(dynamic response) => getJsonField(
        response,
        r'''$.data[:].data[:].designation''',
        true,
      ) as List?;
  List? grade(dynamic response) => getJsonField(
        response,
        r'''$.data[:].data[:].grade''',
        true,
      ) as List?;
  List? level(dynamic response) => getJsonField(
        response,
        r'''$.data[:].data[:].level''',
        true,
      ) as List?;
  List? region(dynamic response) => getJsonField(
        response,
        r'''$.data[:].data[:].region''',
        true,
      ) as List?;
  List? branch(dynamic response) => getJsonField(
        response,
        r'''$.data[:].data[:].branch''',
        true,
      ) as List?;
  List? subbranch(dynamic response) => getJsonField(
        response,
        r'''$.data[:].data[:].sub_branch''',
        true,
      ) as List?;
}

class FetchEmployeeDetailsWithEmpCodeByCorpIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchEmployeeDetailsWithEmpCodeByCorpId',
      apiUrl: '${baseUrl}employee-details/by-corp/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? empcode(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].emp_code''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? fullname(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].full_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class AddLevelCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? level = '',
    int? activeYN,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "level": "${escapeStringForJson(level)}",
  "activeYN": ${activeYN}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddLevel',
      apiUrl: '${baseUrl}level/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic? level(dynamic response) => getJsonField(
        response,
        r'''$.level''',
      );
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class FetchAllLevelsByCorpIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchAllLevelsByCorpId',
      apiUrl: '${baseUrl}level/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? level(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].level''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? activeYN(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].activeYN''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
}

class DeleteLevelByCorpIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? id,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteLevelByCorpId',
      apiUrl: '${baseUrl}level/delete/${corpId}/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AddWorkflowNameCall {
  Future<ApiCallResponse> call({
    String? corpid = '',
    String? workflow = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpid": "${escapeStringForJson(corpid)}",
  "workflow": "${escapeStringForJson(workflow)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddWorkflowName',
      apiUrl: '${baseUrl}workflow/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class FetchWorkFlowNameCall {
  Future<ApiCallResponse> call({
    String? corpid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchWorkFlowName',
      apiUrl: '${baseUrl}workflow/${corpid}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpid': corpid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corpid''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? workflow(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].workflow''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class DeleteWorkFlowNameCall {
  Future<ApiCallResponse> call({
    String? corpid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteWorkFlowName',
      apiUrl: '${baseUrl}workflow/delete/${corpid}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpid': corpid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AddRequestTypeCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? requestTypeName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "request_type_name": "${escapeStringForJson(requestTypeName)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddRequestType',
      apiUrl: '${baseUrl}requesttype/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
}

class DeleteRequestTypeCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteRequestType',
      apiUrl: '${baseUrl}requesttype/delete/${corpId}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchRequestTypeCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchRequestType',
      apiUrl: '${baseUrl}requesttype/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? requesttypename(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].request_type_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class AddApproverCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? workflowName = '',
    String? requestType = '',
    int? workflowRecruitmentYn,
    int? workflowWorkforceYn,
    int? workflowOfficetimeYn,
    int? workflowPayrollYn,
    int? workflowExpenseYn,
    int? workflowPerformanceYn,
    int? workflowAssetYn,
    String? approver = '',
    int? intimationYN,
    String? dueDay = '',
    String? turnaroundTime = '',
    int? activeYn = 1,
    String? puid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "puid": "${escapeStringForJson(puid)}",
  "corp_id": "${escapeStringForJson(corpId)}",
  "workflow_name": "${escapeStringForJson(workflowName)}",
  "request_type": "${escapeStringForJson(requestType)}",
  "workflow_recruitment_yn": ${workflowRecruitmentYn},
  "workflow_workforce_yn": ${workflowWorkforceYn},
  "workflow_officetime_yn": ${workflowOfficetimeYn},
  "workflow_payroll_yn": ${workflowPayrollYn},
  "workflow_expense_yn": ${workflowExpenseYn},
  "workflow_performance_yn": ${workflowPerformanceYn},
  "workflow_asset_yn": ${workflowAssetYn},
  "approver": "${escapeStringForJson(approver)}",
  "intimationYN": ${intimationYN},
  "due_day": "${escapeStringForJson(dueDay)}",
  "turnaround_time": "${escapeStringForJson(turnaroundTime)}",
  "active_yn": ${activeYn}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddApprover',
      apiUrl: '${baseUrl}approver/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteApproverCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteApprover',
      apiUrl: '${baseUrl}approver/delete/${puid}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'puid': puid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchApproverCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
"puid": "${escapeStringForJson(puid)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'FetchApprover',
      apiUrl: '${baseUrl}approver/fetch',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
  String? workflowname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].workflow_name''',
      ));
  String? requesttype(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].request_type''',
      ));
  int? workflowrecruitmentyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].workflow_recruitment_yn''',
      ));
  int? workflowworkforceyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].workflow_workforce_yn''',
      ));
  int? workflowofficetimeyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].workflow_officetime_yn''',
      ));
  int? workflowpayrollyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].workflow_payroll_yn''',
      ));
  int? workflowexpenseyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].workflow_expense_yn''',
      ));
  int? workflowperformanceyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].workflow_performance_yn''',
      ));
  int? workflowassetyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].workflow_asset_yn''',
      ));
  String? approver(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].approver''',
      ));
  int? intimationYN(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].intimationYN''',
      ));
  String? dueday(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].due_day''',
      ));
  String? turnaroundtime(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].turnaround_time''',
      ));
  int? activeyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].active_yn''',
      ));
}

class AddConditionalWorkFlowCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? workflowName = '',
    String? requestType = '',
    int? workflowRecruitmentYn,
    int? workflowWorkforceYn,
    int? workflowOfficetimeYn,
    int? workflowPayrollYn,
    int? workflowExpenseYn,
    int? workflowPerformanceYn,
    int? workflowAssetYn,
    String? conditionType = '',
    String? operationType = '',
    String? value = '',
    String? roleName = '',
    int? intimationYn,
    String? dueDay = '',
    String? turaroundTime = '',
    String? puid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "puid": "${escapeStringForJson(puid)}",
  "corp_id": "${escapeStringForJson(corpId)}",
  "workflow_name": "${escapeStringForJson(workflowName)}",
  "request_type": "${escapeStringForJson(requestType)}",
  "workflow_recruitment_yn": ${workflowRecruitmentYn},
  "workflow_workforce_yn": ${workflowWorkforceYn},
  "workflow_officetime_yn": ${workflowOfficetimeYn},
  "workflow_payroll_yn": ${workflowPayrollYn},
  "workflow_expense_yn": ${workflowExpenseYn},
  "workflow_performance_yn": ${workflowPerformanceYn},
  "workflow_asset_yn": ${workflowAssetYn},
  "condition_type": "${escapeStringForJson(conditionType)}",
  "operation_type": "${escapeStringForJson(operationType)}",
  "value": "${escapeStringForJson(value)}",
  "role_name": "${escapeStringForJson(roleName)}",
  "intimationYn": ${intimationYn},
  "due_day": "${escapeStringForJson(dueDay)}",
  "turaround_time": "${escapeStringForJson(turaroundTime)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddConditionalWorkFlow',
      apiUrl: '${baseUrl}conditional-workflow/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateConditionalWorkFlowCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? workflowName = '',
    String? requestType = '',
    String? conditionType = '',
    String? operationType = '',
    String? value = '',
    String? roleName = '',
    int? intimationYn,
    String? dueDay = '',
    String? turaroundTime = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "workflow_name": "${escapeStringForJson(workflowName)}",
  "request_type": "${escapeStringForJson(requestType)}",
  "condition_type": "${escapeStringForJson(conditionType)}",
  "operation_type": "${escapeStringForJson(operationType)}",
  "value": "${escapeStringForJson(value)}",
  "role_name": "${escapeStringForJson(roleName)}",
  "intimationYn": ${intimationYn},
  "due_day": "${escapeStringForJson(dueDay)}",
  "turaround_time": "${escapeStringForJson(turaroundTime)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateConditionalWorkFlow',
      apiUrl: '${baseUrl}conditional-workflow/update/${puid}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchConditionalWorkFlowCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "puid": "${escapeStringForJson(puid)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'FetchConditionalWorkFlow',
      apiUrl: '${baseUrl}conditional-workflow/fetch',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? workflowname(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].workflow_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? requesttype(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].request_type''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? workflowrecruitmentyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].workflow_recruitment_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? workflowworkforceyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].workflow_workforce_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? workflowofficetimeyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].workflow_officetime_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? workflowpayrollyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].workflow_payroll_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? workflowexpenseyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].workflow_expense_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? workflowperformanceyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].workflow_performance_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? workflowassetyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].workflow_asset_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? conditiontype(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].condition_type''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? operationtype(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].operation_type''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? value(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].value''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? rolename(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].role_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? intimationYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].intimationYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? dueday(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].due_day''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? turaroundtime(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].turaround_time''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? rolenames(dynamic response) => getJsonField(
        response,
        r'''$.data[:].role_names''',
        true,
      ) as List?;
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
}

class DeleteConditionalWorkFlowCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteConditionalWorkFlow',
      apiUrl: '${baseUrl}conditional-workflow/delete/${puid}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'puid': puid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteEmploymentTypeCall {
  Future<ApiCallResponse> call({
    int? id,
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteEmploymentType',
      apiUrl: '${baseUrl}employment-type/delete/${corpId}/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'id': id,
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AddConditionTypeCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? conditionType = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "condition_type": "${escapeStringForJson(conditionType)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddConditionType',
      apiUrl: '${baseUrl}condition-type/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AllConditionTypeCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'AllConditionType',
      apiUrl: '${baseUrl}condition-type/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
  String? conditiontype(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].condition_type''',
      ));
}

class DeleteConditionTypeCall {
  Future<ApiCallResponse> call({
    int? id,
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteConditionType',
      apiUrl: '${baseUrl}condition-type/delete/${corpId}/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AddWorkFlowAutomationCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? workflowName = '',
    String? requestType = '',
    int? workflowRecruitmentYn,
    int? workflowWorkforceYn,
    int? workflowOfficetimeYn,
    int? workflowPayrollYn,
    int? workflowExpenseYn,
    int? workflowPerformanceYn,
    int? workflowAssetYn,
    String? description = '',
    String? flowType = '',
    String? applicability = '',
    String? advanceApplicability = '',
    String? fromDays = '',
    String? toDays = '',
    int? conditionalWorkflowYN,
    int? activeYN = 1,
    String? puid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "puid": "${escapeStringForJson(puid)}",
  "corp_id": "${escapeStringForJson(corpId)}",
  "workflow_name": "${escapeStringForJson(workflowName)}",
  "request_type": "${escapeStringForJson(requestType)}",
  "workflow_recruitment_yn": ${workflowRecruitmentYn},
  "workflow_workforce_yn": ${workflowWorkforceYn},
  "workflow_officetime_yn": ${workflowOfficetimeYn},
  "workflow_payroll_yn": ${workflowPayrollYn},
  "workflow_expense_yn": ${workflowExpenseYn},
  "workflow_performance_yn": ${workflowPerformanceYn},
  "workflow_asset_yn": ${workflowAssetYn},
  "description": "${escapeStringForJson(description)}",
  "flow_type": "${escapeStringForJson(flowType)}",
  "applicability": "${escapeStringForJson(applicability)}",
  "advance_applicability": "${escapeStringForJson(advanceApplicability)}",
  "from_days": "${escapeStringForJson(fromDays)}",
  "to_days": "${escapeStringForJson(toDays)}",
  "conditional_workflowYN": ${conditionalWorkflowYN},
  "activeYN": ${activeYN}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddWorkFlowAutomation',
      apiUrl: '${baseUrl}workflow-automation/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? workflow(dynamic response) => getJsonField(
        response,
        r'''$.workflow''',
      );
}

class FetchWorkFlowAutomationCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? workflowRecruitmentYn,
    int? workflowWorkforceYn,
    int? workflowOfficetimeYn,
    int? workflowPayrollYn,
    int? workflowExpenseYn,
    int? workflowPerformanceYn,
    int? workflowAssetYn,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "workflow_recruitment_yn": ${workflowRecruitmentYn},
  "workflow_workforce_yn": ${workflowWorkforceYn},
  "workflow_officetime_yn": ${workflowOfficetimeYn},
  "workflow_payroll_yn": ${workflowPayrollYn},
  "workflow_expense_yn": ${workflowExpenseYn},
  "workflow_performance_yn": ${workflowPerformanceYn},
  "workflow_asset_yn": ${workflowAssetYn}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'FetchWorkFlowAutomation',
      apiUrl: '${baseUrl}workflow-automation/fetch',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? totalcount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].total_count''',
      ));
  List? automation(dynamic response) => getJsonField(
        response,
        r'''$.data[:].automation''',
        true,
      ) as List?;
  List<String>? dataAutomationworkflowname(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].automation[:].workflow_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataAutomationdescription(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].automation[:].description''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataAutomationAdvanceApplicability(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].automation[:].advance_applicability''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataAutomationFromDays(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].automation[:].from_days''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataAutomationToDays(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].automation[:].to_days''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? dataAutomationConditionalWorkflowYN(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].automation[:].conditional_workflowYN''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? dataAutomationActiveYN(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].automation[:].activeYN''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List? dataAutomationApprovers(dynamic response) => getJsonField(
        response,
        r'''$.data[:].automation[:].approvers''',
        true,
      ) as List?;
  List? dataAutomationConditionalWorkflow(dynamic response) => getJsonField(
        response,
        r'''$.data[:].automation[:].conditional_workflow''',
        true,
      ) as List?;
  List<String>? dataAutomationconditionalWorkflowWorkflowname(
          dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].automation[:].conditional_workflow[:].workflow_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataAutomationConditionalWorkflowRequesttype(
          dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].automation[:].conditional_workflow[:].request_type''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataAutomationConditionalWorkflowConditionType(
          dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].automation[:].conditional_workflow[:].condition_type''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataAutomationConditionalworkflowOperationType(
          dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].automation[:].conditional_workflow[:].operation_type''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataAutomationConditionalWorkflowvalue(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].automation[:].conditional_workflow[:].value''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataAutomationConditionalWorkflowRoleName(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].automation[:].conditional_workflow[:].role_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? dataAutomationConditionalWorkflowIntimationYn(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].automation[:].conditional_workflow[:].intimationYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? dataAutomationConditionalWorkflowDueDay(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].automation[:].conditional_workflow[:].due_day''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataAutomationConditionalWorkflowTuraroundTime(
          dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].automation[:].conditional_workflow[:].turaround_time''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? dataRequestType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].request_type''',
      ));
  List<String>? dataAutomationFlowType(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].automation[:].flow_type''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataAutomationApplicability(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].automation[:].applicability''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataAutomationApprover(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].automation[:].approver''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? dataAutomationPuid(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].automation[:].puid''',
      ));
  String? dataAutomationApproversWorkFlowName(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].automation[:].approvers[:].workflow_name''',
      ));
  String? dataAutomationApproversRequestType(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].automation[:].approvers[:].request_type''',
      ));
  String? dataAutomationApproversApproverNames(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].automation[:].approvers[:].approver''',
      ));
  int? dataAutomationApproversIntimationYN(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data[:].automation[:].approvers[:].intimationYN''',
      ));
  String? dataAutomationAproversDueDay(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].automation[:].approvers[:].due_day''',
      ));
  String? dataAutomationApproversTurnAroundTime(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].automation[:].approvers[:].turnaround_time''',
      ));
  int? dataAutomationApproversActiveYn(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data[:].automation[:].approvers[:].active_yn''',
      ));
}

class GeneratePublicUidCall {
  Future<ApiCallResponse> call({
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'GeneratePublicUid',
      apiUrl: '${baseUrl}workflow-automation/generate-public-uid',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? publicuid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.public_uid''',
      ));
}

class UpdateApproverCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? corpId = '',
    String? workflowName = '',
    String? requestType = '',
    String? approver = '',
    int? intimationYN,
    String? dueDay = '',
    String? turnaroundTime = '',
    int? activeYn,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "workflow_name": "${escapeStringForJson(workflowName)}",
  "request_type": "${escapeStringForJson(requestType)}",
  "approver": "${escapeStringForJson(approver)}",
  "intimationYN": ${intimationYN},
  "due_day": "${escapeStringForJson(dueDay)}",
  "turnaround_time": "${escapeStringForJson(turnaroundTime)}",
  "active_yn": ${activeYn}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateApprover',
      apiUrl: '${baseUrl}approver/update/${corpId}/${puid}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateWorkflowAutomationCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? workflowName = '',
    String? requestType = '',
    String? description = '',
    String? flowType = '',
    String? applicability = '',
    String? advanceApplicability = '',
    String? fromDays = '',
    String? toDays = '',
    int? conditionalWorkflowYN,
    int? activeYN,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "puid": "${escapeStringForJson(puid)}",
  "workflow_name": "${escapeStringForJson(workflowName)}",
  "request_type": "${escapeStringForJson(requestType)}",
  "description": "${escapeStringForJson(description)}",
  "flow_type": "${escapeStringForJson(flowType)}",
  "applicability": "${escapeStringForJson(applicability)}",
  "advance_applicability": "${escapeStringForJson(advanceApplicability)}",
  "from_days": "${escapeStringForJson(fromDays)}",
  "to_days": "${escapeStringForJson(toDays)}",
  "conditional_workflowYN": ${conditionalWorkflowYN},
  "activeYN": ${activeYN}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateWorkflowAutomation',
      apiUrl: '${baseUrl}workflow-automation/update/${puid}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteWorkFlowAutomationCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteWorkFlowAutomation',
      apiUrl: '${baseUrl}workflow-automation/delete/${puid}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'puid': puid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AddCustomCountryCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? countryName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "country_name": "${escapeStringForJson(countryName)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddCustomCountry',
      apiUrl: '${baseUrl}custom-country/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corp_id''',
      ));
  String? countryname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.country_name''',
      ));
}

class FetchCustomCountryCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchCustomCountry',
      apiUrl: '${baseUrl}custom-country/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  List<String>? data(dynamic response) => (getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class DeleteCustomCountryCall {
  Future<ApiCallResponse> call({
    String? countryName = '',
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteCustomCountry',
      apiUrl: '${baseUrl}custom-country/delete/${corpId}/${countryName}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'country_name': countryName,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AddCustomStateCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? stateName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "state_name": "${escapeStringForJson(stateName)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddCustomState',
      apiUrl: '${baseUrl}custom-state/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corp_id''',
      ));
  String? statename(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.state_name''',
      ));
}

class FetchCustomStateCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchCustomState',
      apiUrl: '${baseUrl}custom-state/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  List<String>? data(dynamic response) => (getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class DeleteCustomStateCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? stateName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteCustomState',
      apiUrl: '${baseUrl}custom-state/delete/${corpId}/${stateName}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'state_name': stateName,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AddCustomCityCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? cityName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "city_name": "${escapeStringForJson(cityName)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddCustomCity',
      apiUrl: '${baseUrl}custom-city/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corp_id''',
      ));
  String? cityname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.city_name''',
      ));
}

class FetchCustomCityCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchCustomCity',
      apiUrl: '${baseUrl}custom-city/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  List<String>? data(dynamic response) => (getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class AddShiftPolicyWeeklyScheduleCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? puid = '',
    String? weekNo = '',
    String? dayName = '',
    String? time = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "puid": "${escapeStringForJson(puid)}",
  "week_no": "${escapeStringForJson(weekNo)}",
  "day_name": "${escapeStringForJson(dayName)}",
  "time": "${escapeStringForJson(time)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddShiftPolicyWeeklySchedule',
      apiUrl: '${baseUrl}shift-policy-weekly-schedule/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class UpdateShiftPolicyWeeklyScheduleCall {
  Future<ApiCallResponse> call({
    int? id,
    String? puid = '',
    String? weekNo = '',
    String? dayName = '',
    String? time = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "week_no": "${escapeStringForJson(weekNo)}",
  "day_name": "${escapeStringForJson(dayName)}",
  "time": "${escapeStringForJson(time)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateShiftPolicyWeeklySchedule',
      apiUrl: '${baseUrl}shift-policy-weekly-schedule/update/${puid}/${id}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteShiftPolicyWeeklyScheduleCall {
  Future<ApiCallResponse> call({
    int? id,
    String? puid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteShiftPolicyWeeklySchedule',
      apiUrl: '${baseUrl}shift-policy-weekly-schedule/delete/${puid}/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'id': id,
        'puid': puid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchShiftPolicyWeeklyScheduleCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchShiftPolicyWeeklySchedule',
      apiUrl: '${baseUrl}shift-policy-weekly-schedule/${puid}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'puid': puid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  String? dataweekno(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].week_no''',
      ));
  String? datacolor(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].color''',
      ));
  List? dataweekoffarr(dynamic response) => getJsonField(
        response,
        r'''$.data[:].weekoffarr''',
        true,
      ) as List?;
  List<int>? dataweekoffarrid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].weekoffarr[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? dataweekoffarrcorpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].weekoffarr[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataweekoffarrpuid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].weekoffarr[:].puid''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataweekoffarrweekno(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].weekoffarr[:].week_no''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataweekoffarrdayname(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].weekoffarr[:].day_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataweekoffarrtime(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].weekoffarr[:].time''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class AddShiftPolicyCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? corpId = '',
    String? shiftCode = '',
    String? shiftName = '',
    String? shiftStartTime = '',
    String? firstHalf = '',
    String? secondHalf = '',
    String? checkin = '',
    String? gracetimeEarly = '',
    String? gracetimeLate = '',
    String? absenceHalfday = '',
    String? absenceFullday = '',
    String? absenceHalfdayAbsentAftr = '',
    String? absenceFulldayAbsentAftr = '',
    String? absenceSecondhalfAbsentChckoutBefore = '',
    int? absenceShiftallowanceYn,
    int? absenceRestrictManagerBackdateYn,
    int? absenceRestrictHrBackdateYn,
    int? absenceRestrictManagerFuture,
    int? absenceRestrictHrFuture,
    int? advSettingsSihftBreakDeductionYn,
    int? advSettingsDeductTimeBeforeShiftYn,
    int? advSettingsRestrictWorkAftrCutoffYn,
    int? advSettingsVisibleInWrkplanRqstYn,
    int? defineWeeklyOffYn,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "puid": "${escapeStringForJson(puid)}",
  "corp_id": "${escapeStringForJson(corpId)}",
  "shift_code": "${escapeStringForJson(shiftCode)}",
  "shift_name": "${escapeStringForJson(shiftName)}",
  "shift_start_time": "${escapeStringForJson(shiftStartTime)}",
  "first_half": "${escapeStringForJson(firstHalf)}",
  "second_half": "${escapeStringForJson(secondHalf)}",
  "checkin": "${escapeStringForJson(checkin)}",
  "gracetime_early": "${escapeStringForJson(gracetimeEarly)}",
  "gracetime_late": "${escapeStringForJson(gracetimeLate)}",
  "absence_halfday": "${escapeStringForJson(absenceHalfday)}",
  "absence_fullday": "${escapeStringForJson(absenceFullday)}",
  "absence_halfday_absent_aftr": "${escapeStringForJson(absenceHalfdayAbsentAftr)}",
  "absence_fullday_absent_aftr": "${escapeStringForJson(absenceFulldayAbsentAftr)}",
  "absence_secondhalf_absent_chckout_before": "${escapeStringForJson(absenceSecondhalfAbsentChckoutBefore)}",
  "absence_shiftallowance_yn": ${absenceShiftallowanceYn},
  "absence_restrict_manager_backdate_yn": ${absenceRestrictManagerBackdateYn},
  "absence_restrict_hr_backdate_yn": ${absenceRestrictHrBackdateYn},
  "absence_restrict_manager_future": ${absenceRestrictManagerFuture},
  "absence_restrict_hr_future": ${absenceRestrictHrFuture},
  "adv_settings_sihft_break_deduction_yn": ${advSettingsSihftBreakDeductionYn},
  "adv_settings_deduct_time_before_shift_yn": ${advSettingsDeductTimeBeforeShiftYn},
  "adv_settings_restrict_work_aftr_cutoff_yn": ${advSettingsRestrictWorkAftrCutoffYn},
  "adv_settings_visible_in_wrkplan_rqst_yn": ${advSettingsVisibleInWrkplanRqstYn},
  "define_weekly_off_yn": ${defineWeeklyOffYn}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddShiftPolicy',
      apiUrl: '${baseUrl}shiftpolicy/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateShiftPolicyCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? corpId = '',
    String? shiftCode = '',
    String? shiftName = '',
    String? shiftStartTime = '',
    String? firstHalf = '',
    String? secondHalf = '',
    String? checkin = '',
    String? gracetimeEarly = '',
    String? gracetimeLate = '',
    String? absenceHalfday = '',
    String? absenceFullday = '',
    String? absenceHalfdayAbsentAftr = '',
    String? absenceFulldayAbsentAftr = '',
    String? absenceSecondhalfAbsentChckoutBefore = '',
    int? absenceShiftallowanceYn,
    int? absenceRestrictManagerBackdateYn,
    int? absenceRestrictHrBackdateYn,
    int? absenceRestrictManagerFuture,
    int? absenceRestrictHrFuture,
    int? advSettingsSihftBreakDeductionYn,
    int? advSettingsDeductTimeBeforeShiftYn,
    int? advSettingsRestrictWorkAftrCutoffYn,
    int? advSettingsVisibleInWrkplanRqstYn,
    int? defineWeeklyOffYn,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "shift_code": "${escapeStringForJson(shiftCode)}",
  "shift_name": "${escapeStringForJson(shiftName)}",
  "shift_start_time": "${escapeStringForJson(shiftStartTime)}",
  "first_half": "${escapeStringForJson(firstHalf)}",
  "second_half": "${escapeStringForJson(secondHalf)}",
  "checkin": "${escapeStringForJson(checkin)}",
  "gracetime_early": "${escapeStringForJson(gracetimeEarly)}",
  "gracetime_late": "${escapeStringForJson(gracetimeLate)}",
  "absence_halfday": "${escapeStringForJson(absenceHalfday)}",
  "absence_fullday": "${escapeStringForJson(absenceFullday)}",
  "absence_halfday_absent_aftr": "${escapeStringForJson(absenceHalfdayAbsentAftr)}",
  "absence_fullday_absent_aftr": "${escapeStringForJson(absenceFulldayAbsentAftr)}",
  "absence_secondhalf_absent_chckout_before": "${escapeStringForJson(absenceSecondhalfAbsentChckoutBefore)}",
  "absence_shiftallowance_yn": ${absenceShiftallowanceYn},
  "absence_restrict_manager_backdate_yn": ${absenceRestrictManagerBackdateYn},
  "absence_restrict_hr_backdate_yn": ${absenceRestrictHrBackdateYn},
  "absence_restrict_manager_future": ${absenceRestrictManagerFuture},
  "absence_restrict_hr_future": ${absenceRestrictHrFuture},
  "adv_settings_sihft_break_deduction_yn": ${advSettingsSihftBreakDeductionYn},
  "adv_settings_deduct_time_before_shift_yn": ${advSettingsDeductTimeBeforeShiftYn},
  "adv_settings_restrict_work_aftr_cutoff_yn": ${advSettingsRestrictWorkAftrCutoffYn},
  "adv_settings_visible_in_wrkplan_rqst_yn": ${advSettingsVisibleInWrkplanRqstYn},
  "define_weekly_off_yn": ${defineWeeklyOffYn}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateShiftPolicy',
      apiUrl: '${baseUrl}shiftpolicy/update/${corpId}/${puid}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchShiftPolicyByCorpIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchShiftPolicyByCorpId',
      apiUrl: '${baseUrl}shiftpolicy/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  String? puid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].puid''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
  String? shiftcode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].shift_code''',
      ));
  String? shiftname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].shift_name''',
      ));
  String? shiftstarttime(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].shift_start_time''',
      ));
  String? firsthalf(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].first_half''',
      ));
  String? secondhalf(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].second_half''',
      ));
  String? checkin(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].checkin''',
      ));
  String? gracetimeearly(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].gracetime_early''',
      ));
  String? gracetimelate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].gracetime_late''',
      ));
  String? absencehalfdayabsentaftr(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].absence_halfday_absent_aftr''',
      ));
  String? absencefullday(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].absence_fullday''',
      ));
  String? absencefulldayabsentaftr(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].absence_fullday_absent_aftr''',
      ));
  String? absencesecondhalfabsentchckoutbefore(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].absence_secondhalf_absent_chckout_before''',
      ));
  int? absenceshiftallowanceyn(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data[:].absence_shiftallowance_yn''',
      ));
  int? absencerestrictmanagerbackdateyn(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data[:].absence_restrict_manager_backdate_yn''',
      ));
  int? absencerestricthrbackdateyn(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data[:].absence_restrict_hr_backdate_yn''',
      ));
  int? absencerestrictmanagerfuture(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data[:].absence_restrict_manager_future''',
      ));
  int? absencerestricthrfuture(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data[:].absence_restrict_hr_future''',
      ));
  int? advsettingssihftbreakdeductionyn(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data[:].adv_settings_sihft_break_deduction_yn''',
      ));
  int? advsettingsdeducttimebeforeshiftyn(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data[:].adv_settings_deduct_time_before_shift_yn''',
      ));
  int? advsettingsrestrictworkaftrcutoffyn(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data[:].adv_settings_restrict_work_aftr_cutoff_yn''',
      ));
  int? advsettingsvisibleinwrkplanrqstyn(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data[:].adv_settings_visible_in_wrkplan_rqst_yn''',
      ));
  int? defineweeklyoffyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].define_weekly_off_yn''',
      ));
  String? absencehalfday(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].absence_halfday''',
      ));
}

class DeleteShiftPolicyCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteShiftPolicy',
      apiUrl: '${baseUrl}shiftpolicy/delete/${puid}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'puid': puid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteShiftPolicyWeeklyScheduleByPuidCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteShiftPolicyWeeklyScheduleByPuid',
      apiUrl: '${baseUrl}shift-policy-weekly-schedule/delete/${puid}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'puid': puid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class AddCheckInPolicyCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? corpId = '',
    String? policyName = '',
    int? webCheckinYn,
    int? punchesYn,
    String? punchesNo = '',
    int? restrictEmpMarkingAttndcYn,
    String? punchStartTime = '',
    String? punchEndTime = '',
    int? iPValidationYn,
    String? fromIp = '',
    String? toIp = '',
    int? webChckinRqstFrmWhatsappYn,
    int? webChckinRqstFrmTeamsYn,
    int? mobileChckinYn,
    int? photoAttdncYn,
    String? noOfPhotos = '',
    int? locationAttdncYn,
    int? advLocationTrackingYn,
    int? specificPeriodWrkLocationApprovalYn,
    String? locationApprovalDaysLimit = '',
    int? maxPunchesAllowedYn,
    String? punchesNoAllowed = '',
    int? restrictEmpAttndcYn,
    int? attdncRegularizationYn,
    int? empBckDatedAttdncRegularizationYn,
    String? empBckDatedAttdncRegularizationDays = '',
    int? mngrBckDatedRegularizationYn,
    String? mngrBckDatedRegularizationDays = '',
    int? hrBckDatedAttdncRegularizationYn,
    String? hrBckDatedAttdncRegularizationDays = '',
    String? attdncRegularizationLimitType = '',
    String? attdncRegularizationTotalLimit = '',
    int? arAftrAttdncProcessYn,
    int? futureDtdAttdncRegularizationYn,
    int? atleastOnePunchAttdncRegularizationYn,
    int? forArAttachmentYn,
    int? whatsappArRqstYn,
    int? teamsArRqstYn,
    int? arWeekOffEmpRestrictedYn,
    int? arHolidaysEmpRestrictedYn,
    int? onDutyYn,
    int? empBckDtdOndutyRqstYn,
    String? empBckDtdOndutyRqstDays = '',
    int? mngrBckDtdOndutyRqstYn,
    String? mngrBckDtdOndutyRqstDays = '',
    int? hrBckDtdOndutyRqstYn,
    String? hrBckDtdOndutyRqstDays = '',
    int? configureOverallOndutyLimitYn,
    int? projectLogTimeYn,
    int? raiseOndutyAftrAttdncProcessYn,
    int? futureDtdOndutyYn,
    int? restrictManagerOndutyBeyondLimitYn,
    int? attchmntForOdYn,
    int? whatsappOdRqstYn,
    int? teamsOdRqstYn,
    int? ondutyWeekOffEmpRestrictedYn,
    int? ondutyHolidaysEmpRestrictedYn,
    String? applicabilityType = '',
    String? applicabilityFor = '',
    String? advncApplicabilityType = '',
    String? advncApplicabilityFor = '',
    String? fromDays = '',
    String? toDays = '',
    int? restrictHrOndutyBeyondLimitYn,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "puid": "${escapeStringForJson(puid)}",
  "corp_id": "${escapeStringForJson(corpId)}",
  "policy_name": "${escapeStringForJson(policyName)}",
  "web_checkin_yn": ${webCheckinYn},
  "punches_yn": ${punchesYn},
  "punches_no": "${escapeStringForJson(punchesNo)}",
  "restrict_emp_marking_attndc_yn": ${restrictEmpMarkingAttndcYn},
  "punch_start_time": "${escapeStringForJson(punchStartTime)}",
  "punch_end_time": "${escapeStringForJson(punchEndTime)}",
  "IP_validation_yn": ${iPValidationYn},
  "from_ip": "${escapeStringForJson(fromIp)}",
  "to_ip": "${escapeStringForJson(toIp)}",
  "web_chckin_rqst_frm_whatsapp_yn": ${webChckinRqstFrmWhatsappYn},
  "web_chckin_rqst_frm_teams_yn": ${webChckinRqstFrmTeamsYn},
  "mobile_chckin_yn": ${mobileChckinYn},
  "photo_attdnc_yn": ${photoAttdncYn},
  "no_of_photos": "${escapeStringForJson(noOfPhotos)}",
  "location_attdnc_yn": ${locationAttdncYn},
  "adv_location_tracking_yn": ${advLocationTrackingYn},
  "specific_period_wrk_location_approval_yn": ${specificPeriodWrkLocationApprovalYn},
  "location_approval_days_limit": "${escapeStringForJson(locationApprovalDaysLimit)}",
  "max_punches_allowed_yn": ${maxPunchesAllowedYn},
  "punches_no_allowed": "${escapeStringForJson(punchesNoAllowed)}",
  "restrict_emp_attndc_yn": ${restrictEmpAttndcYn},
  "attdnc_regularization_yn": ${attdncRegularizationYn},
  "emp_bck_dated_attdnc_regularization_yn": ${empBckDatedAttdncRegularizationYn},
  "emp_bck_dated_attdnc_regularization_days": "${escapeStringForJson(empBckDatedAttdncRegularizationDays)}",
  "mngr_bck_dated_regularization_yn": ${mngrBckDatedRegularizationYn},
  "mngr_bck_dated_regularization_days": "${escapeStringForJson(mngrBckDatedRegularizationDays)}",
  "hr_bck_dated_attdnc_regularization_yn": ${hrBckDatedAttdncRegularizationYn},
  "hr_bck_dated_attdnc_regularization_days": "${escapeStringForJson(hrBckDatedAttdncRegularizationDays)}",
  "attdnc_regularization_limit_type": "${escapeStringForJson(attdncRegularizationLimitType)}",
  "attdnc_regularization_total_limit": "${escapeStringForJson(attdncRegularizationTotalLimit)}",
  "ar_aftr_attdnc_process_yn": ${arAftrAttdncProcessYn},
  "future_dtd_attdnc_regularization_yn": ${futureDtdAttdncRegularizationYn},
  "atleast_one_punch_attdnc_regularization_yn": ${atleastOnePunchAttdncRegularizationYn},
  "for_ar_attachment_yn": ${forArAttachmentYn},
  "whatsapp_ar_rqst_yn": ${whatsappArRqstYn},
  "teams_ar_rqst_yn": ${teamsArRqstYn},
  "ar_week_off_emp_restricted_yn": ${arWeekOffEmpRestrictedYn},
  "ar_holidays_emp_restricted_yn": ${arHolidaysEmpRestrictedYn},
  "on_duty_yn": ${onDutyYn},
  "emp_bck_dtd_onduty_rqst_yn": ${empBckDtdOndutyRqstYn},
  "emp_bck_dtd_onduty_rqst_days": "${escapeStringForJson(empBckDtdOndutyRqstDays)}",
  "mngr_bck_dtd_onduty_rqst_yn": ${mngrBckDtdOndutyRqstYn},
  "mngr_bck_dtd_onduty_rqst_days": "${escapeStringForJson(mngrBckDtdOndutyRqstDays)}",
  "hr_bck_dtd_onduty_rqst_yn": ${hrBckDtdOndutyRqstYn},
  "hr_bck_dtd_onduty_rqst_days": "${escapeStringForJson(hrBckDtdOndutyRqstDays)}",
  "configure_overall_onduty_limit_yn": ${configureOverallOndutyLimitYn},
  "project_log_time_yn": ${projectLogTimeYn},
  "raise_onduty_aftr_attdnc_process_yn": ${raiseOndutyAftrAttdncProcessYn},
  "future_dtd_onduty_yn": ${futureDtdOndutyYn},
  "restrict_manager_onduty_beyond_limit_yn": ${restrictManagerOndutyBeyondLimitYn},
  "restrict_hr_onduty_beyond_limit_yn": ${restrictHrOndutyBeyondLimitYn},
  "attchmnt_for_od_yn": ${attchmntForOdYn},
  "whatsapp_od_rqst_yn": ${whatsappOdRqstYn},
  "teams_od_rqst_yn": ${teamsOdRqstYn},
  "onduty_week_off_emp_restricted_yn": ${ondutyWeekOffEmpRestrictedYn},
  "onduty_holidays_emp_restricted_yn": ${ondutyHolidaysEmpRestrictedYn},
  "applicability_type": "${escapeStringForJson(applicabilityType)}",
  "applicability_for": "${escapeStringForJson(applicabilityFor)}",
  "advnc_applicability_type": "${escapeStringForJson(advncApplicabilityType)}",
  "advnc_applicability_for": "${escapeStringForJson(advncApplicabilityFor)}",
  "from_days": "${escapeStringForJson(fromDays)}",
  "to_days": "${escapeStringForJson(toDays)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddCheckInPolicy',
      apiUrl: '${baseUrl}checkin-policy/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
}

class UpdateCheckInPolicyCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? corpId = '',
    String? policyName = '',
    int? webCheckinYn,
    int? punchesYn,
    String? punchesNo = '',
    int? restrictEmpMarkingAttndcYn,
    String? punchStartTime = '',
    String? punchEndTime = '',
    int? iPValidationYn,
    String? fromIp = '',
    String? toIp = '',
    int? webChckinRqstFrmWhatsappYn,
    int? webChckinRqstFrmTeamsYn,
    int? mobileChckinYn,
    int? photoAttdncYn,
    String? noOfPhotos = '',
    int? locationAttdncYn,
    int? advLocationTrackingYn,
    int? specificPeriodWrkLocationApprovalYn,
    String? locationApprovalDaysLimit = '',
    int? maxPunchesAllowedYn,
    String? punchesNoAllowed = '',
    int? restrictEmpAttndcYn,
    int? attdncRegularizationYn,
    int? empBckDatedAttdncRegularizationYn,
    String? empBckDatedAttdncRegularizationDays = '',
    int? mngrBckDatedRegularizationYn,
    String? mngrBckDatedRegularizationDays = '',
    int? hrBckDatedAttdncRegularizationYn,
    String? hrBckDatedAttdncRegularizationDays = '',
    String? attdncRegularizationLimitType = '',
    String? attdncRegularizationTotalLimit = '',
    int? arAftrAttdncProcessYn,
    int? futureDtdAttdncRegularizationYn,
    int? atleastOnePunchAttdncRegularizationYn,
    int? forArAttachmentYn,
    int? whatsappArRqstYn,
    int? teamsArRqstYn,
    int? arWeekOffEmpRestrictedYn,
    int? arHolidaysEmpRestrictedYn,
    int? onDutyYn,
    int? empBckDtdOndutyRqstYn,
    String? empBckDtdOndutyRqstDays = '',
    int? mngrBckDtdOndutyRqstYn,
    String? mngrBckDtdOndutyRqstDays = '',
    int? hrBckDtdOndutyRqstYn,
    String? hrBckDtdOndutyRqstDays = '',
    int? configureOverallOndutyLimitYn,
    int? projectLogTimeYn,
    int? raiseOndutyAftrAttdncProcessYn,
    int? futureDtdOndutyYn,
    int? restrictManagerOndutyBeyondLimitYn,
    int? attchmntForOdYn,
    int? whatsappOdRqstYn,
    int? teamsOdRqstYn,
    int? ondutyWeekOffEmpRestrictedYn,
    int? ondutyHolidaysEmpRestrictedYn,
    String? applicabilityType = '',
    String? applicabilityFor = '',
    String? advncApplicabilityType = '',
    String? advncApplicabilityFor = '',
    String? fromDays = '',
    String? toDays = '',
    int? restrictHrOndutyBeyondLimitYn,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "puid": "${escapeStringForJson(puid)}",
  "corp_id": "${escapeStringForJson(corpId)}",
  "policy_name": "${escapeStringForJson(policyName)}",
  "web_checkin_yn": ${webCheckinYn},
  "punches_yn": ${punchesYn},
  "punches_no": "${escapeStringForJson(punchesNo)}",
  "restrict_emp_marking_attndc_yn": ${restrictEmpMarkingAttndcYn},
  "punch_start_time": "${escapeStringForJson(punchStartTime)}",
  "punch_end_time": "${escapeStringForJson(punchEndTime)}",
  "IP_validation_yn": ${iPValidationYn},
  "from_ip": "${escapeStringForJson(fromIp)}",
  "to_ip": "${escapeStringForJson(toIp)}",
  "web_chckin_rqst_frm_whatsapp_yn": ${webChckinRqstFrmWhatsappYn},
  "web_chckin_rqst_frm_teams_yn": ${webChckinRqstFrmTeamsYn},
  "mobile_chckin_yn": ${mobileChckinYn},
  "photo_attdnc_yn": ${photoAttdncYn},
  "no_of_photos": "${escapeStringForJson(noOfPhotos)}",
  "location_attdnc_yn": ${locationAttdncYn},
  "adv_location_tracking_yn": ${advLocationTrackingYn},
  "specific_period_wrk_location_approval_yn": ${specificPeriodWrkLocationApprovalYn},
  "location_approval_days_limit": "${escapeStringForJson(locationApprovalDaysLimit)}",
  "max_punches_allowed_yn": ${maxPunchesAllowedYn},
  "punches_no_allowed": "${escapeStringForJson(punchesNoAllowed)}",
  "restrict_emp_attndc_yn": ${restrictEmpAttndcYn},
  "attdnc_regularization_yn": ${attdncRegularizationYn},
  "emp_bck_dated_attdnc_regularization_yn": ${empBckDatedAttdncRegularizationYn},
  "emp_bck_dated_attdnc_regularization_days": "${escapeStringForJson(empBckDatedAttdncRegularizationDays)}",
  "mngr_bck_dated_regularization_yn": ${mngrBckDatedRegularizationYn},
  "mngr_bck_dated_regularization_days": "${escapeStringForJson(mngrBckDatedRegularizationDays)}",
  "hr_bck_dated_attdnc_regularization_yn": ${hrBckDatedAttdncRegularizationYn},
  "hr_bck_dated_attdnc_regularization_days": "${escapeStringForJson(hrBckDatedAttdncRegularizationDays)}",
  "attdnc_regularization_limit_type": "${escapeStringForJson(attdncRegularizationLimitType)}",
  "attdnc_regularization_total_limit": "${escapeStringForJson(attdncRegularizationTotalLimit)}",
  "ar_aftr_attdnc_process_yn": ${arAftrAttdncProcessYn},
  "future_dtd_attdnc_regularization_yn": ${futureDtdAttdncRegularizationYn},
  "atleast_one_punch_attdnc_regularization_yn": ${atleastOnePunchAttdncRegularizationYn},
  "for_ar_attachment_yn": ${forArAttachmentYn},
  "whatsapp_ar_rqst_yn": ${whatsappArRqstYn},
  "teams_ar_rqst_yn": ${teamsArRqstYn},
  "ar_week_off_emp_restricted_yn": ${arWeekOffEmpRestrictedYn},
  "ar_holidays_emp_restricted_yn": ${arHolidaysEmpRestrictedYn},
  "on_duty_yn": ${onDutyYn},
  "emp_bck_dtd_onduty_rqst_yn": ${empBckDtdOndutyRqstYn},
  "emp_bck_dtd_onduty_rqst_days": "${escapeStringForJson(empBckDtdOndutyRqstDays)}",
  "mngr_bck_dtd_onduty_rqst_yn": ${mngrBckDtdOndutyRqstYn},
  "mngr_bck_dtd_onduty_rqst_days": "${escapeStringForJson(mngrBckDtdOndutyRqstDays)}",
  "hr_bck_dtd_onduty_rqst_yn": ${hrBckDtdOndutyRqstYn},
  "hr_bck_dtd_onduty_rqst_days": "${escapeStringForJson(hrBckDtdOndutyRqstDays)}",
  "configure_overall_onduty_limit_yn": ${configureOverallOndutyLimitYn},
  "project_log_time_yn": ${projectLogTimeYn},
  "raise_onduty_aftr_attdnc_process_yn": ${raiseOndutyAftrAttdncProcessYn},
  "future_dtd_onduty_yn": ${futureDtdOndutyYn},
  "restrict_manager_onduty_beyond_limit_yn": ${restrictManagerOndutyBeyondLimitYn},
"restrict_hr_onduty_beyond_limit_yn": ${restrictHrOndutyBeyondLimitYn},
  "attchmnt_for_od_yn": ${attchmntForOdYn},
  "whatsapp_od_rqst_yn": ${whatsappOdRqstYn},
  "teams_od_rqst_yn": ${teamsOdRqstYn},
  "onduty_week_off_emp_restricted_yn": ${ondutyWeekOffEmpRestrictedYn},
  "onduty_holidays_emp_restricted_yn": ${ondutyHolidaysEmpRestrictedYn},
  "applicability_type": "${escapeStringForJson(applicabilityType)}",
  "applicability_for": "${escapeStringForJson(applicabilityFor)}",
  "advnc_applicability_type": "${escapeStringForJson(advncApplicabilityType)}",
  "advnc_applicability_for": "${escapeStringForJson(advncApplicabilityFor)}",
  "from_days": "${escapeStringForJson(fromDays)}",
  "to_days": "${escapeStringForJson(toDays)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateCheckInPolicy',
      apiUrl: '${baseUrl}checkin-policy/update/${puid}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchCheckInPolicyCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchCheckInPolicy',
      apiUrl: '${baseUrl}checkin-policy/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? puid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].puid''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? policyname(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].policy_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? webcheckinyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].web_checkin_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? punchesyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].punches_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? punchesno(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].punches_no''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? restrictempmarkingattndcyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].restrict_emp_marking_attndc_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? punchstarttime(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].punch_start_time''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? punchendtime(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].punch_end_time''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? iPvalidationyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].IP_validation_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? fromip(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].from_ip''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? toip(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].to_ip''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? webchckinrqstfrmwhatsappyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].web_chckin_rqst_frm_whatsapp_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? webchckinrqstfrmteamsyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].web_chckin_rqst_frm_teams_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? mobilechckinyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].mobile_chckin_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? photoattdncyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].photo_attdnc_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? noofphotos(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].no_of_photos''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? locationattdncyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].location_attdnc_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? advlocationtrackingyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].adv_location_tracking_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? specificperiodwrklocationapprovalyn(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].specific_period_wrk_location_approval_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? locationapprovaldayslimit(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].location_approval_days_limit''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? maxpunchesallowedyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].max_punches_allowed_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? punchesnoallowed(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].punches_no_allowed''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? restrictempattndcyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].restrict_emp_attndc_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? attdncregularizationyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].attdnc_regularization_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? empbckdatedattdncregularizationyn(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].emp_bck_dated_attdnc_regularization_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? empbckdatedattdncregularizationdays(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].emp_bck_dated_attdnc_regularization_days''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? mngrbckdatedregularizationyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].mngr_bck_dated_regularization_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? mngrbckdatedregularizationdays(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].mngr_bck_dated_regularization_days''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? hrbckdatedattdncregularizationyn(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].hr_bck_dated_attdnc_regularization_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? hrbckdatedattdncregularizationdays(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].hr_bck_dated_attdnc_regularization_days''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? attdncregularizationlimittype(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].attdnc_regularization_limit_type''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? attdncregularizationtotallimit(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].attdnc_regularization_total_limit''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? araftrattdncprocessyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].ar_aftr_attdnc_process_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? futuredtdattdncregularizationyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].future_dtd_attdnc_regularization_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? atleastonepunchattdncregularizationyn(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].atleast_one_punch_attdnc_regularization_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? forarattachmentyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].for_ar_attachment_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? whatsapparrqstyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].whatsapp_ar_rqst_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? teamsarrqstyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].teams_ar_rqst_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? arweekoffemprestrictedyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].ar_week_off_emp_restricted_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? arholidaysemprestrictedyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].ar_holidays_emp_restricted_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? ondutyyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].on_duty_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? empbckdtdondutyrqstyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].emp_bck_dtd_onduty_rqst_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? empbckdtdondutyrqstdays(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].emp_bck_dtd_onduty_rqst_days''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? mngrbckdtdondutyrqstyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].mngr_bck_dtd_onduty_rqst_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? mngrbckdtdondutyrqstdays(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].mngr_bck_dtd_onduty_rqst_days''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? hrbckdtdondutyrqstyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].hr_bck_dtd_onduty_rqst_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? hrbckdtdondutyrqstdays(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].hr_bck_dtd_onduty_rqst_days''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? configureoverallondutylimityn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].configure_overall_onduty_limit_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? projectlogtimeyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].project_log_time_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? raiseondutyaftrattdncprocessyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].raise_onduty_aftr_attdnc_process_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? futuredtdondutyyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].future_dtd_onduty_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? restrictmanagerondutybeyondlimityn(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].restrict_manager_onduty_beyond_limit_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? restricthrondutybeyondlimityn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].restrict_hr_onduty_beyond_limit_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? attchmntforodyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].attchmnt_for_od_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? whatsappodrqstyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].whatsapp_od_rqst_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? teamsodrqstyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].teams_od_rqst_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? ondutyweekoffemprestrictedyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].onduty_week_off_emp_restricted_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? ondutyholidaysemprestrictedyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].onduty_holidays_emp_restricted_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? applicabilitytype(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].applicability_type''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? applicabilityfor(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].applicability_for''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? advncapplicabilitytype(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].advnc_applicability_type''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? advncapplicabilityfor(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].advnc_applicability_for''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? fromdays(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].from_days''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? todays(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].to_days''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class DeleteCheckInPolicyCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteCheckInPolicy',
      apiUrl: '${baseUrl}checkin-policy/delete/${puid}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'puid': puid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AddLeaveTypeBasicConfigurationCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? corpid = '',
    String? leaveCode = '',
    String? leaveName = '',
    String? leaveCycleStartMonth = '',
    String? leaveCycleEndMonth = '',
    String? leaveTypeTobeCredited = '',
    String? limitDays = '',
    String? leaveType = '',
    int? encahsmentAllowedYN,
    int? isConfigurationCompletedYN,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
    "puid": "${escapeStringForJson(puid)}",
    "corpid": "${escapeStringForJson(corpid)}",
    "leaveCode": "${escapeStringForJson(leaveCode)}",
    "leaveName": "${escapeStringForJson(leaveName)}",
    "leaveCycleStartMonth": "${escapeStringForJson(leaveCycleStartMonth)}",
    "leaveCycleEndMonth": "${escapeStringForJson(leaveCycleEndMonth)}",
    "leaveTypeTobeCredited": "${escapeStringForJson(leaveTypeTobeCredited)}",
    "LimitDays": "${escapeStringForJson(limitDays)}",
    "LeaveType": "${escapeStringForJson(leaveType)}",
    "encahsmentAllowedYN": ${encahsmentAllowedYN},
    "isConfigurationCompletedYN": ${isConfigurationCompletedYN}
  }''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddLeaveTypeBasicConfiguration',
      apiUrl: '${baseUrl}leave-type-basic-configuration/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateLeaveTypeBasicConfigurationCall {
  Future<ApiCallResponse> call({
    String? leaveCode = '',
    String? leaveName = '',
    String? leaveCycleStartMonth = '',
    String? leaveCycleEndMonth = '',
    String? leaveTypeTobeCredited = '',
    String? limitDays = '',
    String? leaveType = '',
    int? encahsmentAllowedYN,
    String? puid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
    "leaveCode": "${escapeStringForJson(leaveCode)}",
    "leaveName": "${escapeStringForJson(leaveName)}",
    "leaveCycleStartMonth": "${escapeStringForJson(leaveCycleStartMonth)}",
    "leaveCycleEndMonth": "${escapeStringForJson(leaveCycleEndMonth)}",
    "leaveTypeTobeCredited": "${escapeStringForJson(leaveTypeTobeCredited)}",
    "LimitDays": "${escapeStringForJson(limitDays)}",
    "LeaveType": "${escapeStringForJson(leaveType)}",
    "encahsmentAllowedYN": ${encahsmentAllowedYN}
  }''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateLeaveTypeBasicConfiguration',
      apiUrl: '${baseUrl}leave-type-basic-configuration/update/${puid}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteLeaveTypeBasicConfigurationCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteLeaveTypeBasicConfiguration',
      apiUrl: '${baseUrl}leave-type-basic-configuration/delete/${puid}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'puid': puid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchLeaveTypeBasicConfigurationByCorpIdCall {
  Future<ApiCallResponse> call({
    String? corpid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchLeaveTypeBasicConfigurationByCorpId',
      apiUrl: '${baseUrl}leave-type-basic-configuration/all/${corpid}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpid': corpid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<String>? puid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].puid''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corpid''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? leaveCode(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].leaveCode''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? leaveName(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].leaveName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? leaveCycleStartMonth(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].leaveCycleStartMonth''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? leaveCycleEndMonth(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].leaveCycleEndMonth''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? leaveTypeTobeCredited(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].leaveTypeTobeCredited''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? limitDays(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].LimitDays''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? leaveType(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].LeaveType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? encahsmentAllowedYN(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].encahsmentAllowedYN''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? isConfigurationCompletedYN(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].isConfigurationCompletedYN''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
}

class FetchEmploymentSummaryByCorpIdCall {
  Future<ApiCallResponse> call({
    String? corpid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchEmploymentSummaryByCorpId',
      apiUrl: '${baseUrl}employment/summary-by-corp/${corpid}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpid': corpid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? companygroup(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.company_group''',
      ));
  int? totalemployees(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.total_employees''',
      ));
  int? totalactiveemployees(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.total_active_employees''',
      ));
  int? totalinactiveemployees(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.total_inactive_employees''',
      ));
  List? companies(dynamic response) => getJsonField(
        response,
        r'''$.companies''',
        true,
      ) as List?;
  List<String>? companyname(dynamic response) => (getJsonField(
        response,
        r'''$.companies[:].company_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? companiesTotalEmp(dynamic response) => (getJsonField(
        response,
        r'''$.companies[:].total_employees''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? companiesTotalActiveEmp(dynamic response) => (getJsonField(
        response,
        r'''$.companies[:].total_active_employees''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? companiesTotalInactiveEmp(dynamic response) => (getJsonField(
        response,
        r'''$.companies[:].total_inactive_employees''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.companies[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? colorcode(dynamic response) => (getJsonField(
        response,
        r'''$.companies[:].colorcode''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? colorcode2(dynamic response) => (getJsonField(
        response,
        r'''$.companies[:].colorcode2''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  int? totalPresentToday(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.total_present_today''',
      ));
  int? totalAbsentToday(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.total_absent_today''',
      ));
  List? nonRegistered(dynamic response) => getJsonField(
        response,
        r'''$.nonregistered''',
        true,
      ) as List?;
  List<String>? nonregisteredName(dynamic response) => (getJsonField(
        response,
        r'''$.nonregistered[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? nonRegisteredEmpCode(dynamic response) => (getJsonField(
        response,
        r'''$.nonregistered[:].empCode''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? nonRegisteredCompanynName(dynamic response) => (getJsonField(
        response,
        r'''$.nonregistered[:].company_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  int? nonregisteredcount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.nonregistered_count''',
      ));
  List<int>? companiesId(dynamic response) => (getJsonField(
        response,
        r'''$.companies[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? companiesTotalPresentToday(dynamic response) => (getJsonField(
        response,
        r'''$.companies[:].total_present_today''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? companiestotalAbsentToday(dynamic response) => (getJsonField(
        response,
        r'''$.companies[:].total_absent_today''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List? companiesNonRegistered(dynamic response) => getJsonField(
        response,
        r'''$.companies[:].nonregistered''',
        true,
      ) as List?;
  List<String>? companiesNonRegisteredName(dynamic response) => (getJsonField(
        response,
        r'''$.companies[:].nonregistered[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? companiesNonRegisteredEmpCode(dynamic response) =>
      (getJsonField(
        response,
        r'''$.companies[:].nonregistered[:].empCode''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? companiesNonRegisteredCompanyName(dynamic response) =>
      (getJsonField(
        response,
        r'''$.companies[:].nonregistered[:].company_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? companiesNonRegisteredCount(dynamic response) => (getJsonField(
        response,
        r'''$.companies[:].nonregistered_count''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
}

class AddLeaveTypeFullConfigurationCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? corpid = '',
    String? applicabilityType = '',
    String? applicabledEmployeeStatus = '',
    String? applicabledGender = '',
    String? leaveCreditedType = '',
    String? allowAdditionalLeaveOnJoin = '',
    String? roundOffCreditedLeaves = '',
    String? lapseLeaveYn = '',
    String? creditLeaveIfResignationPendingYn = '',
    String? empHalfDayLeaveRqstYN = '',
    String? empLeaveRqstYN = '',
    String? empMaxRqstTenureType = '',
    String? empMaxNoRqstTenure = '',
    String? empMaxRqstYearType = '',
    String? empMaxNoRqstYear = '',
    String? empMaxRqstMonthType = '',
    String? empMaxNoRqstMonth = '',
    String? empMinLeaveRequiredToRqstType = '',
    String? empMinNoLeaveRequiredToRqst = '',
    String? maxNoContiniousLeaveAllowedType = '',
    String? maxNoContionousLeaveAllowedNo = '',
    String? maxNoLeavesYearlyType = '',
    String? maxNoLeavesYearly = '',
    String? maxNoLeavesMonthlyType = '',
    String? maxNoLeavesMonthly = '',
    String? empBackDtdLeaveYn = '',
    String? empBackDtdLeaveNo = '',
    String? minDaysAdvncLeaveRqstType = '',
    String? minDaysAdvncLeaveRqstNo = '',
    String? empFutureDtdLeaveYn = '',
    String? mngrFutureDtdLeaveYn = '',
    String? hrFutureDtdLeaveYn = '',
    String? mngrBackDtdLeaveYn = '',
    String? mngrBackDtdLeaveNo = '',
    String? hrBackDtdLeaveYn = '',
    String? hrBackDtdLeaveNo = '',
    String? leaveApplctnDocRequiredYn = '',
    String? docRequiredForLeavesNoAbove = '',
    String? raiseLeaveRqstAftrAttdncProcessedYn = '',
    String? restrictLeaveRqstOnPendingResignationYn = '',
    String? restrictLeaveRqstAftrJoiningForSpecicPeriodType = '',
    String? restrictLeaveRqstAftrJoiningForSpecicPeriodDaysNo = '',
    int? excludeAbsentDaysYn,
    String? specificEmpStatusLeaveApplicableYn = '',
    int? empStatusProbationYn,
    int? empStatusConfirmedYn,
    int? empStatusResignedYn,
    String? leaveRqstApplicableType = '',
    int? applicableToGenderYn,
    int? applicabilityMaleYn,
    int? applicabilityFemaleYn,
    int? applicabilityOtherYn,
    int? enableThisLeaveBirthdayYn,
    String? birthdayLeaveAdvanceDays = '',
    String? birthdayLeavePostDays = '',
    int? weddingAnniversaryLeaveYn,
    String? weedingAnniversaryLeaveAdvanceDays = '',
    String? weddingAnniversaryLeavePostDays = '',
    String? advanceLeaveBalanceYn = '',
    String? advanceBalanceLimit = '',
    String? blockClubbingWithOtherLeavesYn = '',
    String? leaveTypes = '',
    String? leaveDonationYn = '',
    int? donateLeaveEmpYn,
    int? donateLeaveManagerYn,
    int? donateLeaveHrYn,
    String? maxAnnualLeaveDonation = '',
    String? maxCarryForwardLeavesType = '',
    String? maxCarryForwardLeavesBalance = '',
    String? carryForwardMethod = '',
    String? carryForwardMethodDays = '',
    String? nextYearBalanceUsageOfCrntYearYn = '',
    String? nextYearBalanceUsageOfCrntYearLimit = '',
    String? backdatedLeaveCancellationAfterCarryForwardYn = '',
    String? allowBackdatedLeaveAfterCarryForward = '',
    String? sendCarryForwardAlertYn = '',
    String? noOfDaysToSendAlertBeforeExpiry = '',
    String? alertMessage = '',
    String? includeWeeklyOffAsLeaveYn = '',
    String? includePostLeaveWeeklyOffYn = '',
    String? sandwichLeaveYn = '',
    String? requireAdvanceSubmissionToExcludeWeeklyOffType = '',
    String? advanceSubmissionDaysBeforeToExcludeWeeklyOff = '',
    String? holidaysInLeaveCountYn = '',
    String? includeWeekoffAndHolidayIfSpannedByLeaveYn = '',
    String? requireAdvanceSubmissionToExcludeWeekoffAndHolidayType = '',
    String? advanceSubmissionDaysBeforeToExcludeWeekoffAndHoliday = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "puid": "${escapeStringForJson(puid)}",
  "corpid": "${escapeStringForJson(corpid)}",
  "applicabilityType": "${escapeStringForJson(applicabilityType)}",
  "applicabledEmployeeStatus": "${escapeStringForJson(applicabledEmployeeStatus)}",
  "applicabledGender": "${escapeStringForJson(applicabledGender)}",
  "leaveCreditedType": "${escapeStringForJson(leaveCreditedType)}",
  "allowAdditionalLeaveOnJoin": "${escapeStringForJson(allowAdditionalLeaveOnJoin)}",
  "roundOffCreditedLeaves": "${escapeStringForJson(roundOffCreditedLeaves)}",
  "lapseLeaveYn": "${escapeStringForJson(lapseLeaveYn)}",
  "creditLeaveIfResignationPendingYn": "${escapeStringForJson(creditLeaveIfResignationPendingYn)}",
  "empHalfDayLeaveRqstYN": "${escapeStringForJson(empHalfDayLeaveRqstYN)}",
  "empLeaveRqstYN": "${escapeStringForJson(empLeaveRqstYN)}",
  "empMaxRqstTenureType": "${escapeStringForJson(empMaxRqstTenureType)}",
  "empMaxNoRqstTenure": "${escapeStringForJson(empMaxNoRqstTenure)}",
  "empMaxRqstYearType": "${escapeStringForJson(empMaxRqstYearType)}",
  "empMaxNoRqstYear": "${escapeStringForJson(empMaxNoRqstYear)}",
  "empMaxRqstMonthType": "${escapeStringForJson(empMaxRqstMonthType)}",
  "empMaxNoRqstMonth": "${escapeStringForJson(empMaxNoRqstMonth)}",
  "empMinLeaveRequiredToRqstType": "${escapeStringForJson(empMinLeaveRequiredToRqstType)}",
  "empMinNoLeaveRequiredToRqst": "${escapeStringForJson(empMinNoLeaveRequiredToRqst)}",
  "maxNoContiniousLeaveAllowedType": "${escapeStringForJson(maxNoContiniousLeaveAllowedType)}",
  "maxNoContionousLeaveAllowedNo": "${escapeStringForJson(maxNoContionousLeaveAllowedNo)}",
  "maxNoLeavesYearlyType": "${escapeStringForJson(maxNoLeavesYearlyType)}",
  "maxNoLeavesYearly": "${escapeStringForJson(maxNoLeavesYearly)}",
  "maxNoLeavesMonthlyType": "${escapeStringForJson(maxNoLeavesMonthlyType)}",
  "maxNoLeavesMonthly": "${escapeStringForJson(maxNoLeavesMonthly)}",
  "empBackDtdLeaveYn": "${escapeStringForJson(empBackDtdLeaveYn)}",
  "empBackDtdLeaveNo": "${escapeStringForJson(empBackDtdLeaveNo)}",
  "minDaysAdvncLeaveRqstType": "${escapeStringForJson(minDaysAdvncLeaveRqstType)}",
  "minDaysAdvncLeaveRqstNo": "${escapeStringForJson(minDaysAdvncLeaveRqstNo)}",
  "empFutureDtdLeaveYn": "${escapeStringForJson(empFutureDtdLeaveYn)}",
  "mngrFutureDtdLeaveYn": "${escapeStringForJson(mngrFutureDtdLeaveYn)}",
  "hrFutureDtdLeaveYn": "${escapeStringForJson(hrFutureDtdLeaveYn)}",
  "mngrBackDtdLeaveYn": "${escapeStringForJson(mngrBackDtdLeaveYn)}",
  "mngrBackDtdLeaveNo": "${escapeStringForJson(mngrBackDtdLeaveNo)}",
  "hrBackDtdLeaveYn": "${escapeStringForJson(hrBackDtdLeaveYn)}",
  "hrBackDtdLeaveNo": "${escapeStringForJson(hrBackDtdLeaveNo)}",
  "leaveApplctnDocRequiredYn": "${escapeStringForJson(leaveApplctnDocRequiredYn)}",
  "docRequiredForLeavesNoAbove": "${escapeStringForJson(docRequiredForLeavesNoAbove)}",
  "raiseLeaveRqstAftrAttdncProcessedYn": "${escapeStringForJson(raiseLeaveRqstAftrAttdncProcessedYn)}",
  "restrictLeaveRqstOnPendingResignationYn": "${escapeStringForJson(restrictLeaveRqstOnPendingResignationYn)}",
  "restrictLeaveRqstAftrJoiningForSpecicPeriodType": "${escapeStringForJson(restrictLeaveRqstAftrJoiningForSpecicPeriodType)}",
  "restrictLeaveRqstAftrJoiningForSpecicPeriodDaysNo": "${escapeStringForJson(restrictLeaveRqstAftrJoiningForSpecicPeriodDaysNo)}",
  "excludeAbsentDaysYn": ${excludeAbsentDaysYn},
  "specificEmpStatusLeaveApplicableYn": "${escapeStringForJson(specificEmpStatusLeaveApplicableYn)}",
  "empStatusProbationYn": ${empStatusProbationYn},
  "empStatusConfirmedYn": ${empStatusConfirmedYn},
  "empStatusResignedYn": ${empStatusResignedYn},
  "leaveRqstApplicableType": "${escapeStringForJson(leaveRqstApplicableType)}",
  "applicableToGenderYn": ${applicableToGenderYn},
  "applicabilityMaleYn": ${applicabilityMaleYn},
  "applicabilityFemaleYn": ${applicabilityFemaleYn},
  "applicabilityOtherYn": ${applicabilityOtherYn},
  "enableThisLeaveBirthdayYn": ${enableThisLeaveBirthdayYn},
  "birthdayLeaveAdvanceDays": "${escapeStringForJson(birthdayLeaveAdvanceDays)}",
  "birthdayLeavePostDays": "${escapeStringForJson(birthdayLeavePostDays)}",
  "weddingAnniversaryLeaveYn": ${weddingAnniversaryLeaveYn},
  "weedingAnniversaryLeaveAdvanceDays": "${escapeStringForJson(weedingAnniversaryLeaveAdvanceDays)}",
  "weddingAnniversaryLeavePostDays": "${escapeStringForJson(weddingAnniversaryLeavePostDays)}",
  "advanceLeaveBalanceYn": "${escapeStringForJson(advanceLeaveBalanceYn)}",
  "advanceBalanceLimit": "${escapeStringForJson(advanceBalanceLimit)}",
  "blockClubbingWithOtherLeavesYn": "${escapeStringForJson(blockClubbingWithOtherLeavesYn)}",
  "leaveTypes": "${escapeStringForJson(leaveTypes)}",
  "leaveDonationYn": "${escapeStringForJson(leaveDonationYn)}",
  "donateLeaveEmpYn": ${donateLeaveEmpYn},
  "donateLeaveManagerYn": ${donateLeaveManagerYn},
  "donateLeaveHrYn": ${donateLeaveHrYn},
  "maxAnnualLeaveDonation": "${escapeStringForJson(maxAnnualLeaveDonation)}",
  "maxCarryForwardLeavesType": "${escapeStringForJson(maxCarryForwardLeavesType)}",
  "maxCarryForwardLeavesBalance": "${escapeStringForJson(maxCarryForwardLeavesBalance)}",
  "carryForwardMethod": "${escapeStringForJson(carryForwardMethod)}",
  "carryForwardMethodDays": "${escapeStringForJson(carryForwardMethodDays)}",
  "nextYearBalanceUsageOfCrntYearYn": "${escapeStringForJson(nextYearBalanceUsageOfCrntYearYn)}",
  "nextYearBalanceUsageOfCrntYearLimit": "${escapeStringForJson(nextYearBalanceUsageOfCrntYearLimit)}",
  "backdatedLeaveCancellationAfterCarryForwardYn": "${escapeStringForJson(backdatedLeaveCancellationAfterCarryForwardYn)}",
  "allowBackdatedLeaveAfterCarryForward": "${escapeStringForJson(allowBackdatedLeaveAfterCarryForward)}",
  "sendCarryForwardAlertYn": "${escapeStringForJson(sendCarryForwardAlertYn)}",
  "noOfDaysToSendAlertBeforeExpiry": "${escapeStringForJson(noOfDaysToSendAlertBeforeExpiry)}",
  "alertMessage": "${escapeStringForJson(alertMessage)}",
  "includeWeeklyOffAsLeaveYn": "${escapeStringForJson(includeWeeklyOffAsLeaveYn)}",
  "includePostLeaveWeeklyOffYn": "${escapeStringForJson(includePostLeaveWeeklyOffYn)}",
  "sandwichLeaveYn": "${escapeStringForJson(sandwichLeaveYn)}",
  "requireAdvanceSubmissionToExcludeWeeklyOffType": "${escapeStringForJson(requireAdvanceSubmissionToExcludeWeeklyOffType)}",
  "advanceSubmissionDaysBeforeToExcludeWeeklyOff": "${escapeStringForJson(advanceSubmissionDaysBeforeToExcludeWeeklyOff)}",
  "holidaysInLeaveCountYn": "${escapeStringForJson(holidaysInLeaveCountYn)}",
  "includeWeekoffAndHolidayIfSpannedByLeaveYn": "${escapeStringForJson(includeWeekoffAndHolidayIfSpannedByLeaveYn)}",
  "requireAdvanceSubmissionToExcludeWeekoffAndHolidayType": "${escapeStringForJson(requireAdvanceSubmissionToExcludeWeekoffAndHolidayType)}",
  "advanceSubmissionDaysBeforeToExcludeWeekoffAndHoliday": "${escapeStringForJson(advanceSubmissionDaysBeforeToExcludeWeekoffAndHoliday)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddLeaveTypeFullConfiguration',
      apiUrl: '${baseUrl}leave-type-full-configuration/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class UpdateLeaveTypeFullConfigurationCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? applicabilityType = '',
    String? applicabledEmployeeStatus = '',
    String? applicabledGender = '',
    String? leaveCreditedType = '',
    String? allowAdditionalLeaveOnJoin = '',
    String? roundOffCreditedLeaves = '',
    String? lapseLeaveYn = '',
    String? creditLeaveIfResignationPendingYn = '',
    String? empHalfDayLeaveRqstYN = '',
    String? empLeaveRqstYN = '',
    String? empMaxRqstTenureType = '',
    String? empMaxNoRqstTenure = '',
    String? empMaxRqstYearType = '',
    String? empMaxNoRqstYear = '',
    String? empMaxRqstMonthType = '',
    String? empMaxNoRqstMonth = '',
    String? empMinLeaveRequiredToRqstType = '',
    String? empMinNoLeaveRequiredToRqst = '',
    String? maxNoContiniousLeaveAllowedType = '',
    String? maxNoContionousLeaveAllowedNo = '',
    String? maxNoLeavesYearlyType = '',
    String? maxNoLeavesYearly = '',
    String? maxNoLeavesMonthlyType = '',
    String? maxNoLeavesMonthly = '',
    String? empBackDtdLeaveYn = '',
    String? empBackDtdLeaveNo = '',
    String? minDaysAdvncLeaveRqstType = '',
    String? minDaysAdvncLeaveRqstNo = '',
    String? empFutureDtdLeaveYn = '',
    String? mngrFutureDtdLeaveYn = '',
    String? hrFutureDtdLeaveYn = '',
    String? mngrBackDtdLeaveYn = '',
    String? mngrBackDtdLeaveNo = '',
    String? hrBackDtdLeaveYn = '',
    String? hrBackDtdLeaveNo = '',
    String? leaveApplctnDocRequiredYn = '',
    String? docRequiredForLeavesNoAbove = '',
    String? raiseLeaveRqstAftrAttdncProcessedYn = '',
    String? restrictLeaveRqstOnPendingResignationYn = '',
    String? restrictLeaveRqstAftrJoiningForSpecicPeriodType = '',
    String? restrictLeaveRqstAftrJoiningForSpecicPeriodDaysNo = '',
    int? excludeAbsentDaysYn,
    String? specificEmpStatusLeaveApplicableYn = '',
    int? empStatusProbationYn,
    int? empStatusConfirmedYn,
    int? empStatusResignedYn,
    String? leaveRqstApplicableType = '',
    int? applicableToGenderYn,
    int? applicabilityMaleYn,
    int? applicabilityFemaleYn,
    int? applicabilityOtherYn,
    int? enableThisLeaveBirthdayYn,
    String? birthdayLeaveAdvanceDays = '',
    String? birthdayLeavePostDays = '',
    int? weddingAnniversaryLeaveYn,
    String? weedingAnniversaryLeaveAdvanceDays = '',
    String? weddingAnniversaryLeavePostDays = '',
    String? advanceLeaveBalanceYn = '',
    String? advanceBalanceLimit = '',
    String? blockClubbingWithOtherLeavesYn = '',
    String? leaveTypes = '',
    String? leaveDonationYn = '',
    int? donateLeaveEmpYn,
    int? donateLeaveManagerYn,
    int? donateLeaveHrYn,
    String? maxAnnualLeaveDonation = '',
    String? maxCarryForwardLeavesType = '',
    String? maxCarryForwardLeavesBalance = '',
    String? carryForwardMethod = '',
    String? carryForwardMethodDays = '',
    String? nextYearBalanceUsageOfCrntYearYn = '',
    String? nextYearBalanceUsageOfCrntYearLimit = '',
    String? backdatedLeaveCancellationAfterCarryForwardYn = '',
    String? allowBackdatedLeaveAfterCarryForward = '',
    String? sendCarryForwardAlertYn = '',
    String? noOfDaysToSendAlertBeforeExpiry = '',
    String? alertMessage = '',
    String? includeWeeklyOffAsLeaveYn = '',
    String? includePostLeaveWeeklyOffYn = '',
    String? sandwichLeaveYn = '',
    String? requireAdvanceSubmissionToExcludeWeeklyOffType = '',
    String? advanceSubmissionDaysBeforeToExcludeWeeklyOff = '',
    String? holidaysInLeaveCountYn = '',
    String? includeWeekoffAndHolidayIfSpannedByLeaveYn = '',
    String? requireAdvanceSubmissionToExcludeWeekoffAndHolidayType = '',
    String? advanceSubmissionDaysBeforeToExcludeWeekoffAndHoliday = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "applicabilityType": "${escapeStringForJson(applicabilityType)}",
  "applicabledEmployeeStatus": "${escapeStringForJson(applicabledEmployeeStatus)}",
  "applicabledGender": "${escapeStringForJson(applicabledGender)}",
  "leaveCreditedType": "${escapeStringForJson(leaveCreditedType)}",
  "allowAdditionalLeaveOnJoin": "${escapeStringForJson(allowAdditionalLeaveOnJoin)}",
  "roundOffCreditedLeaves": "${escapeStringForJson(roundOffCreditedLeaves)}",
  "lapseLeaveYn": "${escapeStringForJson(lapseLeaveYn)}",
  "creditLeaveIfResignationPendingYn": "${escapeStringForJson(creditLeaveIfResignationPendingYn)}",
  "empHalfDayLeaveRqstYN": "${escapeStringForJson(empHalfDayLeaveRqstYN)}",
  "empLeaveRqstYN": "${escapeStringForJson(empLeaveRqstYN)}",
  "empMaxRqstTenureType": "${escapeStringForJson(empMaxRqstTenureType)}",
  "empMaxNoRqstTenure": "${escapeStringForJson(empMaxNoRqstTenure)}",
  "empMaxRqstYearType": "${escapeStringForJson(empMaxRqstYearType)}",
  "empMaxNoRqstYear": "${escapeStringForJson(empMaxNoRqstYear)}",
  "empMaxRqstMonthType": "${escapeStringForJson(empMaxRqstMonthType)}",
  "empMaxNoRqstMonth": "${escapeStringForJson(empMaxNoRqstMonth)}",
  "empMinLeaveRequiredToRqstType": "${escapeStringForJson(empMinLeaveRequiredToRqstType)}",
  "empMinNoLeaveRequiredToRqst": "${escapeStringForJson(empMinNoLeaveRequiredToRqst)}",
  "maxNoContiniousLeaveAllowedType": "${escapeStringForJson(maxNoContiniousLeaveAllowedType)}",
  "maxNoContionousLeaveAllowedNo": "${escapeStringForJson(maxNoContionousLeaveAllowedNo)}",
  "maxNoLeavesYearlyType": "${escapeStringForJson(maxNoLeavesYearlyType)}",
  "maxNoLeavesYearly": "${escapeStringForJson(maxNoLeavesYearly)}",
  "maxNoLeavesMonthlyType": "${escapeStringForJson(maxNoLeavesMonthlyType)}",
  "maxNoLeavesMonthly": "${escapeStringForJson(maxNoLeavesMonthly)}",
  "empBackDtdLeaveYn": "${escapeStringForJson(empBackDtdLeaveYn)}",
  "empBackDtdLeaveNo": "${escapeStringForJson(empBackDtdLeaveNo)}",
  "minDaysAdvncLeaveRqstType": "${escapeStringForJson(minDaysAdvncLeaveRqstType)}",
  "minDaysAdvncLeaveRqstNo": "${escapeStringForJson(minDaysAdvncLeaveRqstNo)}",
  "empFutureDtdLeaveYn": "${escapeStringForJson(empFutureDtdLeaveYn)}",
  "mngrFutureDtdLeaveYn": "${escapeStringForJson(mngrFutureDtdLeaveYn)}",
  "hrFutureDtdLeaveYn": "${escapeStringForJson(hrFutureDtdLeaveYn)}",
  "mngrBackDtdLeaveYn": "${escapeStringForJson(mngrBackDtdLeaveYn)}",
  "mngrBackDtdLeaveNo": "${escapeStringForJson(mngrBackDtdLeaveNo)}",
  "hrBackDtdLeaveYn": "${escapeStringForJson(hrBackDtdLeaveYn)}",
  "hrBackDtdLeaveNo": "${escapeStringForJson(hrBackDtdLeaveNo)}",
  "leaveApplctnDocRequiredYn": "${escapeStringForJson(leaveApplctnDocRequiredYn)}",
  "docRequiredForLeavesNoAbove": "${escapeStringForJson(docRequiredForLeavesNoAbove)}",
  "raiseLeaveRqstAftrAttdncProcessedYn": "${escapeStringForJson(raiseLeaveRqstAftrAttdncProcessedYn)}",
  "restrictLeaveRqstOnPendingResignationYn": "${escapeStringForJson(restrictLeaveRqstOnPendingResignationYn)}",
  "restrictLeaveRqstAftrJoiningForSpecicPeriodType": "${escapeStringForJson(restrictLeaveRqstAftrJoiningForSpecicPeriodType)}",
  "restrictLeaveRqstAftrJoiningForSpecicPeriodDaysNo": "${escapeStringForJson(restrictLeaveRqstAftrJoiningForSpecicPeriodDaysNo)}",
  "excludeAbsentDaysYn": ${excludeAbsentDaysYn},
  "specificEmpStatusLeaveApplicableYn": "${escapeStringForJson(specificEmpStatusLeaveApplicableYn)}",
  "empStatusProbationYn": ${empStatusProbationYn},
  "empStatusConfirmedYn": ${empStatusConfirmedYn},
  "empStatusResignedYn": ${empStatusResignedYn},
  "leaveRqstApplicableType": "${escapeStringForJson(leaveRqstApplicableType)}",
  "applicableToGenderYn": ${applicableToGenderYn},
  "applicabilityMaleYn": ${applicabilityMaleYn},
  "applicabilityFemaleYn": ${applicabilityFemaleYn},
  "applicabilityOtherYn": ${applicabilityOtherYn},
  "enableThisLeaveBirthdayYn": ${enableThisLeaveBirthdayYn},
  "birthdayLeaveAdvanceDays": "${escapeStringForJson(birthdayLeaveAdvanceDays)}",
  "birthdayLeavePostDays": "${escapeStringForJson(birthdayLeavePostDays)}",
  "weddingAnniversaryLeaveYn": ${weddingAnniversaryLeaveYn},
  "weedingAnniversaryLeaveAdvanceDays": "${escapeStringForJson(weedingAnniversaryLeaveAdvanceDays)}",
  "weddingAnniversaryLeavePostDays": "${escapeStringForJson(weddingAnniversaryLeavePostDays)}",
  "advanceLeaveBalanceYn": "${escapeStringForJson(advanceLeaveBalanceYn)}",
  "advanceBalanceLimit": "${escapeStringForJson(advanceBalanceLimit)}",
  "blockClubbingWithOtherLeavesYn": "${escapeStringForJson(blockClubbingWithOtherLeavesYn)}",
  "leaveTypes": "${escapeStringForJson(leaveTypes)}",
  "leaveDonationYn": "${escapeStringForJson(leaveDonationYn)}",
  "donateLeaveEmpYn": ${donateLeaveEmpYn},
  "donateLeaveManagerYn": ${donateLeaveManagerYn},
  "donateLeaveHrYn": ${donateLeaveHrYn},
  "maxAnnualLeaveDonation": "${escapeStringForJson(maxAnnualLeaveDonation)}",
  "maxCarryForwardLeavesType": "${escapeStringForJson(maxCarryForwardLeavesType)}",
  "maxCarryForwardLeavesBalance": "${escapeStringForJson(maxCarryForwardLeavesBalance)}",
  "carryForwardMethod": "${escapeStringForJson(carryForwardMethod)}",
  "carryForwardMethodDays": "${escapeStringForJson(carryForwardMethodDays)}",
  "nextYearBalanceUsageOfCrntYearYn": "${escapeStringForJson(nextYearBalanceUsageOfCrntYearYn)}",
  "nextYearBalanceUsageOfCrntYearLimit": "${escapeStringForJson(nextYearBalanceUsageOfCrntYearLimit)}",
  "backdatedLeaveCancellationAfterCarryForwardYn": "${escapeStringForJson(backdatedLeaveCancellationAfterCarryForwardYn)}",
  "allowBackdatedLeaveAfterCarryForward": "${escapeStringForJson(allowBackdatedLeaveAfterCarryForward)}",
  "sendCarryForwardAlertYn": "${escapeStringForJson(sendCarryForwardAlertYn)}",
  "noOfDaysToSendAlertBeforeExpiry": "${escapeStringForJson(noOfDaysToSendAlertBeforeExpiry)}",
  "alertMessage": "${escapeStringForJson(alertMessage)}",
  "includeWeeklyOffAsLeaveYn": "${escapeStringForJson(includeWeeklyOffAsLeaveYn)}",
  "includePostLeaveWeeklyOffYn": "${escapeStringForJson(includePostLeaveWeeklyOffYn)}",
  "sandwichLeaveYn": "${escapeStringForJson(sandwichLeaveYn)}",
  "requireAdvanceSubmissionToExcludeWeeklyOffType": "${escapeStringForJson(requireAdvanceSubmissionToExcludeWeeklyOffType)}",
  "advanceSubmissionDaysBeforeToExcludeWeeklyOff": "${escapeStringForJson(advanceSubmissionDaysBeforeToExcludeWeeklyOff)}",
  "holidaysInLeaveCountYn": "${escapeStringForJson(holidaysInLeaveCountYn)}",
  "includeWeekoffAndHolidayIfSpannedByLeaveYn": "${escapeStringForJson(includeWeekoffAndHolidayIfSpannedByLeaveYn)}",
  "requireAdvanceSubmissionToExcludeWeekoffAndHolidayType": "${escapeStringForJson(requireAdvanceSubmissionToExcludeWeekoffAndHolidayType)}",
  "advanceSubmissionDaysBeforeToExcludeWeekoffAndHoliday": "${escapeStringForJson(advanceSubmissionDaysBeforeToExcludeWeekoffAndHoliday)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateLeaveTypeFullConfiguration',
      apiUrl: '${baseUrl}leave-type-full-configuration/update/${puid}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteLeaveTypeFullConfigurationCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteLeaveTypeFullConfiguration',
      apiUrl: '${baseUrl}leave-type-full-configuration/delete/${puid}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'puid': puid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchLeaveTypeFullConfigurationByPuidCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchLeaveTypeFullConfigurationByPuid',
      apiUrl: '${baseUrl}leave-type-full-configuration/${puid}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'puid': puid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.id''',
      ));
  String? puid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.puid''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corpid''',
      ));
  String? applicabilityType(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.applicabilityType''',
      ));
  String? applicabledEmployeeStatus(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.applicabledEmployeeStatus''',
      ));
  String? applicabledGender(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.applicabledGender''',
      ));
  String? leaveCreditedType(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.leaveCreditedType''',
      ));
  String? allowAdditionalLeaveOnJoin(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.allowAdditionalLeaveOnJoin''',
      ));
  String? roundOffCreditedLeaves(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.roundOffCreditedLeaves''',
      ));
  String? lapseLeaveYn(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.lapseLeaveYn''',
      ));
  String? creditLeaveIfResignationPendingYn(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.creditLeaveIfResignationPendingYn''',
      ));
  String? empHalfDayLeaveRqstYN(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.empHalfDayLeaveRqstYN''',
      ));
  String? empLeaveRqstYN(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.empLeaveRqstYN''',
      ));
  String? empMaxRqstTenureType(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.empMaxRqstTenureType''',
      ));
  String? empMaxNoRqstTenure(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.empMaxNoRqstTenure''',
      ));
  String? empMaxRqstYearType(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.empMaxRqstYearType''',
      ));
  String? empMaxNoRqstYear(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.empMaxNoRqstYear''',
      ));
  String? empMaxRqstMonthType(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.empMaxRqstMonthType''',
      ));
  String? empMaxNoRqstMonth(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.empMaxNoRqstMonth''',
      ));
  String? empMinLeaveRequiredToRqstType(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.empMinLeaveRequiredToRqstType''',
      ));
  String? empMinNoLeaveRequiredToRqst(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.empMinNoLeaveRequiredToRqst''',
      ));
  String? maxNoContiniousLeaveAllowedType(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.maxNoContiniousLeaveAllowedType''',
      ));
  String? maxNoContionousLeaveAllowedNo(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.maxNoContionousLeaveAllowedNo''',
      ));
  String? maxNoLeavesYearlyType(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.maxNoLeavesYearlyType''',
      ));
  String? maxNoLeavesYearly(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.maxNoLeavesYearly''',
      ));
  String? maxNoLeavesMonthlyType(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.maxNoLeavesMonthlyType''',
      ));
  String? maxNoLeavesMonthly(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.maxNoLeavesMonthly''',
      ));
  String? empBackDtdLeaveYn(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.empBackDtdLeaveYn''',
      ));
  String? empBackDtdLeaveNo(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.empBackDtdLeaveNo''',
      ));
  String? minDaysAdvncLeaveRqstType(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.minDaysAdvncLeaveRqstType''',
      ));
  String? minDaysAdvncLeaveRqstNo(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.minDaysAdvncLeaveRqstNo''',
      ));
  String? empFutureDtdLeaveYn(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.empFutureDtdLeaveYn''',
      ));
  String? mngrFutureDtdLeaveYn(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.mngrFutureDtdLeaveYn''',
      ));
  String? hrFutureDtdLeaveYn(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.hrFutureDtdLeaveYn''',
      ));
  String? mngrBackDtdLeaveYn(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.mngrBackDtdLeaveYn''',
      ));
  String? mngrBackDtdLeaveNo(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.mngrBackDtdLeaveNo''',
      ));
  String? hrBackDtdLeaveYn(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.hrBackDtdLeaveYn''',
      ));
  String? hrBackDtdLeaveNo(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.hrBackDtdLeaveNo''',
      ));
  String? leaveApplctnDocRequiredYn(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.leaveApplctnDocRequiredYn''',
      ));
  String? docRequiredForLeavesNoAbove(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.docRequiredForLeavesNoAbove''',
      ));
  String? raiseLeaveRqstAftrAttdncProcessedYn(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.raiseLeaveRqstAftrAttdncProcessedYn''',
      ));
  String? restrictLeaveRqstOnPendingResignationYn(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.restrictLeaveRqstOnPendingResignationYn''',
      ));
  String? restrictLeaveRqstAftrJoiningForSpecicPeriodType(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.restrictLeaveRqstAftrJoiningForSpecicPeriodType''',
      ));
  String? restrictLeaveRqstAftrJoiningForSpecicPeriodDaysNo(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.restrictLeaveRqstAftrJoiningForSpecicPeriodDaysNo''',
      ));
  int? excludeAbsentDaysYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.excludeAbsentDaysYn''',
      ));
  String? specificEmpStatusLeaveApplicableYn(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.specificEmpStatusLeaveApplicableYn''',
      ));
  int? empStatusProbationYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.empStatusProbationYn''',
      ));
  int? empStatusConfirmedYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.empStatusConfirmedYn''',
      ));
  int? empStatusResignedYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.empStatusResignedYn''',
      ));
  String? leaveRqstApplicableType(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.leaveRqstApplicableType''',
      ));
  int? applicableToGenderYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.applicableToGenderYn''',
      ));
  int? applicabilityMaleYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.applicabilityMaleYn''',
      ));
  int? applicabilityFemaleYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.applicabilityFemaleYn''',
      ));
  int? applicabilityOtherYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.applicabilityOtherYn''',
      ));
  int? enableThisLeaveBirthdayYn(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.enableThisLeaveBirthdayYn''',
      ));
  String? birthdayLeaveAdvanceDays(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.birthdayLeaveAdvanceDays''',
      ));
  String? birthdayLeavePostDays(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.birthdayLeavePostDays''',
      ));
  int? weddingAnniversaryLeaveYn(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.weddingAnniversaryLeaveYn''',
      ));
  String? weedingAnniversaryLeaveAdvanceDays(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.weedingAnniversaryLeaveAdvanceDays''',
      ));
  String? weddingAnniversaryLeavePostDays(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.weddingAnniversaryLeavePostDays''',
      ));
  String? advanceLeaveBalanceYn(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.advanceLeaveBalanceYn''',
      ));
  String? advanceBalanceLimit(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.advanceBalanceLimit''',
      ));
  String? blockClubbingWithOtherLeavesYn(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.blockClubbingWithOtherLeavesYn''',
      ));
  String? leaveTypes(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.leaveTypes''',
      ));
  String? leaveDonationYn(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.leaveDonationYn''',
      ));
  int? donateLeaveEmpYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.donateLeaveEmpYn''',
      ));
  int? donateLeaveManagerYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.donateLeaveManagerYn''',
      ));
  int? donateLeaveHrYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.donateLeaveHrYn''',
      ));
  String? maxAnnualLeaveDonation(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.maxAnnualLeaveDonation''',
      ));
  String? maxCarryForwardLeavesType(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.maxCarryForwardLeavesType''',
      ));
  String? maxCarryForwardLeavesBalance(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.maxCarryForwardLeavesBalance''',
      ));
  String? carryForwardMethod(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.carryForwardMethod''',
      ));
  String? carryForwardMethodDays(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.carryForwardMethodDays''',
      ));
  String? nextYearBalanceUsageOfCrntYearYn(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.nextYearBalanceUsageOfCrntYearYn''',
      ));
  String? nextYearBalanceUsageOfCrntYearLimit(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.nextYearBalanceUsageOfCrntYearLimit''',
      ));
  String? backdatedLeaveCancellationAfterCarryForwardYn(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.backdatedLeaveCancellationAfterCarryForwardYn''',
      ));
  String? allowBackdatedLeaveAfterCarryForward(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.allowBackdatedLeaveAfterCarryForward''',
      ));
  String? sendCarryForwardAlertYn(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.sendCarryForwardAlertYn''',
      ));
  String? noOfDaysToSendAlertBeforeExpiry(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.noOfDaysToSendAlertBeforeExpiry''',
      ));
  String? alertMessage(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.alertMessage''',
      ));
  String? includeWeeklyOffAsLeaveYn(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.includeWeeklyOffAsLeaveYn''',
      ));
  String? includePostLeaveWeeklyOffYn(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.includePostLeaveWeeklyOffYn''',
      ));
  String? sandwichLeaveYn(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.sandwichLeaveYn''',
      ));
  String? requireAdvanceSubmissionToExcludeWeeklyOffType(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.requireAdvanceSubmissionToExcludeWeeklyOffType''',
      ));
  String? advanceSubmissionDaysBeforeToExcludeWeeklyOff(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.advanceSubmissionDaysBeforeToExcludeWeeklyOff''',
      ));
  String? holidaysInLeaveCountYn(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.holidaysInLeaveCountYn''',
      ));
  String? includeWeekoffAndHolidayIfSpannedByLeaveYn(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.includeWeekoffAndHolidayIfSpannedByLeaveYn''',
      ));
  String? requireAdvanceSubmissionToExcludeWeekoffAndHolidayType(
          dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.requireAdvanceSubmissionToExcludeWeekoffAndHolidayType''',
      ));
  String? advanceSubmissionDaysBeforeToExcludeWeekoffAndHoliday(
          dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.advanceSubmissionDaysBeforeToExcludeWeekoffAndHoliday''',
      ));
}

class AddLeavePolicyCall {
  Future<ApiCallResponse> call({
    String? corpid = '',
    String? puid = '',
    String? policyName = '',
    String? description = '',
    String? leaveType = '',
    String? applicabilityType = '',
    String? applicabilityOn = '',
    String? advanceApplicabilityType = '',
    String? advanceApplicabilityOn = '',
    String? fromDays = '',
    String? toDays = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpid": "${escapeStringForJson(corpid)}",
  "puid": "${escapeStringForJson(puid)}",
  "policyName": "${escapeStringForJson(policyName)}",
  "description": "${escapeStringForJson(description)}",
  "leaveType": "${escapeStringForJson(leaveType)}",
  "applicabilityType": "${escapeStringForJson(applicabilityType)}",
  "applicabilityOn": "${escapeStringForJson(applicabilityOn)}",
  "advanceApplicabilityType": "${escapeStringForJson(advanceApplicabilityType)}",
  "advanceApplicabilityOn": "${escapeStringForJson(advanceApplicabilityOn)}",
  "fromDays": "${escapeStringForJson(fromDays)}",
  "toDays": "${escapeStringForJson(toDays)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddLeavePolicy',
      apiUrl: '${baseUrl}leave-policy/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateLeavePolicyCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? policyName = '',
    String? description = '',
    String? leaveType = '',
    String? applicabilityType = '',
    String? applicabilityOn = '',
    String? advanceApplicabilityType = '',
    String? advanceApplicabilityOn = '',
    String? fromDays = '',
    String? toDays = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "policyName": "${escapeStringForJson(policyName)}",
  "description": "${escapeStringForJson(description)}",
  "leaveType": "${escapeStringForJson(leaveType)}",
  "applicabilityType": "${escapeStringForJson(applicabilityType)}",
  "applicabilityOn": "${escapeStringForJson(applicabilityOn)}",
  "advanceApplicabilityType": "${escapeStringForJson(advanceApplicabilityType)}",
  "advanceApplicabilityOn": "${escapeStringForJson(advanceApplicabilityOn)}",
  "fromDays": "${escapeStringForJson(fromDays)}",
  "toDays": "${escapeStringForJson(toDays)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateLeavePolicy',
      apiUrl: '${baseUrl}leave-policy/update/${puid}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteLeavePolicyCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteLeavePolicy',
      apiUrl: '${baseUrl}leave-policy/delete/${puid}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'puid': puid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchLeavePolicyByCorpIdCall {
  Future<ApiCallResponse> call({
    String? corpid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchLeavePolicyByCorpId',
      apiUrl: '${baseUrl}leave-policy/by-corpid/${corpid}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpid': corpid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corpid''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? puid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].puid''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? policyName(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].policyName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? description(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].description''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? leaveType(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].leaveType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? applicabilityType(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].applicabilityType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? applicabilityOn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].applicabilityOn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? advanceApplicabilityType(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].advanceApplicabilityType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? advanceApplicabilityOn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].advanceApplicabilityOn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? fromDays(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].fromDays''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? toDays(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].toDays''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class AddUpdateComponentTypeCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? componentType = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpId": "${escapeStringForJson(corpId)}",
  "componentType": "${escapeStringForJson(componentType)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddUpdateComponentType',
      apiUrl: '${baseUrl}component-type/add-or-update',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class FetchComponentTypeCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchComponentType',
      apiUrl: '${baseUrl}component-type/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? componentType(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].componentType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? corpId(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corpId''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class AddUpdatePayComponentCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? puid = '',
    String? componentName = '',
    String? componentType = '',
    String? payType = '',
    String? paymentInterval = '',
    int? isPartOfCtcYn,
    int? isPartOfGrossYn,
    int? isIncludedInSalaryYn,
    String? paymentNature = '',
    int? rqstVariableTypeEmpYn,
    int? rqstVariableTypeManagerYn,
    int? rqstVariableTypeHrYn,
    int? isVariableAttachmentRequiredYn,
    int? isProratedByPaidDaysYn,
    int? arrearApplicableYn,
    int? processInJoiningMonthYn,
    int? processInSettlementMonthYn,
    int? pfYn,
    int? ptYn,
    int? employeeStateInsuranceYn,
    int? isIncludedForEsiCheck,
    int? bonusYn,
    int? isIncludedForBonusCheck,
    int? labourWelfareFundYn,
    int? gratuityYn,
    int? leaveEncashmentYn,
    String? roundOffConfiguration = '',
    String? isShownOnSalarySlip = '',
    String? isShownOnSalaryRegister = '',
    String? isShownRateOnSalarySlip = '',
    String? salaryRegisterSortOrder = '',
    String? taxConfigurationType = '',
    String? nonTaxableLimit = '',
    String? taxComputationMethodType = '',
    String? mapIncomeToSectionType = '',
    String? isIncludeInFBPBasket = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
    "corpId": "${escapeStringForJson(corpId)}",
    "puid": "${escapeStringForJson(puid)}",
    "componentName": "${escapeStringForJson(componentName)}",
    "componentType": "${escapeStringForJson(componentType)}",
    "payType": "${escapeStringForJson(payType)}",
    "paymentInterval": "${escapeStringForJson(paymentInterval)}",
    "isPartOfCtcYn": ${isPartOfCtcYn},
    "isPartOfGrossYn": ${isPartOfGrossYn},
    "isIncludedInSalaryYn": ${isIncludedInSalaryYn},
    "paymentNature": "${escapeStringForJson(paymentNature)}",
    "rqstVariableTypeEmpYn": ${rqstVariableTypeEmpYn},
    "rqstVariableTypeManagerYn": ${rqstVariableTypeManagerYn},
    "rqstVariableTypeHrYn": ${rqstVariableTypeHrYn},
    "isVariableAttachmentRequiredYn": ${isVariableAttachmentRequiredYn},
    "isProratedByPaidDaysYn": ${isProratedByPaidDaysYn},
    "arrearApplicableYn": ${arrearApplicableYn},
    "processInJoiningMonthYn": ${processInJoiningMonthYn},
    "processInSettlementMonthYn": ${processInSettlementMonthYn},
    "pfYn": ${pfYn},
    "ptYn": ${ptYn},
    "employeeStateInsuranceYn": ${employeeStateInsuranceYn},
    "isIncludedForEsiCheck": ${isIncludedForEsiCheck},
    "bonusYn": ${bonusYn},
    "isIncludedForBonusCheck": ${isIncludedForBonusCheck},
    "labourWelfareFundYn": ${labourWelfareFundYn},
    "gratuityYn": ${gratuityYn},
    "leaveEncashmentYn": ${leaveEncashmentYn},
    "roundOffConfiguration": "${escapeStringForJson(roundOffConfiguration)}",
    "isShownOnSalarySlip": "${escapeStringForJson(isShownOnSalarySlip)}",
    "isShownOnSalaryRegister": "${escapeStringForJson(isShownOnSalaryRegister)}",
    "isShownRateOnSalarySlip": "${escapeStringForJson(isShownRateOnSalarySlip)}",
    "salaryRegisterSortOrder": "${escapeStringForJson(salaryRegisterSortOrder)}",
    "taxConfigurationType": "${escapeStringForJson(taxConfigurationType)}",
    "nonTaxableLimit": "${escapeStringForJson(nonTaxableLimit)}",
    "taxComputationMethodType": "${escapeStringForJson(taxComputationMethodType)}",
    "mapIncomeToSectionType": "${escapeStringForJson(mapIncomeToSectionType)}",
    "isIncludeInFBPBasket": "${escapeStringForJson(isIncludeInFBPBasket)}"
  }''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddUpdatePayComponent',
      apiUrl: '${baseUrl}paycomponent/add-or-update',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? errors(dynamic response) => getJsonField(
        response,
        r'''$.errors''',
      );
}

class FetchPayComponentCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchPayComponent',
      apiUrl: '${baseUrl}paycomponent/all/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpId(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corpId''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? puid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].puid''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? componentName(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].componentName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? componentType(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].componentType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? payType(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].payType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? paymentInterval(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].paymentInterval''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? isPartOfCtcYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].isPartOfCtcYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? isPartOfGrossYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].isPartOfGrossYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? isIncludedInSalaryYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].isIncludedInSalaryYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? paymentNature(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].paymentNature''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? rqstVariableTypeEmpYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].rqstVariableTypeEmpYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? rqstVariableTypeHrYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].rqstVariableTypeHrYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? rqstVariableTypeManagerYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].rqstVariableTypeManagerYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? isVariableAttachmentRequiredYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].isVariableAttachmentRequiredYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? isProratedByPaidDaysYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].isProratedByPaidDaysYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? arrearApplicableYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].arrearApplicableYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? processInJoiningMonthYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].processInJoiningMonthYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? processInSettlementMonthYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].processInSettlementMonthYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? pfYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].pfYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? ptYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].ptYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? employeeStateInsuranceYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].employeeStateInsuranceYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? isIncludedForEsiCheck(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].isIncludedForEsiCheck''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? bonusYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].bonusYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? isIncludedForBonusCheck(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].isIncludedForBonusCheck''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? labourWelfareFundYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].labourWelfareFundYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? gratuityYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].gratuityYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? leaveEncashmentYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].leaveEncashmentYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? roundOffConfiguration(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].roundOffConfiguration''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? isShownOnSalarySlip(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].isShownOnSalarySlip''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? isShownOnSalaryRegister(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].isShownOnSalaryRegister''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? isShownRateOnSalarySlip(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].isShownRateOnSalarySlip''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? salaryRegisterSortOrder(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].salaryRegisterSortOrder''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? taxConfigurationType(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].taxConfigurationType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? nonTaxableLimit(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].nonTaxableLimit''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? taxComputationMethodType(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].taxComputationMethodType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? mapIncomeToSectionType(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].mapIncomeToSectionType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? isIncludeInFBPBasket(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].isIncludeInFBPBasket''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class FetchPayComponentByPuidCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchPayComponentByPuid',
      apiUrl: '${baseUrl}paycomponent/${puid}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'puid': puid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.id''',
      ));
  String? corpId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corpId''',
      ));
  String? puid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.puid''',
      ));
  String? componentName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.componentName''',
      ));
  String? componentType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.componentType''',
      ));
  String? payType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.payType''',
      ));
  String? paymentInterval(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.paymentInterval''',
      ));
  int? isPartOfCtcYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.isPartOfCtcYn''',
      ));
  int? isPartOfGrossYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.isPartOfGrossYn''',
      ));
  int? isIncludedInSalaryYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.isIncludedInSalaryYn''',
      ));
  String? paymentNature(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.paymentNature''',
      ));
  int? rqstVariableTypeEmpYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.rqstVariableTypeEmpYn''',
      ));
  int? rqstVariableTypeManagerYn(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.rqstVariableTypeManagerYn''',
      ));
  int? rqstVariableTypeHrYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.rqstVariableTypeHrYn''',
      ));
  int? isVariableAttachmentRequiredYn(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.isVariableAttachmentRequiredYn''',
      ));
  int? isProratedByPaidDaysYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.isProratedByPaidDaysYn''',
      ));
  int? arrearApplicableYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.arrearApplicableYn''',
      ));
  int? processInJoiningMonthYn(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.processInJoiningMonthYn''',
      ));
  int? processInSettlementMonthYn(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.processInSettlementMonthYn''',
      ));
  int? pfYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.pfYn''',
      ));
  int? ptYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.ptYn''',
      ));
  int? employeeStateInsuranceYn(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.employeeStateInsuranceYn''',
      ));
  int? isIncludedForEsiCheck(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.isIncludedForEsiCheck''',
      ));
  int? bonusYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.bonusYn''',
      ));
  int? isIncludedForBonusCheck(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.isIncludedForBonusCheck''',
      ));
  int? labourWelfareFundYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.labourWelfareFundYn''',
      ));
  int? gratuityYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.gratuityYn''',
      ));
  int? leaveEncashmentYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.leaveEncashmentYn''',
      ));
  String? roundOffConfiguration(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.roundOffConfiguration''',
      ));
  String? isShownOnSalarySlip(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.isShownOnSalarySlip''',
      ));
  String? isShownOnSalaryRegister(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.isShownOnSalaryRegister''',
      ));
  String? salaryRegisterSortOrder(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.salaryRegisterSortOrder''',
      ));
  String? taxConfigurationType(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.taxConfigurationType''',
      ));
  String? nonTaxableLimit(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.nonTaxableLimit''',
      ));
  String? taxComputationMethodType(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.taxComputationMethodType''',
      ));
  String? mapIncomeToSectionType(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.mapIncomeToSectionType''',
      ));
  String? isIncludeInFBPBasket(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.isIncludeInFBPBasket''',
      ));
  String? isShownRateOnSalarySlip(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.isShownRateOnSalarySlip''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class AddUpdatePayGroupConfigurationCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? puid = '',
    String? groupName = '',
    String? description = '',
    String? payslip = '',
    String? reimbursement = '',
    String? taxSlip = '',
    String? appointmentLetter = '',
    String? salaryRevisionLetter = '',
    String? contractLetter = '',
    String? includedComponents = '',
    String? isFBPEnabled = '',
    String? pfWageComponentsUnderThreshold = '',
    int? ctcYearlyYn,
    int? monthlyBasicYn,
    int? leaveEncashedOnGrosYn,
    int? costToCompanyYn,
    int? pBYn,
    String? cTCAllowances = '',
    String? applicabilityType = '',
    String? applicableOn = '',
    String? advanceApplicabilityType = '',
    String? advanceApplicableOn = '',
    String? fromDays = '',
    String? toDays = '',
    int? activeYn,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
    "corpId": "${escapeStringForJson(corpId)}",
    "puid": "${escapeStringForJson(puid)}",
    "GroupName": "${escapeStringForJson(groupName)}",
    "Description": "${escapeStringForJson(description)}",
    "Payslip": "${escapeStringForJson(payslip)}",
    "Reimbursement": "${escapeStringForJson(reimbursement)}",
    "TaxSlip": "${escapeStringForJson(taxSlip)}",
    "AppointmentLetter": "${escapeStringForJson(appointmentLetter)}",
    "SalaryRevisionLetter": "${escapeStringForJson(salaryRevisionLetter)}",
    "ContractLetter": "${escapeStringForJson(contractLetter)}",
    "IncludedComponents": "${escapeStringForJson(includedComponents)}",
    "IsFBPEnabled": "${escapeStringForJson(isFBPEnabled)}",
    "PfWageComponentsUnderThreshold": "${escapeStringForJson(pfWageComponentsUnderThreshold)}",
    "CtcYearlyYn": ${ctcYearlyYn},
    "MonthlyBasicYn": ${monthlyBasicYn},
    "LeaveEncashedOnGrosYn": ${leaveEncashedOnGrosYn},
    "CostToCompanyYn": ${costToCompanyYn},
    "PBYn": ${pBYn},
    "CTCAllowances": "${escapeStringForJson(cTCAllowances)}",
    "ApplicabilityType": "${escapeStringForJson(applicabilityType)}",
    "ApplicableOn": "${escapeStringForJson(applicableOn)}",
    "AdvanceApplicabilityType": "${escapeStringForJson(advanceApplicabilityType)}",
    "AdvanceApplicableOn": "${escapeStringForJson(advanceApplicableOn)}",
    "FromDays": "${escapeStringForJson(fromDays)}",
    "ToDays": "${escapeStringForJson(toDays)}",
    "ActiveYn": ${activeYn}
  }''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddUpdatePayGroupConfiguration',
      apiUrl: '${baseUrl}paygroup-configuration/add-or-update',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchPayGroupConfigurationCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchPayGroupConfiguration',
      apiUrl: '${baseUrl}paygroup-configuration/by-corpid/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpId(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corpId''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? puid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].puid''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? groupName(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].GroupName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? description(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].Description''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? payslip(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].Payslip''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? reimbursement(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].Reimbursement''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? taxSlip(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].TaxSlip''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? appointmentLetter(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].AppointmentLetter''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? salaryRevisionLetter(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].SalaryRevisionLetter''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? contractLetter(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].ContractLetter''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? includedComponents(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].IncludedComponents''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? isFBPEnabled(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].IsFBPEnabled''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? pfWageComponentsUnderThreshold(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].PfWageComponentsUnderThreshold''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? ctcYearlyYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].CtcYearlyYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? monthlyBasicYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].MonthlyBasicYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? leaveEncashedOnGrosYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].LeaveEncashedOnGrosYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? costToCompanyYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].CostToCompanyYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? pBYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].PBYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? cTCAllowances(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].CTCAllowances''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? applicabilityType(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].ApplicabilityType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? applicableOn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].ApplicableOn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? advanceApplicabilityType(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].AdvanceApplicabilityType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? advanceApplicableOn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].AdvanceApplicableOn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? fromDays(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].FromDays''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? toDays(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].ToDays''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? activeYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].ActiveYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? formulaConfiguredYn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].FormulaConfiguredYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
}

class FetchPayGroupConfigurationByPuidCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchPayGroupConfigurationByPuid',
      apiUrl: '${baseUrl}paygroup-configuration/${puid}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'puid': puid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.id''',
      ));
  String? corpId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corpId''',
      ));
  String? puid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.puid''',
      ));
  String? groupName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.GroupName''',
      ));
  String? description(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.Description''',
      ));
  String? payslip(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.Payslip''',
      ));
  String? reimbursement(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.Reimbursement''',
      ));
  String? taxSlip(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.TaxSlip''',
      ));
  String? appointmentLetter(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.AppointmentLetter''',
      ));
  String? salaryRevisionLetter(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.SalaryRevisionLetter''',
      ));
  String? contractLetter(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.ContractLetter''',
      ));
  String? includedComponents(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.IncludedComponents''',
      ));
  String? isFBPEnabled(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.IsFBPEnabled''',
      ));
  String? pfWageComponentsUnderThreshold(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.PfWageComponentsUnderThreshold''',
      ));
  int? ctcYearlyYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.CtcYearlyYn''',
      ));
  int? monthlyBasicYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.MonthlyBasicYn''',
      ));
  int? leaveEncashedOnGrosYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.LeaveEncashedOnGrosYn''',
      ));
  int? costToCompanyYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.CostToCompanyYn''',
      ));
  int? pBYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.PBYn''',
      ));
  String? cTCAllowances(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.CTCAllowances''',
      ));
  String? applicabilityType(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.ApplicabilityType''',
      ));
  String? applicableOn(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.ApplicableOn''',
      ));
  String? advanceApplicabilityType(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.AdvanceApplicabilityType''',
      ));
  String? advanceApplicableOn(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.AdvanceApplicableOn''',
      ));
  String? fromDays(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.FromDays''',
      ));
  String? toDays(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.ToDays''',
      ));
  int? activeYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.ActiveYn''',
      ));
  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
}

class DeletePayGroupConfigurationCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeletePayGroupConfiguration',
      apiUrl: '${baseUrl}paygroup-configuration/delete/${puid}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'puid': puid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class FetchPayGroupComponentsByPuidCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchPayGroupComponentsByPuid',
      apiUrl: '${baseUrl}paygroup/included-components/${puid}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'puid': puid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  List<String>? data(dynamic response) => (getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class DeletePayComponentByPuidCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeletePayComponentByPuid',
      apiUrl: '${baseUrl}paycomponent/delete/${puid}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'puid': puid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AddUpdateFormulaBuilderCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? puid = '',
    String? componentGroupName = '',
    String? componentName = '',
    String? formula = '',
    String? paygroupPuid = '',
    String? componentNameRefersTo = '',
    String? referenceValue = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpId": "${escapeStringForJson(corpId)}",
  "puid": "${escapeStringForJson(puid)}",
  "paygroupPuid": "${escapeStringForJson(paygroupPuid)}",
  "componentGroupName": "${escapeStringForJson(componentGroupName)}",
  "componentName": "${escapeStringForJson(componentName)}",
  "componentNameRefersTo": "${escapeStringForJson(componentNameRefersTo)}",
  "referenceValue": "${escapeStringForJson(referenceValue)}",
  "formula": "${escapeStringForJson(formula)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddUpdateFormulaBuilder',
      apiUrl: '${baseUrl}formula-builder/add-or-update',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchFormulaBuilderCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? componentGroupName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchFormulaBuilder',
      apiUrl: '${baseUrl}formula-builder/${corpId}/${componentGroupName}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
        'componentGroupName': componentGroupName,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpId(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corpId''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? puid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].puid''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? componentGroupName(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].componentGroupName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? componentName(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].componentName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? formula(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].formula''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? paygroupPuid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].paygroupPuid''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? componentNameRefersTo(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].componentNameRefersTo''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? referenceValue(dynamic response) => getJsonField(
        response,
        r'''$.data[:].referenceValue''',
        true,
      ) as List?;
}

class DeleteFormulaBuilderCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? paygroupPuid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteFormulaBuilder',
      apiUrl: '${baseUrl}formula-builder/delete/${puid}/${paygroupPuid}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'puid': puid,
        'paygroupPuid': paygroupPuid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class FetchUserLoginCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? emailId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchUserLogin',
      apiUrl: '${baseUrl}users/${corpId}/${emailId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'email_id': emailId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  dynamic? user(dynamic response) => getJsonField(
        response,
        r'''$.user''',
      );
  int? userloginid(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.user.user_login_id''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.corp_id''',
      ));
  String? emailid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.email_id''',
      ));
  String? username(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.username''',
      ));
  String? empcode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.empcode''',
      ));
  String? companyname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.company_name''',
      ));
  int? activeyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.user.active_yn''',
      ));
  int? adminyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.user.admin_yn''',
      ));
  int? supervisoryn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.user.supervisor_yn''',
      ));
}

class FetchShiftCodeCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchShiftCode',
      apiUrl: '${baseUrl}shift-policy/shift-codes/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  List<String>? data(dynamic response) => (getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class FetchShiftNamesCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? shiftCode = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchShiftNames',
      apiUrl: '${baseUrl}shift-policy/shift-names/${corpId}/${shiftCode}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'shift_code': shiftCode,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  String? shiftcode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.shift_code''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
}

class AddCompanyShiftPolicyCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? shiftCode = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "company_name": "${escapeStringForJson(companyName)}",
  "shift_code": "${escapeStringForJson(shiftCode)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddCompanyShiftPolicy',
      apiUrl: '${baseUrl}company-shift-policy',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class DeleteCompanyShiftPolicyCall {
  Future<ApiCallResponse> call({
    int? id,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteCompanyShiftPolicy',
      apiUrl: '${baseUrl}company-shift-policy/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchCompanyShiftPolicyByCorpIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchCompanyShiftPolicyByCorpId',
      apiUrl: '${baseUrl}company-shift-policy/corp/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<String>? companyname(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].company_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? shiftcode(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].shift_code''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? shiftdetails(dynamic response) => getJsonField(
        response,
        r'''$.data[:].shift_details''',
        true,
      ) as List?;
  List<String>? shiftDetailsShiftName(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].shift_details.shift_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? shiftDetailsShiftStartTime(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].shift_details.shift_start_time''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? shiftDetailsSecondHalf(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].shift_details.second_half''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? color1(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].color1''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? color2(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].color2''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
}

class AddLeaveRequestCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? empcode = '',
    String? fromDate = '',
    String? toDate = '',
    String? reason = '',
    String? leaveReasonDescription = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
    "corp_id": "${escapeStringForJson(corpId)}",
    "company_name": "${escapeStringForJson(companyName)}",
    "empcode": "${escapeStringForJson(empcode)}",
    "from_date": "${escapeStringForJson(fromDate)}",
    "to_date": "${escapeStringForJson(toDate)}",
    "reason": "${escapeStringForJson(reason)}",
    "leave_reason_description": "${escapeStringForJson(leaveReasonDescription)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddLeaveRequest',
      apiUrl: '${baseUrl}leave-request',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class FetchLeaveRequestsByFilteringCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empcode = '',
    String? status = '',
    int? page,
    int? perPage,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchLeaveRequestsByFiltering',
      apiUrl: '${baseUrl}leave-requests/${status}/${corpId}/${empcode}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'empcode': empcode,
        'status': status,
        'page': page,
        'per_page': perPage,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? rsponseStatus(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  int? currentpage(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.current_page''',
      ));
  List? dataData(dynamic response) => getJsonField(
        response,
        r'''$.data.data''',
        true,
      ) as List?;
  List<int>? dataId(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? dataPuid(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].puid''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? datacorpid(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? datacompanyname(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].company_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataempcode(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].empcode''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? datafullname(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].full_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataempdesignation(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].emp_designation''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? datafromdate(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].from_date''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? datatodate(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].to_date''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? datareason(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].reason''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataapprovedrejectreturnby(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].approved_reject_return_by''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? datarejectreason(dynamic response) => getJsonField(
        response,
        r'''$.data.data[:].reject_reason''',
        true,
      ) as List?;
  List<String>? datastatus(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].status''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  int? from(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.from''',
      ));
  int? lastpage(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.last_page''',
      ));
  int? to(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.to''',
      ));
  int? totalCount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.total_count''',
      ));
  int? datatotalNoDays(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.data[:].totalNoDays''',
      ));
  String? datanameInitials(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.data[:].nameInitials''',
      ));
  List<String>? dataLeavereasondescription(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].leave_reason_description''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class UpdateLeaveRequestByAdminAndSupervisorsCall {
  Future<ApiCallResponse> call({
    int? id,
    String? corpId = '',
    String? empcode = '',
    String? status = '',
    String? rejectReason = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
    "corp_id": "${escapeStringForJson(corpId)}",
    "empcode": "${escapeStringForJson(empcode)}",
    "status": "${escapeStringForJson(status)}",
    "reject_reason": "${escapeStringForJson(rejectReason)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateLeaveRequestByAdminAndSupervisors',
      apiUrl: '${baseUrl}leave-request/${id}',
      callType: ApiCallType.PATCH,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class FetchLeaveRequestByCorpCompanyEmpcodeCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? empcode = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchLeaveRequestByCorpCompanyEmpcode',
      apiUrl:
          '${baseUrl}leave-requests/employee/${corpId}/${companyName}/${empcode}?page=1&per_page=5',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'company_name': companyName,
        'empcode': empcode,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? responseStatus(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  int? currentpage(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.current_page''',
      ));
  List? dataData(dynamic response) => getJsonField(
        response,
        r'''$.data.data''',
        true,
      ) as List?;
  List<int>? dataid(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? datacorpid(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? datacompanyname(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].company_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataempcode(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].empcode''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? datafullname(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].full_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataempdesignation(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].emp_designation''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? datafromdate(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].from_date''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? datatodate(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].to_date''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? datareason(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].reason''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? dataapprovedrejectreturnby(dynamic response) => getJsonField(
        response,
        r'''$.data.data[:].approved_reject_return_by''',
        true,
      ) as List?;
  List? datarejectreason(dynamic response) => getJsonField(
        response,
        r'''$.data.data[:].reject_reason''',
        true,
      ) as List?;
  List<String>? datastatus(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].status''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class FetchLeaveTodayCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empcode = '',
    int? page,
    int? perPage,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchLeaveToday',
      apiUrl: '${baseUrl}people-on-leave-today/${corpId}/${empcode}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'empcode': empcode,
        'page': page,
        'per_page': perPage,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  String? todaydate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.today_date''',
      ));
  int? totalcount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.total_count''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  int? currentpage(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.current_page''',
      ));
  List? dataData(dynamic response) => getJsonField(
        response,
        r'''$.data.data''',
        true,
      ) as List?;
  List<int>? dataid(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? datacompanyname(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].company_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataempcode(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].empcode''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? datafullname(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].full_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataempdesignation(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].emp_designation''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? datafromdate(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].from_date''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? datatodate(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].to_date''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? datareason(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].reason''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataleavereasondescription(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].leave_reason_description''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataapprovedrejectreturnby(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].approved_reject_return_by''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? datarejectreason(dynamic response) => getJsonField(
        response,
        r'''$.data.data[:].reject_reason''',
        true,
      ) as List?;
  List<String>? datastatus(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].status''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? datatotalNoDays(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].totalNoDays''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? dataremainingDays(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].remainingDays''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? datadaysCompleted(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].daysCompleted''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? datanameInitials(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].nameInitials''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataemployeename(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].employee_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? datadepartment(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].department''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? datadesignation(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].designation''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<bool>? dataisonleavetoday(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].is_on_leave_today''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<bool>(x))
          .withoutNulls
          .toList();
  List<String>? dataleavetype(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].leave_type''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class FetchLeaveTodayByCompanyAllAccessCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? empcode = '',
    int? page,
    int? perPage,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchLeaveTodayByCompanyAllAccess',
      apiUrl:
          '${baseUrl}people-on-leave-today/company/${corpId}/${companyName}/${empcode}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'company_name': companyName,
        'empcode': empcode,
        'page': page,
        'per_page': perPage,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class AttendanceSummaryBulkInsertCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? month = '',
    String? year = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpId": "${escapeStringForJson(corpId)}",
  "companyName": "${escapeStringForJson(companyName)}",
  "month": "${escapeStringForJson(month)}",
  "year": "${escapeStringForJson(year)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AttendanceSummaryBulkInsert',
      apiUrl: '${baseUrl}attendance-summary/bulk-insert',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class AttendanceSummaryBulkInsertShiftPolicyFallbackCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? month = '',
    String? year = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpId": "${escapeStringForJson(corpId)}",
  "companyName": "${escapeStringForJson(companyName)}",
  "month": "${escapeStringForJson(month)}",
  "year": "${escapeStringForJson(year)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AttendanceSummaryBulkInsertShiftPolicyFallback',
      apiUrl: '${baseUrl}attendance-summary/bulk-insert-with-fallback',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class AttendanceSummaryByCorpIdCompanyMonthAndYearCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? month = '',
    String? year = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'AttendanceSummaryByCorpIdCompanyMonthAndYear',
      apiUrl: '${baseUrl}attendance-summary',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
        'companyName': companyName,
        'month': month,
        'year': year,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  int? totalrecords(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.total_records''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  List? dataData(dynamic response) => getJsonField(
        response,
        r'''$.data.data''',
        true,
      ) as List?;
  List<int>? dataid(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? dataempCode(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].empCode''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? datacorpId(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].corpId''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? datacompanyName(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].companyName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? datatotalPresent(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].totalPresent''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? dataworkingDays(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].workingDays''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? dataholidays(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].holidays''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? dataweekOff(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].weekOff''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? dataleave(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].leave''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? dataemployeeFullName(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].employeeFullName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? datanameInitials(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].nameInitials''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? companyName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.applied_filters.companyName''',
      ));
  String? month(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.applied_filters.month''',
      ));
  String? year(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.applied_filters.year''',
      ));
}

class AttendanceSummaryByCorpIdCompanyMonthAndYearRecalculationCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? month = '',
    String? year = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'AttendanceSummaryByCorpIdCompanyMonthAndYearRecalculation',
      apiUrl: '${baseUrl}attendance-summary/recalculate',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
        'companyName': companyName,
        'month': month,
        'year': year,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  int? totalrecords(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.total_records''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  List? dataData(dynamic response) => getJsonField(
        response,
        r'''$.data.data''',
        true,
      ) as List?;
  List<int>? dataid(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? dataempCode(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].empCode''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? datacorpId(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].corpId''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? datacompanyName(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].companyName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? datatotalPresent(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].totalPresent''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? dataworkingDays(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].workingDays''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? dataholidays(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].holidays''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? dataweekOff(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].weekOff''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? dataleave(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].leave''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? dataemployeeFullName(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].employeeFullName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? datanameInitials(dynamic response) => (getJsonField(
        response,
        r'''$.data.data[:].nameInitials''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? companyName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.applied_filters.companyName''',
      ));
  String? month(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.applied_filters.month''',
      ));
  String? year(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.applied_filters.year''',
      ));
}

class AttendanceSummaryByCorpIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'AttendanceSummaryByCorpId',
      apiUrl: '${baseUrl}attendance-summary',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CheckAttendanceSummaryExistanceCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? month = '',
    String? year = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'CheckAttendanceSummaryExistance',
      apiUrl:
          '${baseUrl}check-attendance-summary/check-exists/${corpId}/${companyName}/${month}/${year}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
        'companyName': companyName,
        'month': month,
        'year': year,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
}

class AttendanceSummaryUpdateCall {
  Future<ApiCallResponse> call({
    int? id,
    int? totalPresent,
    int? holidays,
    int? weekOff,
    double? leave,
    int? workingDays,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "totalPresent": "${totalPresent}",
  "workingDays": "${workingDays}",
  "holidays": "${holidays}",
  "weekOff": "${weekOff}",
  "leave": "${leave}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AttendanceSummaryUpdate',
      apiUrl: '${baseUrl}attendance-summary/${id}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class AddProfessionalTaxCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? state = '',
    String? minIncome = '',
    String? maxIncome = '',
    String? aboveIncome = '',
    String? taxAmount = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpId": "${escapeStringForJson(corpId)}",
  "companyName": "${escapeStringForJson(companyName)}",
  "state": "${escapeStringForJson(state)}",
  "minIncome": "${escapeStringForJson(minIncome)}",
  "maxIncome": "${escapeStringForJson(maxIncome)}",
  "aboveIncome": "${escapeStringForJson(aboveIncome)}",
  "taxAmount": "${escapeStringForJson(taxAmount)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddProfessionalTax',
      apiUrl: '${baseUrl}professional-tax/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class GetProfessionalTaxByCorpCompanyCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpId": "${escapeStringForJson(corpId)}",
  "companyName": "${escapeStringForJson(companyName)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'GetProfessionalTaxByCorpCompany',
      apiUrl: '${baseUrl}professional-tax/get-by-corp-company',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpId(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corpId''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? companyName(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].companyName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? state(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].state''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? minIncome(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].minIncome''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? maxIncome(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].maxIncome''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? aboveIncome(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].aboveIncome''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? taxAmount(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].taxAmount''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class DeleteProfessionalTaxCall {
  Future<ApiCallResponse> call({
    int? id,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteProfessionalTax',
      apiUrl: '${baseUrl}professional-tax/delete/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class EditProfessionalTaxCall {
  Future<ApiCallResponse> call({
    int? id,
    String? corpId = '',
    String? companyName = '',
    String? state = '',
    String? minIncome = '',
    String? maxIncome = '',
    String? aboveIncome = '',
    String? taxAmount = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpId": "${escapeStringForJson(corpId)}",
  "companyName": "${escapeStringForJson(companyName)}",
  "state": "${escapeStringForJson(state)}",
  "minIncome": "${escapeStringForJson(minIncome)}",
  "maxIncome": "${escapeStringForJson(maxIncome)}",
  "aboveIncome": "${escapeStringForJson(aboveIncome)}",
  "taxAmount": "${escapeStringForJson(taxAmount)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'EditProfessionalTax',
      apiUrl: '${baseUrl}professional-tax/edit/${id}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetProfessionalTaxByCorpIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpId": "${escapeStringForJson(corpId)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'GetProfessionalTaxByCorpId',
      apiUrl: '${baseUrl}professional-tax/get',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpId(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corpId''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? companyName(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].companyName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? state(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].state''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? minIncome(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].minIncome''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? maxIncome(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].maxIncome''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? aboveIncome(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].aboveIncome''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? taxAmount(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].taxAmount''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class AddEsiCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? state = '',
    String? incomeRange = '',
    String? esiAmount = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpId": "${escapeStringForJson(corpId)}",
  "companyName": "${escapeStringForJson(companyName)}",
  "state": "${escapeStringForJson(state)}",
  "incomeRange": "${escapeStringForJson(incomeRange)}",
  "esiAmount": "${escapeStringForJson(esiAmount)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddEsi',
      apiUrl: '${baseUrl}esi/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? incomeRange(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.incomeRange''',
      ));
  String? esiAmount(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.esiAmount''',
      ));
  String? state(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.state''',
      ));
  String? companyName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.companyName''',
      ));
  String? corpId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corpId''',
      ));
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.id''',
      ));
}

class GetEsiByCordIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpId": "${escapeStringForJson(corpId)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'GetEsiByCordId',
      apiUrl: '${baseUrl}esi/get',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpId(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corpId''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? companyName(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].companyName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? state(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].state''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? incomeRange(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].incomeRange''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? esiAmount(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].esiAmount''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class DeleteEsiCall {
  Future<ApiCallResponse> call({
    int? id,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteEsi',
      apiUrl: '${baseUrl}esi/delete/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class ExportEmployeeAttendanceInExcelCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? year = '',
    String? month = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpId": "${escapeStringForJson(corpId)}",
  "companyName": "${escapeStringForJson(companyName)}",
  "year": "${escapeStringForJson(year)}",
  "month": "${escapeStringForJson(month)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'ExportEmployeeAttendanceInExcel',
      apiUrl: '${baseUrl}attendance-summary/export',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ImportEmployeeAttendanceExcelCall {
  Future<ApiCallResponse> call({
    FFUploadedFile? file,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'ImportEmployeeAttendanceExcel',
      apiUrl: '${baseUrl}attendance-summary/import',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'file': file,
      },
      bodyType: BodyType.MULTIPART,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ExportEmployeeAttendanceExcelGetMethodCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? year = '',
    String? month = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'ExportEmployeeAttendanceExcelGetMethod',
      apiUrl:
          '${baseUrl}attendance-summary/export/${corpId}/${companyName}/${year}/${month}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
        'companyName': companyName,
        'year': year,
        'month': month,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? filename(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.file_name''',
      ));
  String? downloadurl(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.download_url''',
      ));
  String? note(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.note''',
      ));
}

/// End VistoraApi Group Code

/// Start VistoraEmployeeApi Group Code

class VistoraEmployeeApiGroup {
  static String getBaseUrl({
    String? appBaseUrl,
  }) {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    return '${appBaseUrl}';
  }

  static Map<String, String> headers = {
    'Content-Type': 'application/json',
  };
  static AllEmployeesByCorpIdCall allEmployeesByCorpIdCall =
      AllEmployeesByCorpIdCall();
  static EmpCodeGenerationCall empCodeGenerationCall = EmpCodeGenerationCall();
  static AddEmploymentDetailsCall addEmploymentDetailsCall =
      AddEmploymentDetailsCall();
  static UpdateEmploymentDetailsCall updateEmploymentDetailsCall =
      UpdateEmploymentDetailsCall();
  static FetchEmploymentDetailsCall fetchEmploymentDetailsCall =
      FetchEmploymentDetailsCall();
  static CheckEmploymentEmpCodeDataCall checkEmploymentEmpCodeDataCall =
      CheckEmploymentEmpCodeDataCall();
  static CheckEmployeeDataByEmpCodeCall checkEmployeeDataByEmpCodeCall =
      CheckEmployeeDataByEmpCodeCall();
  static AddEmployeeDetailsCall addEmployeeDetailsCall =
      AddEmployeeDetailsCall();
  static UpdateEmployeeDetailsCall updateEmployeeDetailsCall =
      UpdateEmployeeDetailsCall();
  static FetchEmployeeDetailsCall fetchEmployeeDetailsCall =
      FetchEmployeeDetailsCall();
  static AddEmployeeStatutoryCall addEmployeeStatutoryCall =
      AddEmployeeStatutoryCall();
  static UpdateEmployeeStatutoryCall updateEmployeeStatutoryCall =
      UpdateEmployeeStatutoryCall();
  static CheckStatutoryByEmpCodeCorpIdCall checkStatutoryByEmpCodeCorpIdCall =
      CheckStatutoryByEmpCodeCorpIdCall();
  static FetchEmployeeStatutoryDetailsCall fetchEmployeeStatutoryDetailsCall =
      FetchEmployeeStatutoryDetailsCall();
  static AddEmployeeChildCall addEmployeeChildCall = AddEmployeeChildCall();
  static FetchChildDetailsCall fetchChildDetailsCall = FetchChildDetailsCall();
  static AddEmployeeWorkExperienceCall addEmployeeWorkExperienceCall =
      AddEmployeeWorkExperienceCall();
  static UpdateEmployeeWorkExperienceCall updateEmployeeWorkExperienceCall =
      UpdateEmployeeWorkExperienceCall();
  static FetchEmployeeWorkExperienceCall fetchEmployeeWorkExperienceCall =
      FetchEmployeeWorkExperienceCall();
  static AddEmployeeEducationCall addEmployeeEducationCall =
      AddEmployeeEducationCall();
  static UpdateEmployeeEducationCall updateEmployeeEducationCall =
      UpdateEmployeeEducationCall();
  static FetchEmployeeEducationCall fetchEmployeeEducationCall =
      FetchEmployeeEducationCall();
  static AddEmployeeInsurancePolicyCall addEmployeeInsurancePolicyCall =
      AddEmployeeInsurancePolicyCall();
  static UpdateEmployeeInsurancePolicyCall updateEmployeeInsurancePolicyCall =
      UpdateEmployeeInsurancePolicyCall();
  static DeleteEmployeeInsurancePolicyCall deleteEmployeeInsurancePolicyCall =
      DeleteEmployeeInsurancePolicyCall();
  static FetchEmployeeInsurancePolicyCall fetchEmployeeInsurancePolicyCall =
      FetchEmployeeInsurancePolicyCall();
  static AddEmployeeNomineeCall addEmployeeNomineeCall =
      AddEmployeeNomineeCall();
  static UpdateEmployeeNomineeCall updateEmployeeNomineeCall =
      UpdateEmployeeNomineeCall();
  static DeleteEmployeeNomineeCall deleteEmployeeNomineeCall =
      DeleteEmployeeNomineeCall();
  static FetchEmployeeNomineeDetailsCall fetchEmployeeNomineeDetailsCall =
      FetchEmployeeNomineeDetailsCall();
  static AddEmployeeFamilyCall addEmployeeFamilyCall = AddEmployeeFamilyCall();
  static UpdateEmployeeFamilyCall updateEmployeeFamilyCall =
      UpdateEmployeeFamilyCall();
  static CheckFamilyDetailsByEmpCodeCorpIdCall
      checkFamilyDetailsByEmpCodeCorpIdCall =
      CheckFamilyDetailsByEmpCodeCorpIdCall();
  static FetchEmployeeFamilyDetailsCall fetchEmployeeFamilyDetailsCall =
      FetchEmployeeFamilyDetailsCall();
  static AddEmployeeSkillsCall addEmployeeSkillsCall = AddEmployeeSkillsCall();
  static FetchEmployeeSkillsCall fetchEmployeeSkillsCall =
      FetchEmployeeSkillsCall();
  static AddEmployeeBankDetailsCall addEmployeeBankDetailsCall =
      AddEmployeeBankDetailsCall();
  static UpdateEmployeeBankDetailsCall updateEmployeeBankDetailsCall =
      UpdateEmployeeBankDetailsCall();
  static FetchEmployeeBankDetailsCall fetchEmployeeBankDetailsCall =
      FetchEmployeeBankDetailsCall();
  static CheckEmployeeBankDetailsExistsOrNotCall
      checkEmployeeBankDetailsExistsOrNotCall =
      CheckEmployeeBankDetailsExistsOrNotCall();
  static RegisterUserCall registerUserCall = RegisterUserCall();
  static FetchEmpCodeFullNameCall fetchEmpCodeFullNameCall =
      FetchEmpCodeFullNameCall();
  static AddEmployeeProfilePhotoCall addEmployeeProfilePhotoCall =
      AddEmployeeProfilePhotoCall();
  static FetchEmployeeProfilePhotoCall fetchEmployeeProfilePhotoCall =
      FetchEmployeeProfilePhotoCall();
  static DeleteEmployeeProfilePhotoCall deleteEmployeeProfilePhotoCall =
      DeleteEmployeeProfilePhotoCall();
  static UpdateEmployeeProfilePhotoCall updateEmployeeProfilePhotoCall =
      UpdateEmployeeProfilePhotoCall();
  static FetchPayGroupConfigurationGroupNameCall
      fetchPayGroupConfigurationGroupNameCall =
      FetchPayGroupConfigurationGroupNameCall();
  static FetchEmployeeGrossCall fetchEmployeeGrossCall =
      FetchEmployeeGrossCall();
  static FetchOtherBenefitsAllowancesCall fetchOtherBenefitsAllowancesCall =
      FetchOtherBenefitsAllowancesCall();
  static FetchSalaryDeductionsCall fetchSalaryDeductionsCall =
      FetchSalaryDeductionsCall();
  static AddUpdateEmployeeSalaryStructureCall
      addUpdateEmployeeSalaryStructureCall =
      AddUpdateEmployeeSalaryStructureCall();
  static FetchEmployeeSalaryStructureCall fetchEmployeeSalaryStructureCall =
      FetchEmployeeSalaryStructureCall();
  static FetchCompanyNameCall fetchCompanyNameCall = FetchCompanyNameCall();
  static UpdateUserProfileCall updateUserProfileCall = UpdateUserProfileCall();
  static CheckAttendanceEligibiltyCriteriaCall
      checkAttendanceEligibiltyCriteriaCall =
      CheckAttendanceEligibiltyCriteriaCall();
  static AttendanceCheckCall attendanceCheckCall = AttendanceCheckCall();
  static FetchTodayAttendanceCall fetchTodayAttendanceCall =
      FetchTodayAttendanceCall();
  static FetchTodayBirthdaysCall fetchTodayBirthdaysCall =
      FetchTodayBirthdaysCall();
  static FetchLeaveSummaryCall fetchLeaveSummaryCall =
      FetchLeaveSummaryCall();
  static CheckIfAttendanceExistsCall checkIfAttendanceExistsCall =
      CheckIfAttendanceExistsCall();
  static FetchAllEmployeesAttendanceHistoryCall
      fetchAllEmployeesAttendanceHistoryCall =
      FetchAllEmployeesAttendanceHistoryCall();
  static FetchIndividualEmployeeAttendanceCall
      fetchIndividualEmployeeAttendanceCall =
      FetchIndividualEmployeeAttendanceCall();
  static GetCurrentMonthYearCall getCurrentMonthYearCall =
      GetCurrentMonthYearCall();
  static AttendanceTodayHoursCall attendanceTodayHoursCall =
      AttendanceTodayHoursCall();
  static FetchCompleteSalaryStructureCall fetchCompleteSalaryStructureCall =
      FetchCompleteSalaryStructureCall();
  static FetchCompleteImprovedSalaryStructureCall
      fetchCompleteImprovedSalaryStructureCall =
      FetchCompleteImprovedSalaryStructureCall();
  static AddUpdateHolidayListCall addUpdateHolidayListCall =
      AddUpdateHolidayListCall();
  static FetchAllHolidayListByCorpIdCall fetchAllHolidayListByCorpIdCall =
      FetchAllHolidayListByCorpIdCall();
  static FetchHolidaysByCompanyAndYearCall fetchHolidaysByCompanyAndYearCall =
      FetchHolidaysByCompanyAndYearCall();
  static DeleteHolidayByPuidCall deleteHolidayByPuidCall =
      DeleteHolidayByPuidCall();
  static FetchYearsCall fetchYearsCall = FetchYearsCall();
  static PayrollSalaryInitiateCall payrollSalaryInitiateCall =
      PayrollSalaryInitiateCall();
  static FetchPayrollEmployeeSpecificSalaryCall
      fetchPayrollEmployeeSpecificSalaryCall =
      FetchPayrollEmployeeSpecificSalaryCall();
  static CheckSalaryInitiationCall checkSalaryInitiationCall =
      CheckSalaryInitiationCall();
  static ReleaseSalaryCall releaseSalaryCall = ReleaseSalaryCall();
  static ReleaseSalaryInitiatedOnlyCall releaseSalaryInitiatedOnlyCall =
      ReleaseSalaryInitiatedOnlyCall();
  static GenerateExcelCall generateExcelCall = GenerateExcelCall();
  static GenerateExcelReleasedCall generateExcelReleasedCall =
      GenerateExcelReleasedCall();
  static PayrollSalaryAddUpdateCall payrollSalaryAddUpdateCall =
      PayrollSalaryAddUpdateCall();
  static DownloadSalarySlipIndividualCall downloadSalarySlipIndividualCall =
      DownloadSalarySlipIndividualCall();
  static GetEmpFullNameWithEmpCodeForSalaryCall
      getEmpFullNameWithEmpCodeForSalaryCall =
      GetEmpFullNameWithEmpCodeForSalaryCall();
  static GetEmployeePayrollStatusCall getEmployeePayrollStatusCall =
      GetEmployeePayrollStatusCall();
  static PayrollSalaryInitiateSelectedEmpCall
      payrollSalaryInitiateSelectedEmpCall =
      PayrollSalaryInitiateSelectedEmpCall();
  static GetDetailedPayrollWithBranchesForAtAGlanceShowExcelMimicCall
      getDetailedPayrollWithBranchesForAtAGlanceShowExcelMimicCall =
      GetDetailedPayrollWithBranchesForAtAGlanceShowExcelMimicCall();
  static GenerateEmployeeSalaryRevisionCall generateEmployeeSalaryRevisionCall =
      GenerateEmployeeSalaryRevisionCall();
  static PostNewsCall postNewsCall = PostNewsCall();
  static PostNewsReviewCall postNewsReviewCall = PostNewsReviewCall();
  static DeleteNewsFeedReviewCall deleteNewsFeedReviewCall =
      DeleteNewsFeedReviewCall();
  static GetNewsFeedCall getNewsFeedCall = GetNewsFeedCall();
  static GetCurrentDateTimeCall getCurrentDateTimeCall =
      GetCurrentDateTimeCall();
  static PayrollRollbackByMonthCall payrollRollbackByMonthCall =
      PayrollRollbackByMonthCall();
}

class AllEmployeesByCorpIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'AllEmployeesByCorpId',
      apiUrl: '${baseUrl}employment/summary/${corpId}/${companyName}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'company_name': companyName,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  String? empCode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].EmpCode''',
      ));
  String? companyname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].company_name''',
      ));
  String? region(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].Region''',
      ));
  String? branch(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].Branch''',
      ));
  String? subBranch(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].SubBranch''',
      ));
  String? reportingManager(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].ReportingManager''',
      ));
  String? functionalManager(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].FunctionalManager''',
      ));
  String? dateOfJoining(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].dateOfJoining''',
      ));
  String? workEmail(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].WorkEmail''',
      ));
  String? mobile(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].Mobile''',
      ));
  String? fullName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].FullName''',
      ));
  List<String>? photourl(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].photo_url''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? photoyn(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].photo_yn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
}

class EmpCodeGenerationCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'EmpCodeGeneration',
      apiUrl: '${baseUrl}employment/next-empcode/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? nextEmpCode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.nextEmpCode''',
      ));
}

class AddEmploymentDetailsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? dateOfJoining = '',
    String? empCode = '',
    String? biometricId = '',
    String? businessUnit = '',
    String? department = '',
    String? subDepartment = '',
    String? designation = '',
    String? region = '',
    String? branch = '',
    String? subBranch = '',
    String? employmentType = '',
    String? employmentStatus = '',
    String? confirmationStatus = '',
    String? reportingManager = '',
    String? functionalManager = '',
    String? pFNumber = '',
    String? uan = '',
    String? employeeContributionLimit = '',
    String? employerContributionLimit = '',
    String? pensionNumber = '',
    int? pf,
    int? gratuity,
    int? draftYN,
    String? reportingManager3 = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "company_name": "${escapeStringForJson(companyName)}",
  "dateOfJoining": "${escapeStringForJson(dateOfJoining)}",
  "EmpCode": "${escapeStringForJson(empCode)}",
  "BiometricId": "${escapeStringForJson(biometricId)}",
  "BusinessUnit": "${escapeStringForJson(businessUnit)}",
  "Department": "${escapeStringForJson(department)}",
  "SubDepartment": "${escapeStringForJson(subDepartment)}",
  "Designation": "${escapeStringForJson(designation)}",
  "Region": "${escapeStringForJson(region)}",
  "Branch": "${escapeStringForJson(branch)}",
  "SubBranch": "${escapeStringForJson(subBranch)}",
  "EmploymentType": "${escapeStringForJson(employmentType)}",
  "EmploymentStatus": "${escapeStringForJson(employmentStatus)}",
  "ConfirmationStatus": "${escapeStringForJson(confirmationStatus)}",
  "ReportingManager": "${escapeStringForJson(reportingManager)}",
  "FunctionalManager": "${escapeStringForJson(functionalManager)}",
  "ReportingManager3": "${escapeStringForJson(reportingManager3)}",
  "PFNumber": "${escapeStringForJson(pFNumber)}",
  "UAN": "${escapeStringForJson(uan)}",
  "EmployeeContributionLimit": "${escapeStringForJson(employeeContributionLimit)}",
  "EmployerContributionLimit": "${escapeStringForJson(employerContributionLimit)}",
  "PensionNumber": "${escapeStringForJson(pensionNumber)}",
  "PF": ${pf},
  "Gratuity": ${gratuity},
  "DraftYN": ${draftYN}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddEmploymentDetails',
      apiUrl: '${baseUrl}employment/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateEmploymentDetailsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empCode = '',
    String? dateOfJoining = '',
    String? companyName = '',
    String? biometricId = '',
    String? businessUnit = '',
    String? department = '',
    String? subDepartment = '',
    String? designation = '',
    String? region = '',
    String? branch = '',
    String? subBranch = '',
    String? employmentType = '',
    String? employmentStatus = '',
    String? confirmationStatus = '',
    String? reportingManager = '',
    String? functionalManager = '',
    String? pFNumber = '',
    String? uan = '',
    String? employeeContributionLimit = '',
    String? employerContributionLimit = '',
    String? pensionNumber = '',
    int? pf,
    int? gratuity,
    int? draftYN,
    String? reportingManager3 = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "company_name": "${escapeStringForJson(companyName)}",
  "dateOfJoining": "${escapeStringForJson(dateOfJoining)}",
  "EmpCode": "${escapeStringForJson(empCode)}",
  "BiometricId": "${escapeStringForJson(biometricId)}",
  "BusinessUnit": "${escapeStringForJson(businessUnit)}",
  "Department": "${escapeStringForJson(department)}",
  "SubDepartment": "${escapeStringForJson(subDepartment)}",
  "Designation": "${escapeStringForJson(designation)}",
  "Region": "${escapeStringForJson(region)}",
  "Branch": "${escapeStringForJson(branch)}",
  "SubBranch": "${escapeStringForJson(subBranch)}",
  "EmploymentType": "${escapeStringForJson(employmentType)}",
  "EmploymentStatus": "${escapeStringForJson(employmentStatus)}",
  "ConfirmationStatus": "${escapeStringForJson(confirmationStatus)}",
  "ReportingManager": "${escapeStringForJson(reportingManager)}",
  "FunctionalManager": "${escapeStringForJson(functionalManager)}",
  "ReportingManager3": "${escapeStringForJson(reportingManager3)}",
  "PFNumber": "${escapeStringForJson(pFNumber)}",
  "UAN": "${escapeStringForJson(uan)}",
  "EmployeeContributionLimit": "${escapeStringForJson(employeeContributionLimit)}",
  "EmployerContributionLimit": "${escapeStringForJson(employerContributionLimit)}",
  "PensionNumber": "${escapeStringForJson(pensionNumber)}",
  "PF": ${pf},
  "Gratuity": ${gratuity},
  "DraftYN": ${draftYN}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateEmploymentDetails',
      apiUrl: '${baseUrl}employment/update/${corpId}/${empCode}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class FetchEmploymentDetailsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empCode = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchEmploymentDetails',
      apiUrl: '${baseUrl}employment/${corpId}/${empCode}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'EmpCode': empCode,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  int? dataid(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.id''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corp_id''',
      ));
  String? companyname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.company_name''',
      ));
  String? dateOfJoining(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.dateOfJoining''',
      ));
  String? region(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.Region''',
      ));
  String? branch(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.Branch''',
      ));
  String? subBranch(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.SubBranch''',
      ));
  String? employmentType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.EmploymentType''',
      ));
  String? employmentStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.EmploymentStatus''',
      ));
  String? confirmationStatus(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.ConfirmationStatus''',
      ));
  String? reportingManager(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.ReportingManager''',
      ));
  String? designation(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.Designation''',
      ));
  String? subDepartment(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.SubDepartment''',
      ));
  String? department(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.Department''',
      ));
  String? businessUnit(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.BusinessUnit''',
      ));
  String? biometricId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.BiometricId''',
      ));
  String? empCode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.EmpCode''',
      ));
  String? functionalManager(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.FunctionalManager''',
      ));
  String? pFNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.PFNumber''',
      ));
  String? uan(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.UAN''',
      ));
  String? employeeContributionLimit(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.EmployeeContributionLimit''',
      ));
  String? employerContributionLimit(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.EmployerContributionLimit''',
      ));
  String? pensionNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.PensionNumber''',
      ));
  int? pf(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.PF''',
      ));
  int? gratuity(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.Gratuity''',
      ));
  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? reportingManager3(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.ReportingManager3''',
      ));
}

class CheckEmploymentEmpCodeDataCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empCode = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "EmpCode": "${escapeStringForJson(empCode)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'CheckEmploymentEmpCodeData',
      apiUrl: '${baseUrl}employment/check-empcode',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
}

class CheckEmployeeDataByEmpCodeCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empCode = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "EmpCode": "${escapeStringForJson(empCode)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'CheckEmployeeDataByEmpCode',
      apiUrl: '${baseUrl}employee/check-empcode',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
}

class AddEmployeeDetailsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empCode = '',
    String? prefix = '',
    String? firstName = '',
    String? middleName = '',
    String? lastName = '',
    String? maritalStatus = '',
    String? dob = '',
    String? gender = '',
    String? bloodGroup = '',
    String? nationality = '',
    String? workEmail = '',
    String? mobile = '',
    String? skillType = '',
    String? pan = '',
    String? adhaar = '',
    String? passport = '',
    String? passportExpiryDate = '',
    String? personalEmail = '',
    String? emgContactName = '',
    String? emgNumber = '',
    String? emgContactRelation = '',
    String? pmntAddress = '',
    String? pmntState = '',
    String? pmntCity = '',
    String? pmntPincode = '',
    String? crntAddress = '',
    String? crntState = '',
    String? crntCity = '',
    int? draftYN,
    String? pmntCountry = '',
    String? crntCountry = '',
    int? sameAsPmntAddYN,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "EmpCode": "${escapeStringForJson(empCode)}",
  "prefix": "${escapeStringForJson(prefix)}",
  "FirstName": "${escapeStringForJson(firstName)}",
  "MiddleName": "${escapeStringForJson(middleName)}",
  "LastName": "${escapeStringForJson(lastName)}",
  "MaritalStatus": "${escapeStringForJson(maritalStatus)}",
  "DOB": "${escapeStringForJson(dob)}",
  "Gender": "${escapeStringForJson(gender)}",
  "BloodGroup": "${escapeStringForJson(bloodGroup)}",
  "Nationality": "${escapeStringForJson(nationality)}",
  "WorkEmail": "${escapeStringForJson(workEmail)}",
  "Mobile": "${escapeStringForJson(mobile)}",
  "SkillType": "${escapeStringForJson(skillType)}",
  "Pan": "${escapeStringForJson(pan)}",
  "Adhaar": "${escapeStringForJson(adhaar)}",
  "Passport": "${escapeStringForJson(passport)}",
  "PassportExpiryDate": "${escapeStringForJson(passportExpiryDate)}",
  "PersonalEmail": "${escapeStringForJson(personalEmail)}",
  "EmgContactName": "${escapeStringForJson(emgContactName)}",
  "EmgNumber": "${escapeStringForJson(emgNumber)}",
  "EmgContactRelation": "${escapeStringForJson(emgContactRelation)}",
  "PmntAddress": "${escapeStringForJson(pmntAddress)}",
  "PmntState": "${escapeStringForJson(pmntState)}",
  "PmntCity": "${escapeStringForJson(pmntCity)}",
  "PmntPincode": "${escapeStringForJson(pmntPincode)}",
  "CrntAddress": "${escapeStringForJson(crntAddress)}",
  "CrntState": "${escapeStringForJson(crntState)}",
  "CrntCity": "${escapeStringForJson(crntCity)}",
  "DraftYN": ${draftYN},
  "CrntCountry": "${escapeStringForJson(crntCountry)}",
  "PmntCountry": "${escapeStringForJson(pmntCountry)}",
  "SameAsPmntAddYN": ${sameAsPmntAddYN}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddEmployeeDetails',
      apiUrl: '${baseUrl}employee/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateEmployeeDetailsCall {
  Future<ApiCallResponse> call({
    int? id,
    String? empCode = '',
    String? corpId = '',
    String? prefix = '',
    String? firstName = '',
    String? middleName = '',
    String? lastName = '',
    String? maritalStatus = '',
    String? dob = '',
    String? gender = '',
    String? bloodGroup = '',
    String? nationality = '',
    String? workEmail = '',
    String? mobile = '',
    String? skillType = '',
    String? pan = '',
    String? adhaar = '',
    String? passport = '',
    String? passportExpiryDate = '',
    String? personalEmail = '',
    String? emgContactName = '',
    String? emgNumber = '',
    String? emgContactRelation = '',
    String? pmntAddress = '',
    String? pmntState = '',
    String? pmntCity = '',
    String? pmntPincode = '',
    String? crntAddress = '',
    String? crntState = '',
    String? crntCity = '',
    int? draftYN,
    String? crntCountry = '',
    String? pmntCountry = '',
    int? sameAsPmntAddYN,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "id": ${id},
  "corp_id": "${escapeStringForJson(corpId)}",
  "EmpCode": "${escapeStringForJson(empCode)}",
  "prefix": "${escapeStringForJson(prefix)}",
  "FirstName": "${escapeStringForJson(firstName)}",
  "MiddleName": "${escapeStringForJson(middleName)}",
  "LastName": "${escapeStringForJson(lastName)}",
  "MaritalStatus": "${escapeStringForJson(maritalStatus)}",
  "DOB": "${escapeStringForJson(dob)}",
  "Gender": "${escapeStringForJson(gender)}",
  "BloodGroup": "${escapeStringForJson(bloodGroup)}",
  "Nationality": "${escapeStringForJson(nationality)}",
  "WorkEmail": "${escapeStringForJson(workEmail)}",
  "Mobile": "${escapeStringForJson(mobile)}",
  "SkillType": "${escapeStringForJson(skillType)}",
  "Pan": "${escapeStringForJson(pan)}",
  "Adhaar": "${escapeStringForJson(adhaar)}",
  "Passport": "${escapeStringForJson(passport)}",
  "PassportExpiryDate": "${escapeStringForJson(passportExpiryDate)}",
  "PersonalEmail": "${escapeStringForJson(personalEmail)}",
  "EmgContactName": "${escapeStringForJson(emgContactName)}",
  "EmgNumber": "${escapeStringForJson(emgNumber)}",
  "EmgContactRelation": "${escapeStringForJson(emgContactRelation)}",
  "PmntAddress": "${escapeStringForJson(pmntAddress)}",
  "PmntState": "${escapeStringForJson(pmntState)}",
  "PmntCity": "${escapeStringForJson(pmntCity)}",
  "PmntPincode": "${escapeStringForJson(pmntPincode)}",
  "CrntAddress": "${escapeStringForJson(crntAddress)}",
  "CrntState": "${escapeStringForJson(crntState)}",
  "CrntCity": "${escapeStringForJson(crntCity)}",
  "DraftYN": ${draftYN},
  "CrntCountry": "${escapeStringForJson(crntCountry)}",
  "PmntCountry": "${escapeStringForJson(pmntCountry)}",
  "SameAsPmntAddYN": ${sameAsPmntAddYN}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateEmployeeDetails',
      apiUrl: '${baseUrl}employee/update/${corpId}/${empCode}/${id}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchEmployeeDetailsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empCode = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchEmployeeDetails',
      apiUrl: '${baseUrl}employee/${corpId}/${empCode}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'EmpCode': empCode,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.id''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corp_id''',
      ));
  String? empCode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.EmpCode''',
      ));
  String? prefix(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.prefix''',
      ));
  String? firstName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.FirstName''',
      ));
  String? middleName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.MiddleName''',
      ));
  String? lastName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.LastName''',
      ));
  String? maritalStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.MaritalStatus''',
      ));
  String? dob(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.DOB''',
      ));
  String? gender(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.Gender''',
      ));
  String? bloodGroup(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.BloodGroup''',
      ));
  String? nationality(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.Nationality''',
      ));
  String? workEmail(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.WorkEmail''',
      ));
  String? mobile(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.Mobile''',
      ));
  String? skillType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.SkillType''',
      ));
  String? pan(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.Pan''',
      ));
  String? adhaar(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.Adhaar''',
      ));
  String? passport(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.Passport''',
      ));
  String? passportExpiryDate(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.PassportExpiryDate''',
      ));
  String? personalEmail(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.PersonalEmail''',
      ));
  String? emgContactName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.EmgContactName''',
      ));
  String? emgNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.EmgNumber''',
      ));
  String? emgContactRelation(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.EmgContactRelation''',
      ));
  String? pmntAddress(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.PmntAddress''',
      ));
  String? pmntCountry(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.PmntCountry''',
      ));
  String? pmntState(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.PmntState''',
      ));
  String? pmntCity(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.PmntCity''',
      ));
  String? pmntPincode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.PmntPincode''',
      ));
  String? crntAddress(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.CrntAddress''',
      ));
  String? crntCountry(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.CrntCountry''',
      ));
  String? crntState(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.CrntState''',
      ));
  String? crntCity(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.CrntCity''',
      ));
  int? sameAsPmntAddYN(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.SameAsPmntAddYN''',
      ));
  int? draftYN(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.DraftYN''',
      ));
}

class AddEmployeeStatutoryCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empCode = '',
    String? taxRegime = '',
    int? adhaarPanLinkedYN = 0,
    int? providentFundYN,
    String? pFNo = '',
    String? uan = '',
    int? pensionYN = 0,
    int? empStateInsuranceYN = 0,
    String? empStateInsNo = '',
    String? empStateInsDispensaryName = '',
    String? eSISubUnitCode = '',
    int? labourWelfareFundYN = 0,
    int? ptyn = 0,
    int? bonusYN = 0,
    int? gratuityYN = 0,
    int? gratuityInCtcYN = 0,
    String? dateOfJoin = '',
    int? voluntaryPfYN = 0,
    String? voluntaryPFAmount = '',
    String? voluntaryPFPercent = '',
    String? voluntaryPFEffectiveDate = '',
    int? employerCtbnToNPSYN = 0,
    String? employerAmount = '',
    String? employerPercentage = '',
    String? employerPanNumber = '',
    String? salaryMode = '',
    String? salaryBank = '',
    String? reimbursementMode = '',
    String? reimbursementBank = '',
    int? draftYN = 0,
    String? pensionNo = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "EmpCode": "${escapeStringForJson(empCode)}",
  "TaxRegime": "${escapeStringForJson(taxRegime)}",
  "AdhaarPanLinkedYN": ${adhaarPanLinkedYN},
  "ProvidentFundYN": ${providentFundYN},
  "PFNo": "${escapeStringForJson(pFNo)}",
  "UAN": "${escapeStringForJson(uan)}",
  "PensionYN": ${pensionYN},
  "PensionNo": "${escapeStringForJson(pensionNo)}",
  "EmpStateInsuranceYN": ${empStateInsuranceYN},
  "EmpStateInsNo": "${escapeStringForJson(empStateInsNo)}",
  "EmpStateInsDispensaryName": "${escapeStringForJson(empStateInsDispensaryName)}",
  "ESISubUnitCode": "${escapeStringForJson(eSISubUnitCode)}",
  "LabourWelfareFundYN": ${labourWelfareFundYN},
  "PTYN": ${ptyn},
  "BonusYN": ${bonusYN},
  "GratuityYN": ${gratuityYN},
  "GratuityInCtcYN": ${gratuityInCtcYN},
  "DateOfJoin": "${escapeStringForJson(dateOfJoin)}",
  "VoluntaryPfYN": ${voluntaryPfYN},
  "VoluntaryPFAmount": "${escapeStringForJson(voluntaryPFAmount)}",
  "VoluntaryPFPercent": "${escapeStringForJson(voluntaryPFPercent)}",
  "VoluntaryPFEffectiveDate": "${escapeStringForJson(voluntaryPFEffectiveDate)}",
  "EmployerCtbnToNPSYN": ${employerCtbnToNPSYN},
  "EmployerAmount": "${escapeStringForJson(employerAmount)}",
  "EmployerPercentage": "${escapeStringForJson(employerPercentage)}",
  "EmployerPanNumber": "${escapeStringForJson(employerPanNumber)}",
  "SalaryMode": "${escapeStringForJson(salaryMode)}",
  "SalaryBank": "${escapeStringForJson(salaryBank)}",
  "ReimbursementMode": "${escapeStringForJson(reimbursementMode)}",
  "ReimbursementBank": "${escapeStringForJson(reimbursementBank)}",
  "DraftYN": ${draftYN}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddEmployeeStatutory',
      apiUrl: '${baseUrl}statutory/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateEmployeeStatutoryCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empCode = '',
    int? id,
    String? taxRegime = '',
    int? adhaarPanLinkedYN = 0,
    int? providentFundYN = 0,
    String? pFNo = '',
    String? uan = '',
    int? pensionYN = 0,
    int? empStateInsuranceYN = 0,
    String? empStateInsNo = '',
    String? empStateInsDispensaryName = '',
    String? eSISubUnitCode = '',
    int? labourWelfareFundYN = 0,
    int? ptyn = 0,
    int? bonusYN = 0,
    int? gratuityYN = 0,
    int? gratuityInCtcYN = 0,
    String? dateOfJoin = '',
    int? voluntaryPfYN = 0,
    String? voluntaryPFAmount = '',
    String? voluntaryPFPercent = '',
    String? voluntaryPFEffectiveDate = '',
    int? employerCtbnToNPSYN = 0,
    String? employerAmount = '',
    String? employerPercentage = '',
    String? employerPanNumber = '',
    String? salaryMode = '',
    String? salaryBank = '',
    String? reimbursementMode = '',
    String? reimbursementBank = '',
    int? draftYN = 0,
    String? pensionNo = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "TaxRegime": "${escapeStringForJson(taxRegime)}",
  "AdhaarPanLinkedYN": ${adhaarPanLinkedYN},
  "ProvidentFundYN": ${providentFundYN},
  "PFNo": "${escapeStringForJson(pFNo)}",
  "UAN": "${escapeStringForJson(uan)}",
  "PensionYN": ${pensionYN},
  "PensionNo": "${escapeStringForJson(pensionNo)}",
  "EmpStateInsuranceYN": ${empStateInsuranceYN},
  "EmpStateInsNo": "${escapeStringForJson(empStateInsNo)}",
  "EmpStateInsDispensaryName": "${escapeStringForJson(empStateInsDispensaryName)}",
  "ESISubUnitCode": "${escapeStringForJson(eSISubUnitCode)}",
  "LabourWelfareFundYN": ${labourWelfareFundYN},
  "PTYN": ${ptyn},
  "BonusYN": ${bonusYN},
  "GratuityYN": ${gratuityYN},
  "GratuityInCtcYN": ${gratuityInCtcYN},
  "DateOfJoin": "${escapeStringForJson(dateOfJoin)}",
  "VoluntaryPfYN": ${voluntaryPfYN},
  "VoluntaryPFAmount": "${escapeStringForJson(voluntaryPFAmount)}",
  "VoluntaryPFPercent": "${escapeStringForJson(voluntaryPFPercent)}",
  "VoluntaryPFEffectiveDate": "${escapeStringForJson(voluntaryPFEffectiveDate)}",
  "EmployerCtbnToNPSYN": ${employerCtbnToNPSYN},
  "EmployerAmount": "${escapeStringForJson(employerAmount)}",
  "EmployerPercentage": "${escapeStringForJson(employerPercentage)}",
  "EmployerPanNumber": "${escapeStringForJson(employerPanNumber)}",
  "SalaryMode": "${escapeStringForJson(salaryMode)}",
  "SalaryBank": "${escapeStringForJson(salaryBank)}",
  "ReimbursementMode": "${escapeStringForJson(reimbursementMode)}",
  "ReimbursementBank": "${escapeStringForJson(reimbursementBank)}",
  "DraftYN": ${draftYN}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateEmployeeStatutory',
      apiUrl: '${baseUrl}statutory/update/${corpId}/${empCode}/${id}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CheckStatutoryByEmpCodeCorpIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empCode = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'CheckStatutoryByEmpCodeCorpId',
      apiUrl: '${baseUrl}statutory/exists/${corpId}/${empCode}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'EmpCode': empCode,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class FetchEmployeeStatutoryDetailsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empCode = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchEmployeeStatutoryDetails',
      apiUrl: '${baseUrl}statutory/${corpId}/${empCode}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'EmpCode': empCode,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
  String? empCode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].EmpCode''',
      ));
  String? taxRegime(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].TaxRegime''',
      ));
  int? adhaarPanLinkedYN(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].AdhaarPanLinkedYN''',
      ));
  int? providentFundYN(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].ProvidentFundYN''',
      ));
  String? pFNo(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].PFNo''',
      ));
  String? uan(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].UAN''',
      ));
  int? pensionYN(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].PensionYN''',
      ));
  int? labourWelfareFundYN(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].LabourWelfareFundYN''',
      ));
  int? empStateInsuranceYN(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].EmpStateInsuranceYN''',
      ));
  int? ptyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].PTYN''',
      ));
  int? bonusYN(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].BonusYN''',
      ));
  int? gratuityYN(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].GratuityYN''',
      ));
  int? gratuityInCtcYN(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].GratuityInCtcYN''',
      ));
  int? voluntaryPfYN(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].VoluntaryPfYN''',
      ));
  String? voluntaryPFPercent(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].VoluntaryPFPercent''',
      ));
  String? voluntaryPFEffectiveDate(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].VoluntaryPFEffectiveDate''',
      ));
  int? employerCtbnToNPSYN(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].EmployerCtbnToNPSYN''',
      ));
  String? employerPercentage(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].EmployerPercentage''',
      ));
  String? employerPanNumber(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].EmployerPanNumber''',
      ));
  String? salaryMode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].SalaryMode''',
      ));
  String? salaryBank(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].SalaryBank''',
      ));
  String? reimbursementMode(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].ReimbursementMode''',
      ));
  String? reimbursementBank(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].ReimbursementBank''',
      ));
  String? empStateInsNo(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].EmpStateInsNo''',
      ));
  String? empStateInsDispensaryName(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].EmpStateInsDispensaryName''',
      ));
  String? eSISubUnitCode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].ESISubUnitCode''',
      ));
  String? dateOfJoin(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].DateOfJoin''',
      ));
  String? voluntaryPFAmount(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].VoluntaryPFAmount''',
      ));
  String? employerAmount(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].EmployerAmount''',
      ));
  int? draftYN(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].DraftYN''',
      ));
  String? pensionNo(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].PensionNo''',
      ));
}

class AddEmployeeChildCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empCode = '',
    String? childName = '',
    String? childDob = '',
    String? childGender = '',
    int? dependentYN = 0,
    int? goingSchoolYN = 0,
    int? stayingHostel = 0,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "EmpCode": "${escapeStringForJson(empCode)}",
  "ChildName": "${escapeStringForJson(childName)}",
  "ChildDob": "${escapeStringForJson(childDob)}",
  "ChildGender": "${escapeStringForJson(childGender)}",
  "DependentYN": ${dependentYN},
  "GoingSchoolYN": ${goingSchoolYN},
  "StayingHostel": ${stayingHostel}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddEmployeeChild',
      apiUrl: '${baseUrl}child/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchChildDetailsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empCode = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchChildDetails',
      apiUrl: '${baseUrl}child/${corpId}/${empCode}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'EmpCode': empCode,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
  String? empCode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].EmpCode''',
      ));
  String? childName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].ChildName''',
      ));
  String? childDob(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].ChildDob''',
      ));
  String? childGender(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].ChildGender''',
      ));
  int? dependentYN(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].DependentYN''',
      ));
  int? goingSchoolYN(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].GoingSchoolYN''',
      ));
  int? stayingHostel(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].StayingHostel''',
      ));
}

class AddEmployeeWorkExperienceCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empcode = '',
    String? companyName = '',
    String? designation = '',
    String? fromDate = '',
    String? toDate = '',
    String? description = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "empcode": "${escapeStringForJson(empcode)}",
  "CompanyName": "${escapeStringForJson(companyName)}",
  "Designation": "${escapeStringForJson(designation)}",
  "FromDate": "${escapeStringForJson(fromDate)}",
  "ToDate": "${escapeStringForJson(toDate)}",
  "Description": "${escapeStringForJson(description)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddEmployeeWorkExperience',
      apiUrl: '${baseUrl}workexperience/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateEmployeeWorkExperienceCall {
  Future<ApiCallResponse> call({
    int? id,
    String? empcode = '',
    String? corpId = '',
    String? companyName = '',
    String? designation = '',
    String? fromDate = '',
    String? toDate = '',
    String? description = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "empcode": "${escapeStringForJson(empcode)}",
  "CompanyName": "${escapeStringForJson(companyName)}",
  "Designation": "${escapeStringForJson(designation)}",
  "FromDate": "${escapeStringForJson(fromDate)}",
  "ToDate": "${escapeStringForJson(toDate)}",
  "Description": "${escapeStringForJson(description)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateEmployeeWorkExperience',
      apiUrl: '${baseUrl}workexperience/update/${corpId}/${empcode}/${id}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchEmployeeWorkExperienceCall {
  Future<ApiCallResponse> call({
    String? empcode = '',
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchEmployeeWorkExperience',
      apiUrl: '${baseUrl}workexperience/${corpId}/${empcode}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'empcode': empcode,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
  String? empcode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].empcode''',
      ));
  String? companyName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].CompanyName''',
      ));
  String? designation(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].Designation''',
      ));
  String? fromDate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].FromDate''',
      ));
  String? toDate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].ToDate''',
      ));
  String? description(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].Description''',
      ));
  int? totalmonths(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].total_months''',
      ));
}

class AddEmployeeEducationCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empcode = '',
    String? degree = '',
    String? specialization = '',
    String? type = '',
    String? fromYear = '',
    String? toYear = '',
    String? university = '',
    String? institute = '',
    String? grade = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "empcode": "${escapeStringForJson(empcode)}",
  "Degree": "${escapeStringForJson(degree)}",
  "Specialization": "${escapeStringForJson(specialization)}",
  "Type": "${escapeStringForJson(type)}",
  "FromYear": "${escapeStringForJson(fromYear)}",
  "ToYear": "${escapeStringForJson(toYear)}",
  "University": "${escapeStringForJson(university)}",
  "Institute": "${escapeStringForJson(institute)}",
  "Grade": "${escapeStringForJson(grade)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddEmployeeEducation',
      apiUrl: '${baseUrl}education/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateEmployeeEducationCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empcode = '',
    int? id,
    String? degree = '',
    String? specialization = '',
    String? type = '',
    String? fromYear = '',
    String? toYear = '',
    String? university = '',
    String? institute = '',
    String? grade = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "empcode": "${escapeStringForJson(empcode)}",
  "Degree": "${escapeStringForJson(degree)}",
  "Specialization": "${escapeStringForJson(specialization)}",
  "Type": "${escapeStringForJson(type)}",
  "FromYear": "${escapeStringForJson(fromYear)}",
  "ToYear": "${escapeStringForJson(toYear)}",
  "University": "${escapeStringForJson(university)}",
  "Institute": "${escapeStringForJson(institute)}",
  "Grade": "${escapeStringForJson(grade)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateEmployeeEducation',
      apiUrl: '${baseUrl}education/update/${corpId}/${empcode}/${id}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchEmployeeEducationCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empcode = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchEmployeeEducation',
      apiUrl: '${baseUrl}education/${corpId}/${empcode}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'empcode': empcode,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
  String? empcode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].empcode''',
      ));
  String? degree(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].Degree''',
      ));
  String? specialization(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].Specialization''',
      ));
  String? type(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].Type''',
      ));
  String? fromYear(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].FromYear''',
      ));
  String? toYear(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].ToYear''',
      ));
  String? university(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].University''',
      ));
  String? institute(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].Institute''',
      ));
  String? grade(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].Grade''',
      ));
}

class AddEmployeeInsurancePolicyCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empcode = '',
    String? name = '',
    String? relationship = '',
    String? dob = '',
    String? gender = '',
    String? policyNo = '',
    String? insuranceType = '',
    String? assuredSum = '',
    String? premium = '',
    String? issueDate = '',
    String? validUpto = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "empcode": "${escapeStringForJson(empcode)}",
  "name": "${escapeStringForJson(name)}",
  "relationship": "${escapeStringForJson(relationship)}",
  "dob": "${escapeStringForJson(dob)}",
  "gender": "${escapeStringForJson(gender)}",
  "policy_no": "${escapeStringForJson(policyNo)}",
  "insurance_type": "${escapeStringForJson(insuranceType)}",
  "assured_sum": "${escapeStringForJson(assuredSum)}",
  "premium": "${escapeStringForJson(premium)}",
  "issue_date": "${escapeStringForJson(issueDate)}",
  "valid_upto": "${escapeStringForJson(validUpto)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddEmployeeInsurancePolicy',
      apiUrl: '${baseUrl}employee/insurance-policy/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class UpdateEmployeeInsurancePolicyCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empcode = '',
    String? name = '',
    String? relationship = '',
    String? dob = '',
    String? gender = '',
    String? policyNo = '',
    String? insuranceType = '',
    double? assuredSum,
    double? premium,
    String? issueDate = '',
    String? validUpto = '',
    int? id,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "empcode": "${escapeStringForJson(empcode)}",
  "id": ${id},
  "name": "${escapeStringForJson(name)}",
  "relationship": "${escapeStringForJson(relationship)}",
  "dob": "${escapeStringForJson(dob)}",
  "gender": "${escapeStringForJson(gender)}",
  "policy_no": "${escapeStringForJson(policyNo)}",
  "insurance_type": "${escapeStringForJson(insuranceType)}",
  "assured_sum": ${assuredSum},
  "premium": ${premium},
  "issue_date": "${escapeStringForJson(issueDate)}",
  "valid_upto": "${escapeStringForJson(validUpto)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateEmployeeInsurancePolicy',
      apiUrl:
          '${baseUrl}employee/insurance-policy/update/${corpId}/${empcode}/${id}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteEmployeeInsurancePolicyCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empcode = '',
    int? id,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteEmployeeInsurancePolicy',
      apiUrl:
          '${baseUrl}employee/insurance-policy/delete/${corpId}/${empcode}/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'empcode': empcode,
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchEmployeeInsurancePolicyCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empcode = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchEmployeeInsurancePolicy',
      apiUrl: '${baseUrl}employee/insurance-policy/${corpId}/${empcode}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'empcode': empcode,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? corpid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corp_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? empcode(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].empcode''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? name(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? relationship(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].relationship''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dob(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].dob''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? gender(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].gender''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? policyno(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].policy_no''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? insurancetype(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].insurance_type''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? assuredsum(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].assured_sum''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? premium(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].premium''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? issuedate(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].issue_date''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? validupto(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].valid_upto''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? color(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].color''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class AddEmployeeNomineeCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empcode = '',
    String? statutoryType = '',
    String? relation = '',
    String? dob = '',
    String? gender = '',
    String? sharePercent = '',
    String? contactNo = '',
    String? addr = '',
    String? remarks = '',
    int? minorYn = 0,
    String? nomineeName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "empcode": "${escapeStringForJson(empcode)}",
  "statutory_type": "${escapeStringForJson(statutoryType)}",
  "nominee_name": "${escapeStringForJson(nomineeName)}",
  "relation": "${escapeStringForJson(relation)}",
  "dob": "${escapeStringForJson(dob)}",
  "gender": "${escapeStringForJson(gender)}",
  "share_percent": "${escapeStringForJson(sharePercent)}",
  "contact_no": "${escapeStringForJson(contactNo)}",
  "addr": "${escapeStringForJson(addr)}",
  "remarks": "${escapeStringForJson(remarks)}",
  "minor_yn": ${minorYn}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddEmployeeNominee',
      apiUrl: '${baseUrl}employee/nominee/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateEmployeeNomineeCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empcode = '',
    int? id,
    String? statutoryType = '',
    String? relation = '',
    String? dob = '',
    String? gender = '',
    String? sharePercent = '',
    String? contactNo = '',
    String? addr = '',
    String? remarks = '',
    int? minorYn = 0,
    String? nomineeName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "statutory_type": "${escapeStringForJson(statutoryType)}",
  "relation": "${escapeStringForJson(relation)}",
  "dob": "${escapeStringForJson(dob)}",
  "gender": "${escapeStringForJson(gender)}",
  "share_percent": "${escapeStringForJson(sharePercent)}",
  "contact_no": "${escapeStringForJson(contactNo)}",
  "addr": "${escapeStringForJson(addr)}",
  "remarks": "${escapeStringForJson(remarks)}",
  "minor_yn": ${minorYn},
  "nominee_name": "${escapeStringForJson(nomineeName)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateEmployeeNominee',
      apiUrl: '${baseUrl}employee/nominee/update/${corpId}/${empcode}/${id}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteEmployeeNomineeCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empcode = '',
    int? id,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteEmployeeNominee',
      apiUrl: '${baseUrl}employee/nominee/delete/${corpId}/${empcode}/${id}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'empcode': empcode,
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchEmployeeNomineeDetailsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empcode = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchEmployeeNomineeDetails',
      apiUrl: '${baseUrl}employee/nominee/${corpId}/${empcode}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'empcode': empcode,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
  String? empcode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].empcode''',
      ));
  String? statutorytype(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].statutory_type''',
      ));
  String? relation(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].relation''',
      ));
  String? dob(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].dob''',
      ));
  String? gender(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].gender''',
      ));
  String? sharepercent(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].share_percent''',
      ));
  String? contactno(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].contact_no''',
      ));
  String? addr(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].addr''',
      ));
  String? remarks(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].remarks''',
      ));
  String? color(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].color''',
      ));
  int? minoryn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].minor_yn''',
      ));
  String? nomineename(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].nominee_name''',
      ));
}

class AddEmployeeFamilyCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empCode = '',
    String? fatherName = '',
    String? fatherDOB = '',
    String? motherName = '',
    String? motherDob = '',
    String? maritalStatus = '',
    String? spuseName = '',
    String? spouseDob = '',
    String? marriageDate = '',
    String? dependentName = '',
    String? dependentRelation = '',
    String? dependentDob = '',
    String? dependentGender = '',
    String? dependentRemarks = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "EmpCode": "${escapeStringForJson(empCode)}",
  "FatherName": "${escapeStringForJson(fatherName)}",
  "FatherDOB": "${escapeStringForJson(fatherDOB)}",
  "MotherName": "${escapeStringForJson(motherName)}",
  "MotherDob": "${escapeStringForJson(motherDob)}",
  "MaritalStatus": "${escapeStringForJson(maritalStatus)}",
  "SpuseName": "${escapeStringForJson(spuseName)}",
  "SpouseDob": "${escapeStringForJson(spouseDob)}",
  "MarriageDate": "${escapeStringForJson(marriageDate)}",
  "DependentName": "${escapeStringForJson(dependentName)}",
  "DependentRelation": "${escapeStringForJson(dependentRelation)}",
  "DependentDob": "${escapeStringForJson(dependentDob)}",
  "DependentGender": "${escapeStringForJson(dependentGender)}",
  "DependentRemarks": "${escapeStringForJson(dependentRemarks)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddEmployeeFamily',
      apiUrl: '${baseUrl}family/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateEmployeeFamilyCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empCode = '',
    String? fatherName = '',
    String? fatherDOB = '',
    String? motherName = '',
    String? motherDob = '',
    String? maritalStatus = '',
    String? spuseName = '',
    String? spouseDob = '',
    String? marriageDate = '',
    String? dependentName = '',
    String? dependentRelation = '',
    String? dependentDob = '',
    String? dependentGender = '',
    String? dependentRemarks = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "EmpCode": "${escapeStringForJson(empCode)}",
  "FatherName": "${escapeStringForJson(fatherName)}",
  "FatherDOB": "${escapeStringForJson(fatherDOB)}",
  "MotherName": "${escapeStringForJson(motherName)}",
  "MotherDob": "${escapeStringForJson(motherDob)}",
  "MaritalStatus": "${escapeStringForJson(maritalStatus)}",
  "SpuseName": "${escapeStringForJson(spuseName)}",
  "SpouseDob": "${escapeStringForJson(spouseDob)}",
  "MarriageDate": "${escapeStringForJson(marriageDate)}",
  "DependentName": "${escapeStringForJson(dependentName)}",
  "DependentRelation": "${escapeStringForJson(dependentRelation)}",
  "DependentDob": "${escapeStringForJson(dependentDob)}",
  "DependentGender": "${escapeStringForJson(dependentGender)}",
  "DependentRemarks": "${escapeStringForJson(dependentRemarks)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateEmployeeFamily',
      apiUrl: '${baseUrl}family/update/${corpId}/${empCode}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CheckFamilyDetailsByEmpCodeCorpIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empCode = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'CheckFamilyDetailsByEmpCodeCorpId',
      apiUrl: '${baseUrl}family/exists/${corpId}/${empCode}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'EmpCode': empCode,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class FetchEmployeeFamilyDetailsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empCode = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchEmployeeFamilyDetails',
      apiUrl: '${baseUrl}family/${corpId}/${empCode}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'EmpCode': empCode,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
  String? empCode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].EmpCode''',
      ));
  String? fatherName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].FatherName''',
      ));
  String? fatherDOB(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].FatherDOB''',
      ));
  String? motherName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].MotherName''',
      ));
  String? motherDob(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].MotherDob''',
      ));
  String? maritalStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].MaritalStatus''',
      ));
  String? spuseName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].SpuseName''',
      ));
  String? spouseDob(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].SpouseDob''',
      ));
  String? marriageDate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].MarriageDate''',
      ));
  String? dependentName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].DependentName''',
      ));
  String? dependentRelation(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].DependentRelation''',
      ));
  String? dependentDob(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].DependentDob''',
      ));
  String? dependentGender(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].DependentGender''',
      ));
  String? dependentRemarks(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].DependentRemarks''',
      ));
}

class AddEmployeeSkillsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empcode = '',
    String? skillName = '',
    String? proficiency = '',
    String? description = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "empcode": "${escapeStringForJson(empcode)}",
  "SkillName": "${escapeStringForJson(skillName)}",
  "Proficiency": "${escapeStringForJson(proficiency)}",
  "Description": "${escapeStringForJson(description)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddEmployeeSkills',
      apiUrl: '${baseUrl}employee/skills/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchEmployeeSkillsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empcode = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchEmployeeSkills',
      apiUrl: '${baseUrl}employee/skills/${corpId}/${empcode}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'empcode': empcode,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
  String? empcode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].empcode''',
      ));
  String? skillName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].SkillName''',
      ));
  String? proficiency(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].Proficiency''',
      ));
  String? description(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].Description''',
      ));
}

class AddEmployeeBankDetailsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empcode = '',
    String? slryPayMode = '',
    String? slryBankName = '',
    String? slryBranchName = '',
    String? slryIFSCCode = '',
    String? slryAcntNo = '',
    String? rimbPayMode = '',
    String? rimbBankName = '',
    String? rimbBranchName = '',
    String? rimbIFSCCode = '',
    String? rimbAcntNo = '',
    int? sameAsSalaryYn,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "empcode": "${escapeStringForJson(empcode)}",
  "SlryPayMode": "${escapeStringForJson(slryPayMode)}",
  "SlryBankName": "${escapeStringForJson(slryBankName)}",
  "SlryBranchName": "${escapeStringForJson(slryBranchName)}",
  "SlryIFSCCode": "${escapeStringForJson(slryIFSCCode)}",
  "SlryAcntNo": "${escapeStringForJson(slryAcntNo)}",
  "RimbPayMode": "${escapeStringForJson(rimbPayMode)}",
  "RimbBankName": "${escapeStringForJson(rimbBankName)}",
  "RimbBranchName": "${escapeStringForJson(rimbBranchName)}",
  "RimbIFSCCode": "${escapeStringForJson(rimbIFSCCode)}",
  "RimbAcntNo": "${escapeStringForJson(rimbAcntNo)}",
  "same_as_salary_yn": ${sameAsSalaryYn}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddEmployeeBankDetails',
      apiUrl: '${baseUrl}employee/bank/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateEmployeeBankDetailsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empcode = '',
    String? slryPayMode = '',
    String? slryBankName = '',
    String? slryBranchName = '',
    String? slryIFSCCode = '',
    String? slryAcntNo = '',
    String? rimbPayMode = '',
    String? rimbBankName = '',
    String? rimbBranchName = '',
    String? rimbIFSCCode = '',
    String? rimbAcntNo = '',
    int? sameAsSalaryYn,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "empcode": "${escapeStringForJson(empcode)}",
  "SlryPayMode": "${escapeStringForJson(slryPayMode)}",
  "SlryBankName": "${escapeStringForJson(slryBankName)}",
  "SlryBranchName": "${escapeStringForJson(slryBranchName)}",
  "SlryIFSCCode": "${escapeStringForJson(slryIFSCCode)}",
  "SlryAcntNo": "${escapeStringForJson(slryAcntNo)}",
  "RimbPayMode": "${escapeStringForJson(rimbPayMode)}",
  "RimbBankName": "${escapeStringForJson(rimbBankName)}",
  "RimbBranchName": "${escapeStringForJson(rimbBranchName)}",
  "RimbIFSCCode": "${escapeStringForJson(rimbIFSCCode)}",
  "RimbAcntNo": "${escapeStringForJson(rimbAcntNo)}",
  "same_as_salary_yn": ${sameAsSalaryYn}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateEmployeeBankDetails',
      apiUrl: '${baseUrl}employee/bank/update/${corpId}/${empcode}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchEmployeeBankDetailsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empcode = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchEmployeeBankDetails',
      apiUrl: '${baseUrl}employee/bank/${corpId}/${empcode}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'empcode': empcode,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].corp_id''',
      ));
  String? empcode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].empcode''',
      ));
  String? slryPayMode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].SlryPayMode''',
      ));
  String? slryBankName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].SlryBankName''',
      ));
  String? slryBranchName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].SlryBranchName''',
      ));
  String? slryIFSCCode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].SlryIFSCCode''',
      ));
  String? slryAcntNo(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].SlryAcntNo''',
      ));
  int? sameassalaryyn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].same_as_salary_yn''',
      ));
  String? rimbPayMode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].RimbPayMode''',
      ));
  String? rimbBankName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].RimbBankName''',
      ));
  String? rimbBranchName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].RimbBranchName''',
      ));
  String? rimbIFSCCode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].RimbIFSCCode''',
      ));
  String? rimbAcntNo(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].RimbAcntNo''',
      ));
}

class CheckEmployeeBankDetailsExistsOrNotCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empcode = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "empcode": "${escapeStringForJson(empcode)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'CheckEmployeeBankDetailsExistsOrNot',
      apiUrl: '${baseUrl}employee/bank/check-empcode',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
}

class RegisterUserCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? emailId = '',
    String? username = '',
    String? password = '',
    String? empcode = '',
    int? activeYn,
    int? adminYn,
    int? supervisorYn,
    String? companyName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "email_id": "${escapeStringForJson(emailId)}",
  "username": "${escapeStringForJson(username)}",
  "password": "${escapeStringForJson(password)}",
  "empcode": "${escapeStringForJson(empcode)}",
  "company_name": "${escapeStringForJson(companyName)}",
  "active_yn": ${activeYn},
  "admin_yn": ${adminYn},
  "supervisor_yn": ${supervisorYn}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'RegisterUser',
      apiUrl: '${baseUrl}userlogin/register',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? user(dynamic response) => getJsonField(
        response,
        r'''$.user''',
      );
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.corp_id''',
      ));
  String? emailid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.email_id''',
      ));
  String? username(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.username''',
      ));
  bool? activeyn(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.user.active_yn''',
      ));
  bool? adminyn(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.user.admin_yn''',
      ));
  bool? supervisoryn(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.user.supervisor_yn''',
      ));
  int? userloginid(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.user.user_login_id''',
      ));
  List<String>? errorsEmailid(dynamic response) => (getJsonField(
        response,
        r'''$.errors.email_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  dynamic? errors(dynamic response) => getJsonField(
        response,
        r'''$.errors''',
      );
}

class FetchEmpCodeFullNameCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchEmpCodeFullName',
      apiUrl: '${baseUrl}employee/empcode-fullname/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<String>? empcodefullname(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].empcode_fullname''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class AddEmployeeProfilePhotoCall {
  Future<ApiCallResponse> call({
    String? empCode = '',
    String? corpId = '',
    FFUploadedFile? photo,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'AddEmployeeProfilePhoto',
      apiUrl: '${baseUrl}employee-profile-photo/add',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'emp_code': empCode,
        'corp_id': corpId,
        'photo': photo,
      },
      bodyType: BodyType.MULTIPART,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class FetchEmployeeProfilePhotoCall {
  Future<ApiCallResponse> call({
    String? empCode = '',
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchEmployeeProfilePhoto',
      apiUrl: '${baseUrl}employee-profile-photo/${corpId}/${empCode}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'emp_code': empCode,
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? empcode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.emp_code''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corp_id''',
      ));
  String? photourl(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.photo_url''',
      ));
}

class DeleteEmployeeProfilePhotoCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empCode = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteEmployeeProfilePhoto',
      apiUrl: '${baseUrl}employee-profile-photo/delete/${corpId}/${empCode}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'emp_code': empCode,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class UpdateEmployeeProfilePhotoCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empCode = '',
    FFUploadedFile? photo,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'UpdateEmployeeProfilePhoto',
      apiUrl: '${baseUrl}employee-profile-photo/update/{corp_id}/{emp_code}',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'emp_code': empCode,
        'photo': photo,
      },
      bodyType: BodyType.MULTIPART,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FetchPayGroupConfigurationGroupNameCall {
  Future<ApiCallResponse> call({
    String? empCode = '',
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchPayGroupConfigurationGroupName',
      apiUrl:
          '${baseUrl}paygroup-configuration/groupnames/by-employment-details/${corpId}/${empCode}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'EmpCode': empCode,
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  List<String>? data(dynamic response) => (getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class FetchEmployeeGrossCall {
  Future<ApiCallResponse> call({
    String? groupName = '',
    String? basicSalary = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchEmployeeGross',
      apiUrl:
          '${baseUrl}paygroup-configuration/gross/${groupName}/${basicSalary}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'groupName': groupName,
        'basicSalary': basicSalary,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? groupName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.groupName''',
      ));
  int? basicSalary(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.basicSalary''',
      ));
  List? components(dynamic response) => getJsonField(
        response,
        r'''$.data.components''',
        true,
      ) as List?;
  List<String>? componentsComponentName(dynamic response) => (getJsonField(
        response,
        r'''$.data.components[:].componentName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? componentsPaymentNature(dynamic response) => (getJsonField(
        response,
        r'''$.data.components[:].paymentNature''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? componentsFormula(dynamic response) => (getJsonField(
        response,
        r'''$.data.components[:].formula''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? componentsCalculatedValue(dynamic response) => (getJsonField(
        response,
        r'''$.data.components[:].calculatedValue''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  int? totalGross(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.totalGross''',
      ));
}

class FetchOtherBenefitsAllowancesCall {
  Future<ApiCallResponse> call({
    String? groupName = '',
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchOtherBenefitsAllowances',
      apiUrl:
          '${baseUrl}paygroup-configuration/other-benefits-allowances/${groupName}/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'groupName': groupName,
        'corpId': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? groupName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.groupName''',
      ));
  String? corpId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corpId''',
      ));
  List? dataotherBenefitsAllowances(dynamic response) => getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances''',
        true,
      ) as List?;
  List<String>? dataotherBenefitsAllowancescomponentName(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].componentName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? dataotherBenefitsAllowancespayType(dynamic response) => getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].payType''',
        true,
      ) as List?;
  List? dataotherBenefitsAllowancespaymentNature(dynamic response) =>
      getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].paymentNature''',
        true,
      ) as List?;
  List? dataotherBenefitsAllowancesisPartOfCtcYn(dynamic response) =>
      getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].isPartOfCtcYn''',
        true,
      ) as List?;
  List? dataotherBenefitsAllowancescomponentDescription(dynamic response) =>
      getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].componentDescription''',
        true,
      ) as List?;
  List<int>? dataotherBenefitsAllowancescalculatedValue(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].calculatedValue''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
}

class FetchSalaryDeductionsCall {
  Future<ApiCallResponse> call({
    String? groupName = '',
    String? basicSalary = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchSalaryDeductions',
      apiUrl:
          '${baseUrl}paygroup-configuration/deductions/${groupName}/${basicSalary}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'groupName': groupName,
        'basicSalary': basicSalary,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? groupName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.groupName''',
      ));
  int? basicSalary(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.basicSalary''',
      ));
  List? deductions(dynamic response) => getJsonField(
        response,
        r'''$.data.deductions''',
        true,
      ) as List?;
  String? deductionsComponentName(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.deductions[:].componentName''',
      ));
  String? deductionsPaymentNature(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.deductions[:].paymentNature''',
      ));
  String? deductionsFormula(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.deductions[:].formula''',
      ));
  int? deductionsCalculatedValue(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.deductions[:].calculatedValue''',
      ));
  int? totalDeductions(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.totalDeductions''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class AddUpdateEmployeeSalaryStructureCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? puid = '',
    String? empCode = '',
    String? companyName = '',
    String? salaryRevisionMonth = '',
    String? arrearWithEffectFrom = '',
    String? payGroup = '',
    String? ctc = '',
    String? ctcYearly = '',
    String? monthlyBasic = '',
    String? leaveEnchashOnGross = '',
    String? performanceBonus = '',
    String? grossList = '',
    String? otherAlowances = '',
    String? otherBenifits = '',
    String? recurringDeductions = '',
    String? aplb = '',
    String? year = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpId": "${escapeStringForJson(corpId)}",
  "puid": "${escapeStringForJson(puid)}",
  "empCode": "${escapeStringForJson(empCode)}",
  "companyName": "${escapeStringForJson(companyName)}",
  "salaryRevisionMonth": "${escapeStringForJson(salaryRevisionMonth)}",
  "arrearWithEffectFrom": "${escapeStringForJson(arrearWithEffectFrom)}",
  "payGroup": "${escapeStringForJson(payGroup)}",
  "ctc": "${escapeStringForJson(ctc)}",
  "ctcYearly": "${escapeStringForJson(ctcYearly)}",
  "monthlyBasic": "${escapeStringForJson(monthlyBasic)}",
  "leaveEnchashOnGross": "${escapeStringForJson(leaveEnchashOnGross)}",
  "performanceBonus": "${escapeStringForJson(performanceBonus)}",
  "grossList": "${escapeStringForJson(grossList)}",
  "otherAlowances": "${escapeStringForJson(otherAlowances)}",
  "otherBenifits": "${escapeStringForJson(otherBenifits)}",
  "recurringDeductions": "${escapeStringForJson(recurringDeductions)}",
  "aplb": "${escapeStringForJson(aplb)}",
  "year": "${escapeStringForJson(year)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddUpdateEmployeeSalaryStructure',
      apiUrl: '${baseUrl}employee-salary-structure/add-or-update',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class FetchEmployeeSalaryStructureCall {
  Future<ApiCallResponse> call({
    String? empCode = '',
    String? companyName = '',
    String? corpId = '',
    String? year = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchEmployeeSalaryStructure',
      apiUrl:
          '${baseUrl}employee-salary-structure/${empCode}/${companyName}/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'empCode': empCode,
        'companyName': companyName,
        'corpId': corpId,
        'year': year,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.id''',
      ));
  String? corpId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corpId''',
      ));
  String? puid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.puid''',
      ));
  String? empCode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.empCode''',
      ));
  String? companyName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.companyName''',
      ));
  String? salaryRevisionMonth(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.salaryRevisionMonth''',
      ));
  String? arrearWithEffectFrom(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.arrearWithEffectFrom''',
      ));
  String? payGroup(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.payGroup''',
      ));
  String? ctc(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.ctc''',
      ));
  String? ctcYearly(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.ctcYearly''',
      ));
  String? monthlyBasic(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.monthlyBasic''',
      ));
  String? leaveEnchashOnGross(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.leaveEnchashOnGross''',
      ));
  String? performanceBonus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.performanceBonus''',
      ));
  List? grossList(dynamic response) => getJsonField(
        response,
        r'''$.data.grossList''',
        true,
      ) as List?;
  List<String>? grossListcomponentName(dynamic response) => (getJsonField(
        response,
        r'''$.data.grossList[:].componentName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? grossListpaymentNature(dynamic response) => (getJsonField(
        response,
        r'''$.data.grossList[:].paymentNature''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? grossListformula(dynamic response) => (getJsonField(
        response,
        r'''$.data.grossList[:].formula''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? grossListcalculatedValue(dynamic response) => (getJsonField(
        response,
        r'''$.data.grossList[:].calculatedValue''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  String? otherAlowances(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.otherAlowances''',
      ));
  List? otherBenifits(dynamic response) => getJsonField(
        response,
        r'''$.data.otherBenifits''',
        true,
      ) as List?;
  List<String>? otherBenifitscomponentName(dynamic response) => (getJsonField(
        response,
        r'''$.data.otherBenifits[:].componentName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? otherBenifitspayType(dynamic response) => (getJsonField(
        response,
        r'''$.data.otherBenifits[:].payType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? otherBenifitspaymentNature(dynamic response) => (getJsonField(
        response,
        r'''$.data.otherBenifits[:].paymentNature''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? otherBenifitsisPartOfCtcYn(dynamic response) => (getJsonField(
        response,
        r'''$.data.otherBenifits[:].isPartOfCtcYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List? otherBenifitscomponentDescription(dynamic response) => getJsonField(
        response,
        r'''$.data.otherBenifits[:].componentDescription''',
        true,
      ) as List?;
  List<int>? otherBenifitscalculatedValue(dynamic response) => (getJsonField(
        response,
        r'''$.data.otherBenifits[:].calculatedValue''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List? recurringDeductions(dynamic response) => getJsonField(
        response,
        r'''$.data.recurringDeductions''',
        true,
      ) as List?;
  String? recurringDeductionscomponentName(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.recurringDeductions[:].componentName''',
      ));
  String? recurringDeductionspaymentNature(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.recurringDeductions[:].paymentNature''',
      ));
  String? recurringDeductionsformula(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.recurringDeductions[:].formula''',
      ));
  int? recurringDeductionscalculatedValue(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.recurringDeductions[:].calculatedValue''',
      ));
  int? monthlyGross(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.monthlyGross''',
      ));
  int? annualGross(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.annualGross''',
      ));
  int? monthlyDeduction(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.monthlyDeduction''',
      ));
  int? annualDeduction(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.annualDeduction''',
      ));
  int? monthlyAllowance(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.monthlyAllowance''',
      ));
  int? annualAllowance(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.annualAllowance''',
      ));
  int? monthlyNetSalary(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.monthlyNetSalary''',
      ));
  int? annualNetSalary(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.annualNetSalary''',
      ));
}

class FetchCompanyNameCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchCompanyName',
      apiUrl: '${baseUrl}company/name/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.corp_id''',
      ));
  List<String>? data(dynamic response) => (getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class UpdateUserProfileCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? emailId = '',
    String? username = '',
    String? password = '',
    String? empcode = '',
    String? companyName = '',
    int? activeYn,
    int? adminYn,
    int? supervisorYn,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "username": "${escapeStringForJson(username)}",
  "empcode": "${escapeStringForJson(empcode)}",
  "company_name": "${escapeStringForJson(companyName)}",
  "active_yn": ${activeYn},
  "admin_yn": ${adminYn},
  "supervisor_yn": ${supervisorYn}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateUserProfile',
      apiUrl: '${baseUrl}users/update/${corpId}/${emailId}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class CheckAttendanceEligibiltyCriteriaCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? emailId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'CheckAttendanceEligibiltyCriteria',
      apiUrl: '${baseUrl}user/check-details/${corpId}/${emailId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'email_id': emailId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class AttendanceCheckCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? corpId = '',
    String? userName = '',
    String? empCode = '',
    String? companyName = '',
    String? time = '',
    String? lat = '',
    String? long = '',
    String? address = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "puid": "${escapeStringForJson(puid)}",
  "corpId": "${escapeStringForJson(corpId)}",
  "userName": "${escapeStringForJson(userName)}",
  "empCode": "${escapeStringForJson(empCode)}",
  "companyName": "${escapeStringForJson(companyName)}",
  "time": "${escapeStringForJson(time)}",
  "Lat": "${escapeStringForJson(lat)}",
  "Long": "${escapeStringForJson(long)}",
  "Address": "${escapeStringForJson(address)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AttendanceCheck',
      apiUrl: '${baseUrl}attendance/check',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? puid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.puid''',
      ));
  String? corpId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corpId''',
      ));
  String? userName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.userName''',
      ));
  String? empCode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.empCode''',
      ));
  String? companyName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.companyName''',
      ));
  String? checkIn(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.checkIn''',
      ));
  String? lat(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.Lat''',
      ));
  String? long(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.Long''',
      ));
  String? address(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.Address''',
      ));
  String? dataStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.status''',
      ));
  String? attendanceStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.attendanceStatus''',
      ));
  String? date(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.date''',
      ));
  String? checkOut(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.checkOut''',
      ));
  String? totalHrsForTheDay(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.totalHrsForTheDay''',
      ));
}

class FetchTodayAttendanceCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? userName = '',
    String? empCode = '',
    String? companyName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchTodayAttendance',
      apiUrl:
          '${baseUrl}attendance/today/${corpId}/${userName}/${empCode}/${companyName}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
        'userName': userName,
        'empCode': empCode,
        'companyName': companyName,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.id''',
      ));
  String? puid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.puid''',
      ));
  String? corpId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corpId''',
      ));
  String? userName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.userName''',
      ));
  String? empCode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.empCode''',
      ));
  String? companyName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.companyName''',
      ));
  String? checkIn(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.checkIn''',
      ));
  String? lat(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.Lat''',
      ));
  String? long(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.Long''',
      ));
  String? address(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.Address''',
      ));
  String? dataStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.status''',
      ));
  String? date(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.date''',
      ));
  String? attendanceStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.attendanceStatus''',
      ));
  String? checkOut(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.checkOut''',
      ));
  String? totalHrsForTheDay(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.totalHrsForTheDay''',
      ));
}

class FetchTodayBirthdaysCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? empCode = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchTodayBirthdays',
      apiUrl: '${baseUrl}birthdays/today',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'company_name': companyName,
        'empcode': empCode,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  String? todayDate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.today_date''',
      ));
  int? totalBirthdays(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.total_birthdays''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
}

class FetchLeaveSummaryCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? empCode = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchLeaveSummary',
      apiUrl: '${baseUrl}employee/leave-summary',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'company_name': companyName,
        'empcode': empCode,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  String? currentMonth(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.current_month''',
      ));
  int? leaveBalanceTotalEntitlement(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.leave_balance.total_entitlement''',
      ));
  int? leaveBalanceTotalUsed(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.leave_balance.total_used''',
      ));
  int? leaveBalanceTotalBalance(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.leave_balance.total_balance''',
      ));
  int? sickLeaveTotalEntitlement(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.sick_leave.total_entitlement''',
      ));
  int? sickLeaveTotalUsed(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.sick_leave.total_used''',
      ));
  int? sickLeaveTotalBalance(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.sick_leave.total_balance''',
      ));
  int? currentMonthPresentDays(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.current_month_attendance.total_present_days''',
      ));
  int? currentMonthAbsentDays(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.current_month_attendance.total_absent_days''',
      ));
}

class CheckIfAttendanceExistsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empCode = '',
    String? companyName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'CheckIfAttendanceExists',
      apiUrl:
          '${baseUrl}attendance/check-exists/${corpId}/${empCode}/${companyName}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
        'empCode': empCode,
        'companyName': companyName,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? puid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.puid''',
      ));
  String? corpId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corpId''',
      ));
  String? userName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.userName''',
      ));
  String? empCode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.empCode''',
      ));
  String? companyName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.companyName''',
      ));
  String? checkIn(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.checkIn''',
      ));
  String? lat(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.Lat''',
      ));
  String? long(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.Long''',
      ));
  String? address(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.Address''',
      ));
  String? dataSteaus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.status''',
      ));
  String? attendanceStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.attendanceStatus''',
      ));
  String? date(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.date''',
      ));
}

class FetchAllEmployeesAttendanceHistoryCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? filter = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchAllEmployeesAttendanceHistory',
      apiUrl: '${baseUrl}attendance/history/${corpId}/${filter}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
        'filter': filter,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? corpId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corpId''',
      ));
  String? filter(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.filter''',
      ));
  dynamic? dateRanges(dynamic response) => getJsonField(
        response,
        r'''$.data.dateRanges''',
      );
  dynamic? currentWeek(dynamic response) => getJsonField(
        response,
        r'''$.data.dateRanges.currentWeek''',
      );
  String? currentWeekstart(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.dateRanges.currentWeek.start''',
      ));
  String? currentWeekEnd(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.dateRanges.currentWeek.end''',
      ));
  dynamic? last5Days(dynamic response) => getJsonField(
        response,
        r'''$.data.dateRanges.last5Days''',
      );
  String? last5DaysStart(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.dateRanges.last5Days.start''',
      ));
  String? last5DaysEnd(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.dateRanges.last5Days.end''',
      ));
  dynamic? statistics(dynamic response) => getJsonField(
        response,
        r'''$.data.statistics''',
      );
  int? statisticstotalRecords(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.statistics.totalRecords''',
      ));
  dynamic? filterOptions(dynamic response) => getJsonField(
        response,
        r'''$.data.filterOptions''',
      );
  List<String>? filterOptionsavailableCompanies(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.filterOptions.availableCompanies''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? filterOptionscurrentFilter(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.filterOptions.currentFilter''',
      ));
  dynamic? dateRangeslast15Days(dynamic response) => getJsonField(
        response,
        r'''$.data.dateRanges.last15Days''',
      );
  String? dateRangeslast15Daysstart(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.dateRanges.last15Days.start''',
      ));
  String? dateRangeslast15Daysend(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.dateRanges.last15Days.end''',
      ));
  List? employees(dynamic response) => getJsonField(
        response,
        r'''$.data.employees''',
        true,
      ) as List?;
  List<String>? employeespuid(dynamic response) => (getJsonField(
        response,
        r'''$.data.employees[:].puid''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeescorpId(dynamic response) => (getJsonField(
        response,
        r'''$.data.employees[:].corpId''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesuserName(dynamic response) => (getJsonField(
        response,
        r'''$.data.employees[:].userName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesempCode(dynamic response) => (getJsonField(
        response,
        r'''$.data.employees[:].empCode''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeescompanyName(dynamic response) => (getJsonField(
        response,
        r'''$.data.employees[:].companyName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? employeesattendance(dynamic response) => getJsonField(
        response,
        r'''$.data.employees[:].attendance''',
        true,
      ) as List?;
  List? employeesattendancelast5Days(dynamic response) => getJsonField(
        response,
        r'''$.data.employees[:].attendance.last5Days''',
        true,
      ) as List?;
  List<String>? employeesattendancelast5DayscheckIn(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last5Days[:].checkIn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancelast5DayscheckOut(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last5Days[:].checkOut''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancelast5DaysLat(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last5Days[:].Lat''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancelast5DaysLong(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last5Days[:].Long''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancelast5DaysAddress(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last5Days[:].Address''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancelast5DaystotalHrsForTheDay(
          dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last5Days[:].totalHrsForTheDay''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancelast5Daysstatus(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last5Days[:].status''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancelast5DaysattendanceStatus(
          dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last5Days[:].attendanceStatus''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancelast5Daysdate(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last5Days[:].date''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancelast5Dayscreatedat(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last5Days[:].created_at''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancelast5Daysupdatedat(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last5Days[:].updated_at''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? employeesattendancecurrentWeek(dynamic response) => getJsonField(
        response,
        r'''$.data.employees[:].attendance.currentWeek''',
        true,
      ) as List?;
  List<String>? employeesattendancecurrentWeekcheckIn(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.currentWeek[:].checkIn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? employeesattendancecurrentWeekcheckOut(dynamic response) =>
      getJsonField(
        response,
        r'''$.data.employees[:].attendance.currentWeek[:].checkOut''',
        true,
      ) as List?;
  List<String>? employeesattendancecurrentWeekLat(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.currentWeek[:].Lat''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? attendancecurrentWeekLong(dynamic response) => (getJsonField(
        response,
        r'''$.data.employees[:].attendance.currentWeek[:].Long''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancecurrentWeekAddress(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.currentWeek[:].Address''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? employeesattendancecurrentWeektotalHrsForTheDay(dynamic response) =>
      getJsonField(
        response,
        r'''$.data.employees[:].attendance.currentWeek[:].totalHrsForTheDay''',
        true,
      ) as List?;
  List<String>? employeesattendancecurrentWeekstatus(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.currentWeek[:].status''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancecurrentWeekattendanceStatus(
          dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.currentWeek[:].attendanceStatus''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancecurrentWeekdate(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.currentWeek[:].date''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancecurrentWeekcreatedat(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.currentWeek[:].created_at''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancecurrentWeekupdatedat(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.currentWeek[:].updated_at''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? employeesattendancelast15Days(dynamic response) => getJsonField(
        response,
        r'''$.data.employees[:].attendance.last15Days''',
        true,
      ) as List?;
  List<String>? employeesattendancelast15DayscheckIn(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last15Days[:].checkIn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancelast15DayscheckOut(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last15Days[:].checkOut''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancelast15DaysLat(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last15Days[:].Lat''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancelast15DaysLong(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last15Days[:].Long''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancelast15DaysAddress(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last15Days[:].Address''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancelast15DaystotalHrsForTheDay(
          dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last15Days[:].totalHrsForTheDay''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancelast15Daysstatus(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last15Days[:].status''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancelast15DaysattendanceStatus(
          dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last15Days[:].attendanceStatus''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancelast15Daysdate(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last15Days[:].date''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancelast15Dayscreatedat(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last15Days[:].created_at''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancelast15Daysupdatedat(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last15Days[:].updated_at''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? employeesstatistics(dynamic response) => getJsonField(
        response,
        r'''$.data.employees[:].statistics''',
        true,
      ) as List?;
  List<int>? employeesstatisticslast5DaysCount(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].statistics.last5DaysCount''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? employeesstatisticscurrentWeekCount(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].statistics.currentWeekCount''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? employeesstatisticslast15DaysCount(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].statistics.last15DaysCount''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  int? statisticstotalEmployees(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.statistics.totalEmployees''',
      ));
  int? statisticslast5DaysTotal(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.statistics.last5DaysTotal''',
      ));
  int? statisticscurrentWeekTotal(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.statistics.currentWeekTotal''',
      ));
  int? statisticslast15DaysTotal(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.statistics.last15DaysTotal''',
      ));
  List<String>? employeesattendancelast5DaysdayName(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last5Days[:].dayName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancelast5DaysdateName(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last5Days[:].dateName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancecurrentWeekdayName(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.currentWeek[:].dayName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancecurrentWeekdateName(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.currentWeek[:].dateName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancelast15DaysdayName(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last15Days[:].dayName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? employeesattendancelast15DaysdateName(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.employees[:].attendance.last15Days[:].dateName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class FetchIndividualEmployeeAttendanceCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? userName = '',
    String? empCode = '',
    String? companyName = '',
    int? month,
    int? year,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpId": "${escapeStringForJson(corpId)}",
  "userName": "${escapeStringForJson(userName)}",
  "empCode": "${escapeStringForJson(empCode)}",
  "companyName": "${escapeStringForJson(companyName)}",
  "month": ${month},
  "year": ${year}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'FetchIndividualEmployeeAttendance',
      apiUrl: '${baseUrl}attendance/monthly',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? corpId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corpId''',
      ));
  String? userName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.userName''',
      ));
  String? empCode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.empCode''',
      ));
  String? companyName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.companyName''',
      ));
  String? monthName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.monthName''',
      ));
  int? year(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.year''',
      ));
  int? month(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.month''',
      ));
  int? daysInMonth(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.daysInMonth''',
      ));
  List? attendance(dynamic response) => getJsonField(
        response,
        r'''$.data.attendance''',
        true,
      ) as List?;
  List? attendanceid(dynamic response) => getJsonField(
        response,
        r'''$.data.attendance[:].id''',
        true,
      ) as List?;
  List? attendancepuid(dynamic response) => getJsonField(
        response,
        r'''$.data.attendance[:].puid''',
        true,
      ) as List?;
  List? attendancecheckIn(dynamic response) => getJsonField(
        response,
        r'''$.data.attendance[:].checkIn''',
        true,
      ) as List?;
  List? attendancecheckOut(dynamic response) => getJsonField(
        response,
        r'''$.data.attendance[:].checkOut''',
        true,
      ) as List?;
  List<String>? attendancestatus(dynamic response) => (getJsonField(
        response,
        r'''$.data.attendance[:].status''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? attendanceattendanceStatus(dynamic response) => (getJsonField(
        response,
        r'''$.data.attendance[:].attendanceStatus''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? attendancetotalHrsForTheDay(dynamic response) => (getJsonField(
        response,
        r'''$.data.attendance[:].totalHrsForTheDay''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? attendancedayName(dynamic response) => (getJsonField(
        response,
        r'''$.data.attendance[:].dayName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? attendancedateOnly(dynamic response) => (getJsonField(
        response,
        r'''$.data.attendance[:].dateOnly''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? attendancefullDate(dynamic response) => (getJsonField(
        response,
        r'''$.data.attendance[:].fullDate''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? attendanceLat(dynamic response) => getJsonField(
        response,
        r'''$.data.attendance[:].Lat''',
        true,
      ) as List?;
  List? attendanceLong(dynamic response) => getJsonField(
        response,
        r'''$.data.attendance[:].Long''',
        true,
      ) as List?;
  List? attendanceAddress(dynamic response) => getJsonField(
        response,
        r'''$.data.attendance[:].Address''',
        true,
      ) as List?;
  dynamic? pagination(dynamic response) => getJsonField(
        response,
        r'''$.data.pagination''',
      );
  int? paginationprevMonth(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.pagination.prevMonth''',
      ));
  int? paginationprevYear(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.pagination.prevYear''',
      ));
  String? paginationprevMonthName(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.pagination.prevMonthName''',
      ));
  int? paginationnextMonth(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.pagination.nextMonth''',
      ));
  int? paginationnextYear(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.pagination.nextYear''',
      ));
  String? paginationnextMonthName(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.pagination.nextMonthName''',
      ));
}

class GetCurrentMonthYearCall {
  Future<ApiCallResponse> call({
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'GetCurrentMonthYear',
      apiUrl: '${baseUrl}attendance/current-month-year',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  int? month(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.month''',
      ));
  int? year(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.year''',
      ));
  String? monthName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.monthName''',
      ));
}

class AttendanceTodayHoursCall {
  Future<ApiCallResponse> call({
    String? empCode = '',
    String? corpId = '',
    String? companyName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'AttendanceTodayHours',
      apiUrl:
          '${baseUrl}attendance/today-hours/${empCode}/${corpId}/${companyName}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'empCode': empCode,
        'corpId': corpId,
        'companyName': companyName,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? empCode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.empCode''',
      ));
  String? corpId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corpId''',
      ));
  String? companyName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.companyName''',
      ));
  String? date(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.date''',
      ));
  String? currentTime(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.currentTime''',
      ));
  String? checkIn(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.checkIn''',
      ));
  String? checkOut(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.checkOut''',
      ));
  String? totalHours(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.totalHours''',
      ));
  String? datastatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.status''',
      ));
  String? attendanceStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.attendanceStatus''',
      ));
}

class FetchCompleteSalaryStructureCall {
  Future<ApiCallResponse> call({
    String? groupName = '',
    String? corpId = '',
    String? basicSalary = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchCompleteSalaryStructure',
      apiUrl:
          '${baseUrl}paygroup/complete/${groupName}/${corpId}/${basicSalary}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'groupName': groupName,
        'corpId': corpId,
        'basicSalary': basicSalary,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? dataGroupName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.groupName''',
      ));
  String? corpId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corpId''',
      ));
  int? basicSalary(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.basicSalary''',
      ));
  List? gross(dynamic response) => getJsonField(
        response,
        r'''$.data.gross''',
        true,
      ) as List?;
  List<String>? grossComponentName(dynamic response) => (getJsonField(
        response,
        r'''$.data.gross[:].componentName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? grossPayType(dynamic response) => (getJsonField(
        response,
        r'''$.data.gross[:].payType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? grossPaymentNature(dynamic response) => (getJsonField(
        response,
        r'''$.data.gross[:].paymentNature''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? grossFormula(dynamic response) => (getJsonField(
        response,
        r'''$.data.gross[:].formula''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? grossCalculatedValue(dynamic response) => (getJsonField(
        response,
        r'''$.data.gross[:].calculatedValue''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? grossAnnualCalculatedValue(dynamic response) => (getJsonField(
        response,
        r'''$.data.gross[:].annualCalculatedValue''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List? deductions(dynamic response) => getJsonField(
        response,
        r'''$.data.deductions''',
        true,
      ) as List?;
  List<String>? deductionsComponentName(dynamic response) => (getJsonField(
        response,
        r'''$.data.deductions[:].componentName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? deductionsPayType(dynamic response) => (getJsonField(
        response,
        r'''$.data.deductions[:].payType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? deductionspaymentNature(dynamic response) => (getJsonField(
        response,
        r'''$.data.deductions[:].paymentNature''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? deductionsformula(dynamic response) => (getJsonField(
        response,
        r'''$.data.deductions[:].formula''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? deductionscalculatedValue(dynamic response) => (getJsonField(
        response,
        r'''$.data.deductions[:].calculatedValue''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? deductionsannualCalculatedValue(dynamic response) => (getJsonField(
        response,
        r'''$.data.deductions[:].annualCalculatedValue''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List? otherBenefitsAllowances(dynamic response) => getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances''',
        true,
      ) as List?;
  List<String>? otherBenefitsAllowancesComponentName(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].componentName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? otherBenefitsAllowancespayType(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].payType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? otherBenefitsAllowancespaymentNature(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].paymentNature''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? otherBenefitsAllowancesisPartOfCtcYn(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].isPartOfCtcYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? otherBenefitsAllowancesformula(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].formula''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? otherBenefitsAllowancescalculatedValue(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].calculatedValue''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? otherBenefitsAllowancesannualCalculatedValue(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].annualCalculatedValue''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  dynamic? summary(dynamic response) => getJsonField(
        response,
        r'''$.data.summary''',
      );
  dynamic? summarytotalGross(dynamic response) => getJsonField(
        response,
        r'''$.data.summary.totalGross''',
      );
  int? summarytotalGrossmonthly(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.summary.totalGross.monthly''',
      ));
  int? summarytotalGrossannual(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.summary.totalGross.annual''',
      ));
  dynamic? summarytotalDeductions(dynamic response) => getJsonField(
        response,
        r'''$.data.summary.totalDeductions''',
      );
  int? summarytotalDeductionsmonthly(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.summary.totalDeductions.monthly''',
      ));
  int? summarytotalDeductionsannual(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.summary.totalDeductions.annual''',
      ));
  dynamic? summarytotalBenefits(dynamic response) => getJsonField(
        response,
        r'''$.data.summary.totalBenefits''',
      );
  int? summarytotalBenefitsmonthly(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.summary.totalBenefits.monthly''',
      ));
  int? summarytotalBenefitsannual(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.summary.totalBenefits.annual''',
      ));
  dynamic? summarynetSalary(dynamic response) => getJsonField(
        response,
        r'''$.data.summary.netSalary''',
      );
  int? summarynetSalarymonthly(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.summary.netSalary.monthly''',
      ));
  int? summarynetSalaryannual(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.summary.netSalary.annual''',
      ));
  dynamic? summarytotalCTC(dynamic response) => getJsonField(
        response,
        r'''$.data.summary.totalCTC''',
      );
  int? summarytotalCTCmonthly(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.summary.totalCTC.monthly''',
      ));
  int? summarytotalCTCannual(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.summary.totalCTC.annual''',
      ));
}

class FetchCompleteImprovedSalaryStructureCall {
  Future<ApiCallResponse> call({
    String? groupName = '',
    String? corpId = '',
    String? basicSalary = '',
    String? ctc = '',
    String? empCode = '',
    String? companyName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchCompleteImprovedSalaryStructure',
      apiUrl:
          '${baseUrl}paygroup/complete-improved/${groupName}/${corpId}/${basicSalary}/${ctc}/${empCode}/${companyName}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'groupName': groupName,
        'corpId': corpId,
        'basicSalary': basicSalary,
        'ctc': ctc,
        'empCode': empCode,
        'companyName': companyName,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? dataGroupName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.groupName''',
      ));
  String? corpId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corpId''',
      ));
  int? basicSalary(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.basicSalary''',
      ));
  List? gross(dynamic response) => getJsonField(
        response,
        r'''$.data.gross''',
        true,
      ) as List?;
  List<String>? grossComponentName(dynamic response) => (getJsonField(
        response,
        r'''$.data.gross[:].componentName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? grossPayType(dynamic response) => (getJsonField(
        response,
        r'''$.data.gross[:].payType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? grossPaymentNature(dynamic response) => (getJsonField(
        response,
        r'''$.data.gross[:].paymentNature''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? grossFormula(dynamic response) => (getJsonField(
        response,
        r'''$.data.gross[:].formula''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? grossCalculatedValue(dynamic response) => (getJsonField(
        response,
        r'''$.data.gross[:].calculatedValue''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? grossAnnualCalculatedValue(dynamic response) => (getJsonField(
        response,
        r'''$.data.gross[:].annualCalculatedValue''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List? deductions(dynamic response) => getJsonField(
        response,
        r'''$.data.deductions''',
        true,
      ) as List?;
  List<String>? deductionsComponentName(dynamic response) => (getJsonField(
        response,
        r'''$.data.deductions[:].componentName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? deductionsPayType(dynamic response) => (getJsonField(
        response,
        r'''$.data.deductions[:].payType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? deductionspaymentNature(dynamic response) => (getJsonField(
        response,
        r'''$.data.deductions[:].paymentNature''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? deductionsformula(dynamic response) => (getJsonField(
        response,
        r'''$.data.deductions[:].formula''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? deductionscalculatedValue(dynamic response) => (getJsonField(
        response,
        r'''$.data.deductions[:].calculatedValue''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? deductionsannualCalculatedValue(dynamic response) => (getJsonField(
        response,
        r'''$.data.deductions[:].annualCalculatedValue''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List? otherBenefitsAllowances(dynamic response) => getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances''',
        true,
      ) as List?;
  List<String>? otherBenefitsAllowancesComponentName(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].componentName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? otherBenefitsAllowancespayType(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].payType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? otherBenefitsAllowancespaymentNature(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].paymentNature''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? otherBenefitsAllowancesisPartOfCtcYn(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].isPartOfCtcYn''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? otherBenefitsAllowancesformula(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].formula''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? otherBenefitsAllowancescalculatedValue(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].calculatedValue''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? otherBenefitsAllowancesannualCalculatedValue(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].annualCalculatedValue''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  dynamic? summary(dynamic response) => getJsonField(
        response,
        r'''$.data.summary''',
      );
  dynamic? summarytotalGross(dynamic response) => getJsonField(
        response,
        r'''$.data.summary.totalGross''',
      );
  int? summarytotalGrossmonthly(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.summary.totalGross.monthly''',
      ));
  int? summarytotalGrossannual(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.summary.totalGross.annual''',
      ));
  dynamic? summarytotalDeductions(dynamic response) => getJsonField(
        response,
        r'''$.data.summary.totalDeductions''',
      );
  int? summarytotalDeductionsmonthly(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.summary.totalDeductions.monthly''',
      ));
  int? summarytotalDeductionsannual(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.summary.totalDeductions.annual''',
      ));
  dynamic? summarytotalBenefits(dynamic response) => getJsonField(
        response,
        r'''$.data.summary.totalBenefits''',
      );
  int? summarytotalBenefitsmonthly(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.summary.totalBenefits.monthly''',
      ));
  int? summarytotalBenefitsannual(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.summary.totalBenefits.annual''',
      ));
  dynamic? summarynetSalary(dynamic response) => getJsonField(
        response,
        r'''$.data.summary.netSalary''',
      );
  int? summarynetSalarymonthly(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.summary.netSalary.monthly''',
      ));
  int? summarynetSalaryannual(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.summary.netSalary.annual''',
      ));
  dynamic? summarytotalCTC(dynamic response) => getJsonField(
        response,
        r'''$.data.summary.totalCTC''',
      );
  int? summarytotalCTCmonthly(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.summary.totalCTC.monthly''',
      ));
  int? summarytotalCTCannual(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.summary.totalCTC.annual''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class AddUpdateHolidayListCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? puid = '',
    String? companyNames = '',
    String? country = '',
    String? state = '',
    String? city = '',
    String? holidayName = '',
    String? holidayDate = '',
    String? year = '',
    String? holidayType = '',
    String? recurringType = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpId": "${escapeStringForJson(corpId)}",
  "puid": "${escapeStringForJson(puid)}",
  "companyNames": "${escapeStringForJson(companyNames)}",
  "country": "${escapeStringForJson(country)}",
  "state": "${escapeStringForJson(state)}",
  "city": "${escapeStringForJson(city)}",
  "holidayName": "${escapeStringForJson(holidayName)}",
  "holidayDate": "${escapeStringForJson(holidayDate)}",
  "year": "${escapeStringForJson(year)}",
  "holidayType": "${escapeStringForJson(holidayType)}",
  "recurringType": "${escapeStringForJson(recurringType)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddUpdateHolidayList',
      apiUrl: '${baseUrl}holiday-list',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? corpId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corpId''',
      ));
  String? puid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.puid''',
      ));
  String? companyNames(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.companyNames''',
      ));
  String? city(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.city''',
      ));
  String? state(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.state''',
      ));
  String? country(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.country''',
      ));
  String? holidayName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.holidayName''',
      ));
  String? holidayDate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.holidayDate''',
      ));
  String? year(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.year''',
      ));
  String? holidayType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.holidayType''',
      ));
  String? recurringType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.recurringType''',
      ));
  String? holidayDateFormatted(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.holidayDateFormatted''',
      ));
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.id''',
      ));
}

class FetchAllHolidayListByCorpIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchAllHolidayListByCorpId',
      apiUrl: '${baseUrl}holiday-list/corp/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? dataYear(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].year''',
      ));
  int? dataTotalHolidays(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].totalHolidays''',
      ));
  int? dataTotaoCompanies(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].totalCompanies''',
      ));
  List? dataCompanies(dynamic response) => getJsonField(
        response,
        r'''$.data[:].companies''',
        true,
      ) as List?;
  List<String>? dataCompaniesCompanyName(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].companies[:].companyName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? dataCompaniesYear(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].companies[:].year''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? dataCompaniesTotalHolidays(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].companies[:].totalHolidays''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? dataCompaniesCreatedAt(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].companies[:].createdAt''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? dataCompaniesHolidays(dynamic response) => getJsonField(
        response,
        r'''$.data[:].companies[:].holidays''',
        true,
      ) as List?;
  List<int>? dataCompaniesHolidaysId(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].companies[:].holidays[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? dataCompaniesHolidaysCorpId(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].companies[:].holidays[:].corpId''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataCompaniesHolidaysPuid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].companies[:].holidays[:].puid''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataCompaniesHolidaysCompanyNames(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].companies[:].holidays[:].companyNames''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataCompaniesHolidaysCountry(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].companies[:].holidays[:].country''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataCompaniesHolidaysState(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].companies[:].holidays[:].state''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataCompaniesHolidaysCity(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].companies[:].holidays[:].city''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataCompaniesHolidaysHolidayName(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].companies[:].holidays[:].holidayName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataCompaniesHolidaysHolidayDate(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].companies[:].holidays[:].holidayDate''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataCompaniesHolidaysYear(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].companies[:].holidays[:].year''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataCompaniesHolidaysHolidayType(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].companies[:].holidays[:].holidayType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataCompaniesHolidaysRecurringType(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].companies[:].holidays[:].recurringType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  int? totalYears(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.totalYears''',
      ));
  int? totalHolidays(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.totalHolidays''',
      ));
  List<String>? dataCompaniesHolidaysHolidayDateFormatted(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].companies[:].holidays[:].holidayDateFormatted''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class FetchHolidaysByCompanyAndYearCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyNames = '',
    String? year = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchHolidaysByCompanyAndYear',
      apiUrl:
          '${baseUrl}holiday-list/company/${corpId}/${companyNames}/${year}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
        'companyNames': companyNames,
        'year': year,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? datayear(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].year''',
      ));
  String? datacompanyName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].companyName''',
      ));
  int? datatotalHolidays(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data[:].totalHolidays''',
      ));
  String? datacreatedAt(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].createdAt''',
      ));
  List? dataholidays(dynamic response) => getJsonField(
        response,
        r'''$.data[:].holidays''',
        true,
      ) as List?;
  List<int>? dataholidaysid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].holidays[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? dataholidayscorpId(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].holidays[:].corpId''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataholidayspuid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].holidays[:].puid''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataholidayscompanyName(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].holidays[:].companyNames''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataholidayscountry(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].holidays[:].country''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataholidaysstate(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].holidays[:].state''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataholidayscity(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].holidays[:].city''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataholidaysholidayName(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].holidays[:].holidayName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataholidaysholidayDate(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].holidays[:].holidayDate''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataholidaysyear(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].holidays[:].year''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataholidaysholidayType(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].holidays[:].holidayType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataholidaysrecurringType(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].holidays[:].recurringType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataholidayscreatedat(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].holidays[:].created_at''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataholidaysupdatedat(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].holidays[:].updated_at''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataholidaysholidayDateFormatted(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data[:].holidays[:].holidayDateFormatted''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  int? totalYears(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.totalYears''',
      ));
  int? totalHolidays(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.totalHolidays''',
      ));
  dynamic? filters(dynamic response) => getJsonField(
        response,
        r'''$.filters''',
      );
  String? filterscorpId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.filters.corpId''',
      ));
  String? filterscompanyNames(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.filters.companyNames''',
      ));
  String? iltersyear(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.filters.year''',
      ));
}

class DeleteHolidayByPuidCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteHolidayByPuid',
      apiUrl: '${baseUrl}holiday-list/${puid}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'puid': puid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class FetchYearsCall {
  Future<ApiCallResponse> call({
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchYears',
      apiUrl: '${baseUrl}utility/years',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? dataYear(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].year''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<bool>? dataIsCurrentYear(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].isCurrentYear''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<bool>(x))
          .withoutNulls
          .toList();
  int? currentYear(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.currentYear''',
      ));
}

class PayrollSalaryInitiateCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? year = '',
    String? month = '',
    String? status = '',
    int? isShownToEmployeeYn,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpId": "${escapeStringForJson(corpId)}",
  "companyName": "${escapeStringForJson(companyName)}",
  "year": "${escapeStringForJson(year)}",
  "month": "${escapeStringForJson(month)}",
  "status": "${escapeStringForJson(status)}",
  "isShownToEmployeeYn": ${isShownToEmployeeYn}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'PayrollSalaryInitiate',
      apiUrl: '${baseUrl}employee-payroll/bulk-process',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  String? filter(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.filter''',
      ));
  int? totalstructures(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.total_structures''',
      ));
  int? processed(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.processed''',
      ));
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
  List? errors(dynamic response) => getJsonField(
        response,
        r'''$.errors''',
        true,
      ) as List?;
  bool? duplicateprevention(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.duplicate_prevention''',
      ));
}

class FetchPayrollEmployeeSpecificSalaryCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empCode = '',
    String? year = '',
    String? month = '',
    String? companyName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FetchPayrollEmployeeSpecificSalary',
      apiUrl:
          '${baseUrl}employee-payroll-salary/${corpId}/${empCode}/${year}/${month}/${companyName}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
        'empCode': empCode,
        'year': year,
        'month': month,
        'companyName': companyName,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? statusResponse(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? corpId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corpId''',
      ));
  String? empCode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.empCode''',
      ));
  String? companyName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.companyName''',
      ));
  String? year(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.year''',
      ));
  String? month(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.month''',
      ));
  List? gross(dynamic response) => getJsonField(
        response,
        r'''$.data.gross''',
        true,
      ) as List?;
  List<String>? grosscomponentName(dynamic response) => (getJsonField(
        response,
        r'''$.data.gross[:].componentName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? grosspayType(dynamic response) => (getJsonField(
        response,
        r'''$.data.gross[:].payType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? grosspaymentNature(dynamic response) => (getJsonField(
        response,
        r'''$.data.gross[:].paymentNature''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? grossformula(dynamic response) => (getJsonField(
        response,
        r'''$.data.gross[:].formula''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? grosscalculatedValue(dynamic response) => (getJsonField(
        response,
        r'''$.data.gross[:].calculatedValue''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? grossannualCalculatedValue(dynamic response) => (getJsonField(
        response,
        r'''$.data.gross[:].annualCalculatedValue''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List? deductions(dynamic response) => getJsonField(
        response,
        r'''$.data.deductions''',
        true,
      ) as List?;
  String? deductionscomponentName(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.deductions[:].componentName''',
      ));
  String? deductionspayType(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.deductions[:].payType''',
      ));
  String? deductionspaymentNature(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.deductions[:].paymentNature''',
      ));
  String? deductionsformula(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.deductions[:].formula''',
      ));
  int? deductionscalculatedValue(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.deductions[:].calculatedValue''',
      ));
  int? deductionsannualCalculatedValue(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.deductions[:].annualCalculatedValue''',
      ));
  List? otherBenefitsAllowances(dynamic response) => getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances''',
        true,
      ) as List?;
  List<String>? otherBenefitsAllowancescomponentName(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].componentName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? otherBenefitsAllowancespayType(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].payType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? otherBenefitsAllowancespaymentNature(dynamic response) => getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].paymentNature''',
        true,
      ) as List?;
  List? otherBenefitsAllowancesisPartOfCtcYn(dynamic response) => getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].isPartOfCtcYn''',
        true,
      ) as List?;
  List? otherBenefitsAllowancescomponentDescription(dynamic response) =>
      getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].componentDescription''',
        true,
      ) as List?;
  List<String>? otherBenefitsAllowancesformula(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].formula''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? otherBenefitsAllowancescalculatedValue(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].calculatedValue''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? otherBenefitsAllowancesannualCalculatedValue(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.otherBenefitsAllowances[:].annualCalculatedValue''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  dynamic? summary(dynamic response) => getJsonField(
        response,
        r'''$.data.summary''',
      );
  dynamic? summarytotalGross(dynamic response) => getJsonField(
        response,
        r'''$.data.summary.totalGross''',
      );
  int? summarytotalGrossmonthly(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.summary.totalGross.monthly''',
      ));
  int? summarytotalGrossannual(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.summary.totalGross.annual''',
      ));
  dynamic? summarytotalDeductions(dynamic response) => getJsonField(
        response,
        r'''$.data.summary.totalDeductions''',
      );
  int? summarytotalDeductionsmonthly(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.summary.totalDeductions.monthly''',
      ));
  int? summarytotalDeductionsannual(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.summary.totalDeductions.annual''',
      ));
  dynamic? summarytotalBenefits(dynamic response) => getJsonField(
        response,
        r'''$.data.summary.totalBenefits''',
      );
  int? summarytotalBenefitsmonthly(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.summary.totalBenefits.monthly''',
      ));
  int? summarytotalBenefitsannual(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.summary.totalBenefits.annual''',
      ));
  dynamic? summarynetSalary(dynamic response) => getJsonField(
        response,
        r'''$.data.summary.netSalary''',
      );
  int? summarynetSalarymonthly(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.data.summary.netSalary.monthly''',
      ));
  int? summarynetSalaryannual(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.summary.netSalary.annual''',
      ));
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.id''',
      ));
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.status''',
      ));
  int? isShownToEmployeeYn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.isShownToEmployeeYn''',
      ));
  String? createdat(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.created_at''',
      ));
  String? updatedat(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.updated_at''',
      ));
}

class CheckSalaryInitiationCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? year = '',
    String? month = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'CheckSalaryInitiation',
      apiUrl:
          '${baseUrl}payroll-salary-process/check-initiated/${corpId}/${companyName}/${year}/${month}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
        'companyName': companyName,
        'year': year,
        'month': month,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  bool? initiated(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.initiated''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  String? filter(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.filter''',
      ));
}

class ReleaseSalaryCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? year = '',
    String? month = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpId": "${escapeStringForJson(corpId)}",
  "companyName": "${escapeStringForJson(companyName)}", 
  "year": "${escapeStringForJson(year)}",
  "month": "${escapeStringForJson(month)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'ReleaseSalary',
      apiUrl: '${baseUrl}payroll-salary-process/release-salary',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  String? filter(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.filter''',
      ));
  dynamic? summary(dynamic response) => getJsonField(
        response,
        r'''$.summary''',
      );
  int? totalrecords(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.summary.total_records''',
      ));
  int? updatedtoreleased(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.summary.updated_to_released''',
      ));
  int? alreadyreleased(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.summary.already_released''',
      ));
  dynamic? previousStatusBreakdown(dynamic response) => getJsonField(
        response,
        r'''$.summary.previous_status_breakdown''',
      );
  int? previousStatusBreakdownCount(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.summary.previous_status_breakdown.Initiated''',
      ));
}

class ReleaseSalaryInitiatedOnlyCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? year = '',
    String? month = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpId": "${escapeStringForJson(corpId)}",
  "companyName": "${escapeStringForJson(companyName)}",
  "year": "${escapeStringForJson(year)}",
  "month": "${escapeStringForJson(month)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'ReleaseSalaryInitiatedOnly',
      apiUrl: '${baseUrl}payroll-salary-process/release-salary-initiated-only',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  String? filter(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.filter''',
      ));
  dynamic? summary(dynamic response) => getJsonField(
        response,
        r'''$.summary''',
      );
  int? totalrecords(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.summary.total_records''',
      ));
  int? initiatedrecordsupdated(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.summary.initiated_records_updated''',
      ));
  int? otherstatusrecords(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.summary.other_status_records''',
      ));
  dynamic? previousstatusbreakdown(dynamic response) => getJsonField(
        response,
        r'''$.summary.previous_status_breakdown''',
      );
  int? previousstatusbreakdownCount(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.summary.previous_status_breakdown.Initiated''',
      ));
  String? updatedfrom(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.summary.updated_from''',
      ));
  String? updatedto(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.summary.updated_to''',
      ));
}

class GenerateExcelCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? year = '',
    String? month = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'GenerateExcel',
      apiUrl: '${baseUrl}payroll-salary-process/export-excel',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
        'companyName': companyName,
        'year': year,
        'month': month,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GenerateExcelReleasedCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? year = '',
    String? month = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'GenerateExcelReleased',
      apiUrl: '${baseUrl}payroll/export-released-excel',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
        'companyName': companyName,
        'year': year,
        'month': month,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class PayrollSalaryAddUpdateCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empCode = '',
    String? companyName = '',
    String? year = '',
    String? month = '',
    String? grossList = '',
    String? otherAllowances = '',
    String? otherBenefits = '',
    String? recurringDeduction = '',
    String? status = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
    "corpId": "${escapeStringForJson(corpId)}",
    "empCode": "${escapeStringForJson(empCode)}",
    "companyName": "${escapeStringForJson(companyName)}",
    "year": "${escapeStringForJson(year)}",
    "month": "${escapeStringForJson(month)}",
    "grossList": "${escapeStringForJson(grossList)}",
    "otherAllowances": "${escapeStringForJson(otherAllowances)}",
    "otherBenefits": "${escapeStringForJson(otherBenefits)}",
    "recurringDeduction": "${escapeStringForJson(recurringDeduction)}",
    "status": "${escapeStringForJson(status)}",
    "isShownToEmployeeYn": 0
  }''';
    return ApiManager.instance.makeApiCall(
      callName: 'PayrollSalaryAddUpdate',
      apiUrl: '${baseUrl}employee-payroll-salary/add-or-update',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DownloadSalarySlipIndividualCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empCode = '',
    String? year = '',
    String? month = '',
    String? companyName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DownloadSalarySlipIndividual',
      apiUrl:
          '${baseUrl}salary-slip/download-pdf/${corpId}/${empCode}/${year}/${month}/${companyName}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
        'empCode': empCode,
        'year': year,
        'month': month,
        'companyName': companyName,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetEmpFullNameWithEmpCodeForSalaryCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corp_id": "${escapeStringForJson(corpId)}",
  "company_name": "${escapeStringForJson(companyName)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'GetEmpFullNameWithEmpCodeForSalary',
      apiUrl: '${baseUrl}userlogin/empcode-fullname',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<String>? empCode(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].empcode_with_hyphen''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? fullname(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].full_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? formattedFullName(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].formatted_display''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? companyname(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].company_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class GetEmployeePayrollStatusCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? year = '',
    String? month = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpId": "${escapeStringForJson(corpId)}",
  "companyName": "${escapeStringForJson(companyName)}",
  "year": "${escapeStringForJson(year)}",
  "month": "${escapeStringForJson(month)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'GetEmployeePayrollStatus',
      apiUrl: '${baseUrl}employee-payroll/employee-status',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? responseStatus(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  String? filter(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.filter''',
      ));
  dynamic? summary(dynamic response) => getJsonField(
        response,
        r'''$.summary''',
      );
  int? totalemployees(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.summary.total_employees''',
      ));
  dynamic? statusbreakdown(dynamic response) => getJsonField(
        response,
        r'''$.summary.status_breakdown''',
      );
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? dataSerialno(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].serial_no''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? dataEmpcode(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].empcode''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataEmpFullName(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].employee_full_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataDesignation(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].designation''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataDepartment(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].department''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataCurrentYear(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].current_year''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataCurrentMonth(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].current_month''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataStatusOfSalary(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].status''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataMobileNo(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].mobile_number''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataWrkEmail(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].work_email''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataPersonalEmail(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].personal_email''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class PayrollSalaryInitiateSelectedEmpCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? year = '',
    String? month = '',
    List<String>? empCodesList,
    String? status = '',
    int? isShownToEmployeeYn,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );
    final empCodes = _serializeList(empCodesList);

    final ffApiRequestBody = '''
{
  "corpId": "${escapeStringForJson(corpId)}",
  "companyName": "${escapeStringForJson(companyName)}",
  "year": "${escapeStringForJson(year)}",
  "month": "${escapeStringForJson(month)}",
  "empCodes": ${empCodes},
  "status": "${escapeStringForJson(status)}",
  "isShownToEmployeeYn": ${isShownToEmployeeYn}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'PayrollSalaryInitiateSelectedEmp',
      apiUrl: '${baseUrl}employee-payroll/initiate-selected',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? responseStatus(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  String? filter(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.filter''',
      ));
  dynamic? summary(dynamic response) => getJsonField(
        response,
        r'''$.summary''',
      );
  int? summaryRequestedemployees(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.summary.requested_employees''',
      ));
  int? summarySalarystructuresfound(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.summary.salary_structures_found''',
      ));
  int? summarySuccessfullyprocessed(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.summary.successfully_processed''',
      ));
  int? summaryEmployeesnotfound(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.summary.employees_not_found''',
      ));
  List<String>? processedEmployees(dynamic response) => (getJsonField(
        response,
        r'''$.processed_employees''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? skippedEmployees(dynamic response) => getJsonField(
        response,
        r'''$.skipped_employees''',
        true,
      ) as List?;
  String? skippedEmployeesReason(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.skipped_employees[:].reason''',
      ));
  int? summaryProcessingErrors(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.summary.processing_errors''',
      ));
  List? processingerrors(dynamic response) => getJsonField(
        response,
        r'''$.processing_errors''',
        true,
      ) as List?;
  List<String>? skippedEmployeesEmpCode(dynamic response) => (getJsonField(
        response,
        r'''$.skipped_employees[:].empCode''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class GetDetailedPayrollWithBranchesForAtAGlanceShowExcelMimicCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? year = '',
    String? month = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpId": "${escapeStringForJson(corpId)}",
  "companyName": "${escapeStringForJson(companyName)}",
  "year": "${escapeStringForJson(year)}",
  "month": "${escapeStringForJson(month)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'GetDetailedPayrollWithBranchesForAtAGlanceShowExcelMimic',
      apiUrl: '${baseUrl}employee-payroll/detailed-payroll-with-branches',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GenerateEmployeeSalaryRevisionCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? empCode = '',
    String? year = '',
    String? salaryRevisionMonth = '',
    String? arrearWithEffectFrom = '',
    String? increment = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpId": "${escapeStringForJson(corpId)}",
  "companyName": "${escapeStringForJson(companyName)}",
  "empCode": "${escapeStringForJson(empCode)}",
  "year": "${escapeStringForJson(year)}",
  "salaryRevisionMonth": "${escapeStringForJson(salaryRevisionMonth)}",
  "arrearWithEffectFrom": "${escapeStringForJson(arrearWithEffectFrom)}",
  "increment": "${escapeStringForJson(increment)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'GenerateEmployeeSalaryRevision',
      apiUrl: '${baseUrl}employee-salary-structure/salary-revision',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  int? incrementAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.revision.incrementAmount''',
      ));
  String? revisionMonth(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.revision.revisionMonth''',
      ));
}

class PostNewsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empCode = '',
    String? companyName = '',
    String? body = '',
    String? date = '',
    String? time = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpId": "${escapeStringForJson(corpId)}",
  "EmpCode": "${escapeStringForJson(empCode)}",
  "companyName": "${escapeStringForJson(companyName)}",
  "body": "${escapeStringForJson(body)}",
  "date": "${escapeStringForJson(date)}",
  "time": "${escapeStringForJson(time)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'PostNews',
      apiUrl: '${baseUrl}newsfeed',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? corpId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.corpId''',
      ));
  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
}

class PostNewsReviewCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? empCode = '',
    String? companyName = '',
    String? comment = '',
    String? date = '',
    String? time = '',
    String? puid = '',
    String? isLiked = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpId": "${escapeStringForJson(corpId)}",
  "puid": "${escapeStringForJson(puid)}",
  "EmpCode": "${escapeStringForJson(empCode)}",
  "companyName": "${escapeStringForJson(companyName)}",
  "isLiked": "${escapeStringForJson(isLiked)}",
  "comment": "${escapeStringForJson(comment)}",
  "date": "${escapeStringForJson(date)}",
  "time": "${escapeStringForJson(time)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'PostNewsReview',
      apiUrl: '${baseUrl}newsfeed-reviews',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class DeleteNewsFeedReviewCall {
  Future<ApiCallResponse> call({
    String? puid = '',
    String? corpId = '',
    String? empCode = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteNewsFeedReview',
      apiUrl: '${baseUrl}newsfeed-reviews/${puid}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'puid': puid,
        'corpId ': corpId,
        'EmpCode ': empCode,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetNewsFeedCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    int? page,
    int? perPage,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'GetNewsFeed',
      apiUrl: '${baseUrl}newsfeed-with-reviews',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
        'companyName': companyName,
        'page': page,
        'per_page': perPage,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.count''',
      ));
  List<int>? dataId(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? dataPuid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].puid''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<String>? dataCorpId(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].corpId''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataEmpCode(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].EmpCode''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataCompanyName(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].companyName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataEmpFullName(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].employeeFullName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataBody(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].body''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataDate(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].date''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataTime(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].time''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataDuration(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].duration''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? dataLikesCount(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].likesCount''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List? dataReviews(dynamic response) => getJsonField(
        response,
        r'''$.data[:].reviews''',
        true,
      ) as List?;
  List<int>? dataReviewsId(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].reviews[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? dataReviewsCorpId(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].reviews[:].corpId''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataReviewsPuid(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].reviews[:].puid''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataReviewsEmpCode(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].reviews[:].EmpCode''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataReviewsCompanyNAme(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].reviews[:].companyName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataReviewsEmpFullNAme(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].reviews[:].employeeFullName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataReviewsIsLiked(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].reviews[:].isLiked''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataReviewsComment(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].reviews[:].comment''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataReviewsDate(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].reviews[:].date''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataReviewsTime(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].reviews[:].time''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataReviewsDuration(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].reviews[:].duration''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class GetCurrentDateTimeCall {
  Future<ApiCallResponse> call({
    String? timezone = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'GetCurrentDateTime',
      apiUrl: '${baseUrl}current-datetime',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'timezone': timezone,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? date(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.date''',
      ));
  String? time(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.time''',
      ));
  String? timezone(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.timezone''',
      ));
}

class PayrollRollbackByMonthCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? month = '',
    String? year = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = VistoraEmployeeApiGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'PayrollRollbackByMonth',
      apiUrl: '${baseUrl}employee-payroll/delete-month',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
        'companyName': companyName,
        'year': year,
        'month': month,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

/// End VistoraEmployeeApi Group Code

/// Start CompanyAdmin Group Code

class CompanyAdminGroup {
  static String getBaseUrl({
    String? appBaseUrl,
  }) {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    return '${appBaseUrl}';
  }

  static Map<String, String> headers = {
    'Content-Type': 'application/json',
  };
  static GetCompanyStorageCall getCompanyStorageCall = GetCompanyStorageCall();
  static SetCompanyStorageCall setCompanyStorageCall = SetCompanyStorageCall();
  static EditCompanyStorageCall editCompanyStorageCall =
      EditCompanyStorageCall();
  static DeleteCompanyStorageByIdCall deleteCompanyStorageByIdCall =
      DeleteCompanyStorageByIdCall();
}

class GetCompanyStorageCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = CompanyAdminGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'GetCompanyStorage',
      apiUrl: '${baseUrl}company-storage/summary/${corpId}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
        'human': "true",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class SetCompanyStorageCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? size,
    String? sizeUit = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = CompanyAdminGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "size": ${size},
  "sizeUit": "${escapeStringForJson(sizeUit)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'SetCompanyStorage',
      apiUrl: '${baseUrl}company-storage/${corpId}',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class EditCompanyStorageCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? size,
    String? sizeUit = '',
    int? id,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = CompanyAdminGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "size": ${size},
  "sizeUit": "${escapeStringForJson(sizeUit)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'EditCompanyStorage',
      apiUrl: '${baseUrl}company-storage/${corpId}/${id}',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteCompanyStorageByIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    int? id,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = CompanyAdminGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteCompanyStorageById',
      apiUrl: '${baseUrl}company-storage/${corpId}/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End CompanyAdmin Group Code

/// Start FileManagementSystem Group Code

class FileManagementSystemGroup {
  static String getBaseUrl({
    String? appBaseUrl,
  }) {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    return '${appBaseUrl}';
  }

  static Map<String, String> headers = {
    'Content-Type': 'application/json',
  };
  static GetCompanyStorageOverViewByCorpIdCall
      getCompanyStorageOverViewByCorpIdCall =
      GetCompanyStorageOverViewByCorpIdCall();
  static FmsUploadDocumentCall fmsUploadDocumentCall = FmsUploadDocumentCall();
  static FmsSummaryByCompanyCall fmsSummaryByCompanyCall =
      FmsSummaryByCompanyCall();
  static GetFmsFilesByCategoryWithDownloadLinkCall
      getFmsFilesByCategoryWithDownloadLinkCall =
      GetFmsFilesByCategoryWithDownloadLinkCall();
  static GetEmpListFmsCall getEmpListFmsCall = GetEmpListFmsCall();
  static AddFmsCategoryCall addFmsCategoryCall = AddFmsCategoryCall();
  static DeleteFmsCategoryByIdCall deleteFmsCategoryByIdCall =
      DeleteFmsCategoryByIdCall();
  static GetFmsCategorySummaryByFilterCall getFmsCategorySummaryByFilterCall =
      GetFmsCategorySummaryByFilterCall();
  static DeleteFmsDocumentByIdCall deleteFmsDocumentByIdCall =
      DeleteFmsDocumentByIdCall();
  static GetFmsStorageStatisticsCall getFmsStorageStatisticsCall =
      GetFmsStorageStatisticsCall();
}

class GetCompanyStorageOverViewByCorpIdCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = FileManagementSystemGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'GetCompanyStorageOverViewByCorpId',
      apiUrl: '${baseUrl}fms/company-storage-overview',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.corp_id''',
      ));
  int? totalCompanies(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.totalCompanies''',
      ));
  List? companies(dynamic response) => getJsonField(
        response,
        r'''$.companies''',
        true,
      ) as List?;
  List<String>? companyName(dynamic response) => (getJsonField(
        response,
        r'''$.companies[:].companyName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? totalEmployees(dynamic response) => (getJsonField(
        response,
        r'''$.companies[:].totalEmployees''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? totalStorageUsedGB(dynamic response) => (getJsonField(
        response,
        r'''$.companies[:].totalStorageUsedGB''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? totalStorageUsedBytes(dynamic response) => (getJsonField(
        response,
        r'''$.companies[:].totalStorageUsedBytes''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
}

class FmsUploadDocumentCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? empCode = '',
    String? fileCategory = '',
    FFUploadedFile? file,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = FileManagementSystemGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FmsUploadDocument',
      apiUrl: '${baseUrl}fms/upload-document',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
        'companyName': companyName,
        'empCode': empCode,
        'fileCategory': fileCategory,
        'file': file,
      },
      bodyType: BodyType.MULTIPART,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  dynamic? errors(dynamic response) => getJsonField(
        response,
        r'''$.errors''',
      );
  List<String>? errorsfile(dynamic response) => (getJsonField(
        response,
        r'''$.errors.file''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class FmsSummaryByCompanyCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = FileManagementSystemGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'FmsSummaryByCompany',
      apiUrl: '${baseUrl}fms/summary-by-company',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
        'companyName': companyName,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? corpId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.corpId''',
      ));
  String? companyName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.companyName''',
      ));
  List? summary(dynamic response) => getJsonField(
        response,
        r'''$.summary''',
        true,
      ) as List?;
}

class GetFmsFilesByCategoryWithDownloadLinkCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? fileCategory = '',
    String? empCode = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = FileManagementSystemGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'GetFmsFilesByCategoryWithDownloadLink',
      apiUrl: '${baseUrl}fms/files-by-category',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
        'companyName': companyName,
        'fileCategory': fileCategory,
        'empCode': empCode,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? corpId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.corpId''',
      ));
  String? companyName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.companyName''',
      ));
  String? fileCategory(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.fileCategory''',
      ));
  int? totalFiles(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.totalFiles''',
      ));
  List? files(dynamic response) => getJsonField(
        response,
        r'''$.files''',
        true,
      ) as List?;
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.files[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? filename(dynamic response) => (getJsonField(
        response,
        r'''$.files[:].filename''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? fileType(dynamic response) => (getJsonField(
        response,
        r'''$.files[:].fileType''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? empCode(dynamic response) => (getJsonField(
        response,
        r'''$.files[:].empCode''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? filesize(dynamic response) => (getJsonField(
        response,
        r'''$.files[:].file_size''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? downloadLink(dynamic response) => (getJsonField(
        response,
        r'''$.files[:].downloadUrl''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class GetEmpListFmsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = FileManagementSystemGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'GetEmpListFms',
      apiUrl: '${baseUrl}employee-list',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corp_id': corpId,
        'company_name': companyName,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  String? corpid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.corp_id''',
      ));
  String? companyname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.company_name''',
      ));
  int? totalemployees(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.total_employees''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<String>? empCode(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].EmpCode''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? fullName(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].FullName''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? workEmail(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].WorkEmail''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? mobile(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].Mobile''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? designation(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].Designation''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class AddFmsCategoryCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? empCode = '',
    String? fullName = '',
    String? fileCategory = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = FileManagementSystemGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "corpId": "${escapeStringForJson(corpId)}",
  "companyName": "${escapeStringForJson(companyName)}",
  "empCode": "${escapeStringForJson(empCode)}",
  "fullName": "${escapeStringForJson(fullName)}",
  "fileCategory": "${escapeStringForJson(fileCategory)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddFmsCategory',
      apiUrl: '${baseUrl}fms/category',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? status(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class DeleteFmsCategoryByIdCall {
  Future<ApiCallResponse> call({
    String? id = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = FileManagementSystemGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteFmsCategoryById',
      apiUrl: '${baseUrl}fms/category/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetFmsCategorySummaryByFilterCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? companyName = '',
    String? empCode = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = FileManagementSystemGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'GetFmsCategorySummaryByFilter',
      apiUrl: '${baseUrl}fms/category-summary',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
        'companyName': companyName,
        'empCode': empCode,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<String>? fileCategory(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].fileCategory''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? companyName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.filters.companyName''',
      ));
  String? empCode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.filters.empCode''',
      ));
  int? totalCategories(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.totalCategories''',
      ));
  List<int>? totalFiles(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].totalFiles''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? totalFileSizeBytes(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].totalFileSizeBytes''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? totalFileSizeMB(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].totalFileSizeMB''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
}

class DeleteFmsDocumentByIdCall {
  Future<ApiCallResponse> call({
    int? id,
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = FileManagementSystemGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'DeleteFmsDocumentById',
      apiUrl: '${baseUrl}fms/document/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetFmsStorageStatisticsCall {
  Future<ApiCallResponse> call({
    String? corpId = '',
    String? appBaseUrl,
  }) async {
    appBaseUrl ??= FFAppConstants.BaseUrl;
    final baseUrl = FileManagementSystemGroup.getBaseUrl(
      appBaseUrl: appBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'GetFmsStorageStatistics',
      apiUrl: '${baseUrl}fms/storage-statistics',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {
        'corpId': corpId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic? statistics(dynamic response) => getJsonField(
        response,
        r'''$.statistics''',
      );
  int? totalFiles(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.statistics.totalFiles''',
      ));
  dynamic? storage(dynamic response) => getJsonField(
        response,
        r'''$.statistics.storage''',
      );
  double? usedGB(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.statistics.storage.usedGB''',
      ));
  double? quotaGB(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.statistics.storage.quotaGB''',
      ));
  double? availableGB(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.statistics.storage.availableGB''',
      ));
  double? usedMB(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.statistics.storage.usedMB''',
      ));
  int? quotaMB(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.statistics.storage.quotaMB''',
      ));
}

/// End FileManagementSystem Group Code

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
