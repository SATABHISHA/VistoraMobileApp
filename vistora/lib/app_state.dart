import 'package:flutter/material.dart';
import 'flutter_flow/request_manager.dart';
import '/backend/api_requests/api_calls.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';
import 'dart:convert';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  String _CorpId = 'test';
  String get CorpId => _CorpId;
  set CorpId(String value) {
    _CorpId = value;
  }

  int _CandidateViewYN = 0;
  int get CandidateViewYN => _CandidateViewYN;
  set CandidateViewYN(int value) {
    _CandidateViewYN = value;
  }

  int _RadioBtnTrackSendAlertYN = 0;
  int get RadioBtnTrackSendAlertYN => _RadioBtnTrackSendAlertYN;
  set RadioBtnTrackSendAlertYN(int value) {
    _RadioBtnTrackSendAlertYN = value;
  }

  int _EmpViewYN = 0;
  int get EmpViewYN => _EmpViewYN;
  set EmpViewYN(int value) {
    _EmpViewYN = value;
  }

  int _EmpEditYN = 0;
  int get EmpEditYN => _EmpEditYN;
  set EmpEditYN(int value) {
    _EmpEditYN = value;
  }

  int _MandatoryEMpYN = 0;
  int get MandatoryEMpYN => _MandatoryEMpYN;
  set MandatoryEMpYN(int value) {
    _MandatoryEMpYN = value;
  }

  int _MandatoryCandidateYN = 0;
  int get MandatoryCandidateYN => _MandatoryCandidateYN;
  set MandatoryCandidateYN(int value) {
    _MandatoryCandidateYN = value;
  }

  int _MandatoryUpcomingJoinYN = 0;
  int get MandatoryUpcomingJoinYN => _MandatoryUpcomingJoinYN;
  set MandatoryUpcomingJoinYN(int value) {
    _MandatoryUpcomingJoinYN = value;
  }

  int _CandEditYN = 0;
  int get CandEditYN => _CandEditYN;
  set CandEditYN(int value) {
    _CandEditYN = value;
  }

  int _MandatoryToConvertEmpYN = 0;
  int get MandatoryToConvertEmpYN => _MandatoryToConvertEmpYN;
  set MandatoryToConvertEmpYN(int value) {
    _MandatoryToConvertEmpYN = value;
  }

  String _EmployeeDocumentFileUploadData = '';
  String get EmployeeDocumentFileUploadData => _EmployeeDocumentFileUploadData;
  set EmployeeDocumentFileUploadData(String value) {
    _EmployeeDocumentFileUploadData = value;
  }

  int _isUpdateYN = 0;
  int get isUpdateYN => _isUpdateYN;
  set isUpdateYN(int value) {
    _isUpdateYN = value;
  }

  /// Before it was EmployeeDropDownDocumentName which was confusing
  String _EmployeeDocumentName = '';
  String get EmployeeDocumentName => _EmployeeDocumentName;
  set EmployeeDocumentName(String value) {
    _EmployeeDocumentName = value;
  }

  String _EmployeeDocumentType = '';
  String get EmployeeDocumentType => _EmployeeDocumentType;
  set EmployeeDocumentType(String value) {
    _EmployeeDocumentType = value;
  }

  String _EmployeeDropDownDocumentFormList = '';
  String get EmployeeDropDownDocumentFormList =>
      _EmployeeDropDownDocumentFormList;
  set EmployeeDropDownDocumentFormList(String value) {
    _EmployeeDropDownDocumentFormList = value;
  }

  String _EmployeeDropDownDocumentField = '';
  String get EmployeeDropDownDocumentField => _EmployeeDropDownDocumentField;
  set EmployeeDropDownDocumentField(String value) {
    _EmployeeDropDownDocumentField = value;
  }

  String _BankChallanReportFormat = '';
  String get BankChallanReportFormat => _BankChallanReportFormat;
  set BankChallanReportFormat(String value) {
    _BankChallanReportFormat = value;
  }

  int _isActiveYN = 1;
  int get isActiveYN => _isActiveYN;
  set isActiveYN(int value) {
    _isActiveYN = value;
  }

  int _vendorId = 0;
  int get vendorId => _vendorId;
  set vendorId(int value) {
    _vendorId = value;
  }

  int _vendorActiveYn = 0;
  int get vendorActiveYn => _vendorActiveYn;
  set vendorActiveYn(int value) {
    _vendorActiveYn = value;
  }

  String _vendorCode = '';
  String get vendorCode => _vendorCode;
  set vendorCode(String value) {
    _vendorCode = value;
  }

  String _vendorCompanyName = '';
  String get vendorCompanyName => _vendorCompanyName;
  set vendorCompanyName(String value) {
    _vendorCompanyName = value;
  }

  String _vendorCompanyAddress = '';
  String get vendorCompanyAddress => _vendorCompanyAddress;
  set vendorCompanyAddress(String value) {
    _vendorCompanyAddress = value;
  }

  String _vendorCountry = '';
  String get vendorCountry => _vendorCountry;
  set vendorCountry(String value) {
    _vendorCountry = value;
  }

  String _vendorState = '';
  String get vendorState => _vendorState;
  set vendorState(String value) {
    _vendorState = value;
  }

  String _vendorCity = '';
  String get vendorCity => _vendorCity;
  set vendorCity(String value) {
    _vendorCity = value;
  }

  String _vendorPin = '';
  String get vendorPin => _vendorPin;
  set vendorPin(String value) {
    _vendorPin = value;
  }

  String _vendorGstin = '';
  String get vendorGstin => _vendorGstin;
  set vendorGstin(String value) {
    _vendorGstin = value;
  }

  String _vendorPrimaryContactName = '';
  String get vendorPrimaryContactName => _vendorPrimaryContactName;
  set vendorPrimaryContactName(String value) {
    _vendorPrimaryContactName = value;
  }

  String _vendorPrimaryPhnNo = '';
  String get vendorPrimaryPhnNo => _vendorPrimaryPhnNo;
  set vendorPrimaryPhnNo(String value) {
    _vendorPrimaryPhnNo = value;
  }

  String _vendorPrimaryMobileNo = '';
  String get vendorPrimaryMobileNo => _vendorPrimaryMobileNo;
  set vendorPrimaryMobileNo(String value) {
    _vendorPrimaryMobileNo = value;
  }

  String _vendorPrimaryEmailId = '';
  String get vendorPrimaryEmailId => _vendorPrimaryEmailId;
  set vendorPrimaryEmailId(String value) {
    _vendorPrimaryEmailId = value;
  }

  String _vendorPrimaryContactFor = '';
  String get vendorPrimaryContactFor => _vendorPrimaryContactFor;
  set vendorPrimaryContactFor(String value) {
    _vendorPrimaryContactFor = value;
  }

  String _vendorSecondaryContactName = '';
  String get vendorSecondaryContactName => _vendorSecondaryContactName;
  set vendorSecondaryContactName(String value) {
    _vendorSecondaryContactName = value;
  }

  String _vendorSecondaryMobileNo = '';
  String get vendorSecondaryMobileNo => _vendorSecondaryMobileNo;
  set vendorSecondaryMobileNo(String value) {
    _vendorSecondaryMobileNo = value;
  }

  String _vendorSecondaryPhone = '';
  String get vendorSecondaryPhone => _vendorSecondaryPhone;
  set vendorSecondaryPhone(String value) {
    _vendorSecondaryPhone = value;
  }

  String _vendorSecondaryEmailId = '';
  String get vendorSecondaryEmailId => _vendorSecondaryEmailId;
  set vendorSecondaryEmailId(String value) {
    _vendorSecondaryEmailId = value;
  }

  String _vendorSecondaryContactFor = '';
  String get vendorSecondaryContactFor => _vendorSecondaryContactFor;
  set vendorSecondaryContactFor(String value) {
    _vendorSecondaryContactFor = value;
  }

  int _bankId = 0;
  int get bankId => _bankId;
  set bankId(int value) {
    _bankId = value;
  }

  String _bankName = '';
  String get bankName => _bankName;
  set bankName(String value) {
    _bankName = value;
  }

  String _bankAliasName = '';
  String get bankAliasName => _bankAliasName;
  set bankAliasName(String value) {
    _bankAliasName = value;
  }

  String _bankAccountNo = '';
  String get bankAccountNo => _bankAccountNo;
  set bankAccountNo(String value) {
    _bankAccountNo = value;
  }

  String _bankChallanReportTypeDropdown = '';
  String get bankChallanReportTypeDropdown => _bankChallanReportTypeDropdown;
  set bankChallanReportTypeDropdown(String value) {
    _bankChallanReportTypeDropdown = value;
  }

  String _bankChallanTransaction = '';
  String get bankChallanTransaction => _bankChallanTransaction;
  set bankChallanTransaction(String value) {
    _bankChallanTransaction = value;
  }

  String _bankBranchName = '';
  String get bankBranchName => _bankBranchName;
  set bankBranchName(String value) {
    _bankBranchName = value;
  }

  String _bankBSRCode = '';
  String get bankBSRCode => _bankBSRCode;
  set bankBSRCode(String value) {
    _bankBSRCode = value;
  }

  String _bankIfscCode = '';
  String get bankIfscCode => _bankIfscCode;
  set bankIfscCode(String value) {
    _bankIfscCode = value;
  }

  String _bankMicrCode = '';
  String get bankMicrCode => _bankMicrCode;
  set bankMicrCode(String value) {
    _bankMicrCode = value;
  }

  String _bankIbanNo = '';
  String get bankIbanNo => _bankIbanNo;
  set bankIbanNo(String value) {
    _bankIbanNo = value;
  }

  String _bankLocation = '';
  String get bankLocation => _bankLocation;
  set bankLocation(String value) {
    _bankLocation = value;
  }

  String _bankAddress = '';
  String get bankAddress => _bankAddress;
  set bankAddress(String value) {
    _bankAddress = value;
  }

  int _bankactiveyn = 0;
  int get bankactiveyn => _bankactiveyn;
  set bankactiveyn(int value) {
    _bankactiveyn = value;
  }

  int _custId = 0;
  int get custId => _custId;
  set custId(int value) {
    _custId = value;
  }

  int _custActiveYN = 0;
  int get custActiveYN => _custActiveYN;
  set custActiveYN(int value) {
    _custActiveYN = value;
  }

  String _custName = '';
  String get custName => _custName;
  set custName(String value) {
    _custName = value;
  }

  String _custCode = '';
  String get custCode => _custCode;
  set custCode(String value) {
    _custCode = value;
  }

  String _custContactName = '';
  String get custContactName => _custContactName;
  set custContactName(String value) {
    _custContactName = value;
  }

  String _custEmailId = '';
  String get custEmailId => _custEmailId;
  set custEmailId(String value) {
    _custEmailId = value;
  }

  String _custPhoneNo = '';
  String get custPhoneNo => _custPhoneNo;
  set custPhoneNo(String value) {
    _custPhoneNo = value;
  }

  String _custAddress = '';
  String get custAddress => _custAddress;
  set custAddress(String value) {
    _custAddress = value;
  }

  String _custCountry = '';
  String get custCountry => _custCountry;
  set custCountry(String value) {
    _custCountry = value;
  }

  String _custState = '';
  String get custState => _custState;
  set custState(String value) {
    _custState = value;
  }

  String _custCity = '';
  String get custCity => _custCity;
  set custCity(String value) {
    _custCity = value;
  }

  String _custPin = '';
  String get custPin => _custPin;
  set custPin(String value) {
    _custPin = value;
  }

  int _EmpProfileAccessEmployeeYN = 0;
  int get EmpProfileAccessEmployeeYN => _EmpProfileAccessEmployeeYN;
  set EmpProfileAccessEmployeeYN(int value) {
    _EmpProfileAccessEmployeeYN = value;
  }

  int _EmpProfileAccessManagerYN = 0;
  int get EmpProfileAccessManagerYN => _EmpProfileAccessManagerYN;
  set EmpProfileAccessManagerYN(int value) {
    _EmpProfileAccessManagerYN = value;
  }

  int _EmpProfileAccessOtherYN = 0;
  int get EmpProfileAccessOtherYN => _EmpProfileAccessOtherYN;
  set EmpProfileAccessOtherYN(int value) {
    _EmpProfileAccessOtherYN = value;
  }

  String _profileAccessProfileTabName = '';
  String get profileAccessProfileTabName => _profileAccessProfileTabName;
  set profileAccessProfileTabName(String value) {
    _profileAccessProfileTabName = value;
  }

  int _profileAccessId = 0;
  int get profileAccessId => _profileAccessId;
  set profileAccessId(int value) {
    _profileAccessId = value;
  }

  int _socialProfileAccesVisibleContentYN = 0;
  int get socialProfileAccesVisibleContentYN =>
      _socialProfileAccesVisibleContentYN;
  set socialProfileAccesVisibleContentYN(int value) {
    _socialProfileAccesVisibleContentYN = value;
  }

  int _socialProfileAccessHideContentYN = 0;
  int get socialProfileAccessHideContentYN => _socialProfileAccessHideContentYN;
  set socialProfileAccessHideContentYN(int value) {
    _socialProfileAccessHideContentYN = value;
  }

  int _EmployeeDocumentId = 0;
  int get EmployeeDocumentId => _EmployeeDocumentId;
  set EmployeeDocumentId(int value) {
    _EmployeeDocumentId = value;
  }

  int _isDeleteEmployeeDocument = 0;
  int get isDeleteEmployeeDocument => _isDeleteEmployeeDocument;
  set isDeleteEmployeeDocument(int value) {
    _isDeleteEmployeeDocument = value;
  }

  int _isDeleteEmployeeBlackListYN = 0;
  int get isDeleteEmployeeBlackListYN => _isDeleteEmployeeBlackListYN;
  set isDeleteEmployeeBlackListYN(int value) {
    _isDeleteEmployeeBlackListYN = value;
  }

  dynamic _EmployeeSpecilizations;
  dynamic get EmployeeSpecilizations => _EmployeeSpecilizations;
  set EmployeeSpecilizations(dynamic value) {
    _EmployeeSpecilizations = value;
  }

  String _EmployeeQualificationName = '';
  String get EmployeeQualificationName => _EmployeeQualificationName;
  set EmployeeQualificationName(String value) {
    _EmployeeQualificationName = value;
  }

  int _isDeleteEmployeeProfileAccess = 0;
  int get isDeleteEmployeeProfileAccess => _isDeleteEmployeeProfileAccess;
  set isDeleteEmployeeProfileAccess(int value) {
    _isDeleteEmployeeProfileAccess = value;
  }

  int _isDeleteJobFunction = 0;
  int get isDeleteJobFunction => _isDeleteJobFunction;
  set isDeleteJobFunction(int value) {
    _isDeleteJobFunction = value;
  }

  int _EmployeeJobFunctionId = 0;
  int get EmployeeJobFunctionId => _EmployeeJobFunctionId;
  set EmployeeJobFunctionId(int value) {
    _EmployeeJobFunctionId = value;
  }

  int _isDeleteEmployeeSkillYN = 0;
  int get isDeleteEmployeeSkillYN => _isDeleteEmployeeSkillYN;
  set isDeleteEmployeeSkillYN(int value) {
    _isDeleteEmployeeSkillYN = value;
  }

  int _isDeleteEmployeeSkillProficiencyYN = 0;
  int get isDeleteEmployeeSkillProficiencyYN =>
      _isDeleteEmployeeSkillProficiencyYN;
  set isDeleteEmployeeSkillProficiencyYN(int value) {
    _isDeleteEmployeeSkillProficiencyYN = value;
  }

  int _EmployeeSkillId = 0;
  int get EmployeeSkillId => _EmployeeSkillId;
  set EmployeeSkillId(int value) {
    _EmployeeSkillId = value;
  }

  int _EmployeeSkillProficiencyId = 0;
  int get EmployeeSkillProficiencyId => _EmployeeSkillProficiencyId;
  set EmployeeSkillProficiencyId(int value) {
    _EmployeeSkillProficiencyId = value;
  }

  int _socialProfileAccessId = 0;
  int get socialProfileAccessId => _socialProfileAccessId;
  set socialProfileAccessId(int value) {
    _socialProfileAccessId = value;
  }

  String _socialProfileMenuName = '';
  String get socialProfileMenuName => _socialProfileMenuName;
  set socialProfileMenuName(String value) {
    _socialProfileMenuName = value;
  }

  int _isDeleteSocialProfileAccessYN = 0;
  int get isDeleteSocialProfileAccessYN => _isDeleteSocialProfileAccessYN;
  set isDeleteSocialProfileAccessYN(int value) {
    _isDeleteSocialProfileAccessYN = value;
  }

  int _isEmploymentDetailsSeletected = 1;
  int get isEmploymentDetailsSeletected => _isEmploymentDetailsSeletected;
  set isEmploymentDetailsSeletected(int value) {
    _isEmploymentDetailsSeletected = value;
  }

  int _isEmployeeDetailsSelected = 0;
  int get isEmployeeDetailsSelected => _isEmployeeDetailsSelected;
  set isEmployeeDetailsSelected(int value) {
    _isEmployeeDetailsSelected = value;
  }

  int _isStatutoryDetailsSelected = 0;
  int get isStatutoryDetailsSelected => _isStatutoryDetailsSelected;
  set isStatutoryDetailsSelected(int value) {
    _isStatutoryDetailsSelected = value;
  }

  int _isSalaryDetailsSelected = 0;
  int get isSalaryDetailsSelected => _isSalaryDetailsSelected;
  set isSalaryDetailsSelected(int value) {
    _isSalaryDetailsSelected = value;
  }

  int _isFamilyDetailsSelected = 0;
  int get isFamilyDetailsSelected => _isFamilyDetailsSelected;
  set isFamilyDetailsSelected(int value) {
    _isFamilyDetailsSelected = value;
  }

  int _isProfessionalInformationSelected = 0;
  int get isProfessionalInformationSelected =>
      _isProfessionalInformationSelected;
  set isProfessionalInformationSelected(int value) {
    _isProfessionalInformationSelected = value;
  }

  int _isInsuranceSelected = 0;
  int get isInsuranceSelected => _isInsuranceSelected;
  set isInsuranceSelected(int value) {
    _isInsuranceSelected = value;
  }

  int _isNomineeSelected = 0;
  int get isNomineeSelected => _isNomineeSelected;
  set isNomineeSelected(int value) {
    _isNomineeSelected = value;
  }

  int _isBankSelected = 0;
  int get isBankSelected => _isBankSelected;
  set isBankSelected(int value) {
    _isBankSelected = value;
  }

  int _isDeletePaymentBank = 0;
  int get isDeletePaymentBank => _isDeletePaymentBank;
  set isDeletePaymentBank(int value) {
    _isDeletePaymentBank = value;
  }

  int _isDeleteCompanyDetails = 0;
  int get isDeleteCompanyDetails => _isDeleteCompanyDetails;
  set isDeleteCompanyDetails(int value) {
    _isDeleteCompanyDetails = value;
  }

  int _CompanyDetailsCompanyId = 0;
  int get CompanyDetailsCompanyId => _CompanyDetailsCompanyId;
  set CompanyDetailsCompanyId(int value) {
    _CompanyDetailsCompanyId = value;
  }

  int _BusinessUnitId = 0;
  int get BusinessUnitId => _BusinessUnitId;
  set BusinessUnitId(int value) {
    _BusinessUnitId = value;
  }

  int _isDeleteBusinessUnitId = 0;
  int get isDeleteBusinessUnitId => _isDeleteBusinessUnitId;
  set isDeleteBusinessUnitId(int value) {
    _isDeleteBusinessUnitId = value;
  }

  int _isDeleteDepartment = 0;
  int get isDeleteDepartment => _isDeleteDepartment;
  set isDeleteDepartment(int value) {
    _isDeleteDepartment = value;
  }

  int _DepartmentId = 0;
  int get DepartmentId => _DepartmentId;
  set DepartmentId(int value) {
    _DepartmentId = value;
  }

  int _isDeleteSubDepartmentId = 0;
  int get isDeleteSubDepartmentId => _isDeleteSubDepartmentId;
  set isDeleteSubDepartmentId(int value) {
    _isDeleteSubDepartmentId = value;
  }

  int _SubDepartmentId = 0;
  int get SubDepartmentId => _SubDepartmentId;
  set SubDepartmentId(int value) {
    _SubDepartmentId = value;
  }

  int _isDeleteDesignation = 0;
  int get isDeleteDesignation => _isDeleteDesignation;
  set isDeleteDesignation(int value) {
    _isDeleteDesignation = value;
  }

  int _DesignationId = 0;
  int get DesignationId => _DesignationId;
  set DesignationId(int value) {
    _DesignationId = value;
  }

  int _isDeleteGrade = 0;
  int get isDeleteGrade => _isDeleteGrade;
  set isDeleteGrade(int value) {
    _isDeleteGrade = value;
  }

  int _GradeId = 0;
  int get GradeId => _GradeId;
  set GradeId(int value) {
    _GradeId = value;
  }

  int _CountryId = 0;
  int get CountryId => _CountryId;
  set CountryId(int value) {
    _CountryId = value;
  }

  int _StateId = 0;
  int get StateId => _StateId;
  set StateId(int value) {
    _StateId = value;
  }

  int _EmployeeDetailsVoluntaryProvidentFundCheckBoxIsEnabled = 0;
  int get EmployeeDetailsVoluntaryProvidentFundCheckBoxIsEnabled =>
      _EmployeeDetailsVoluntaryProvidentFundCheckBoxIsEnabled;
  set EmployeeDetailsVoluntaryProvidentFundCheckBoxIsEnabled(int value) {
    _EmployeeDetailsVoluntaryProvidentFundCheckBoxIsEnabled = value;
  }

  int _EmployeeDetailsEmployerContributionCheckBoxIsEnabled = 0;
  int get EmployeeDetailsEmployerContributionCheckBoxIsEnabled =>
      _EmployeeDetailsEmployerContributionCheckBoxIsEnabled;
  set EmployeeDetailsEmployerContributionCheckBoxIsEnabled(int value) {
    _EmployeeDetailsEmployerContributionCheckBoxIsEnabled = value;
  }

  int _EmpDetailsProfTaxChckBxIsChecked = 0;
  int get EmpDetailsProfTaxChckBxIsChecked => _EmpDetailsProfTaxChckBxIsChecked;
  set EmpDetailsProfTaxChckBxIsChecked(int value) {
    _EmpDetailsProfTaxChckBxIsChecked = value;
  }

  int _EmpDetailsGratuityChckBxIsChecked = 0;
  int get EmpDetailsGratuityChckBxIsChecked =>
      _EmpDetailsGratuityChckBxIsChecked;
  set EmpDetailsGratuityChckBxIsChecked(int value) {
    _EmpDetailsGratuityChckBxIsChecked = value;
  }

  String _EmpDetailsEmpCode = '0';
  String get EmpDetailsEmpCode => _EmpDetailsEmpCode;
  set EmpDetailsEmpCode(String value) {
    _EmpDetailsEmpCode = value;
  }

  int _IsEmployeeDetailsSameAsPmntAddr = 0;
  int get IsEmployeeDetailsSameAsPmntAddr => _IsEmployeeDetailsSameAsPmntAddr;
  set IsEmployeeDetailsSameAsPmntAddr(int value) {
    _IsEmployeeDetailsSameAsPmntAddr = value;
  }

  int _IsUserWantUpdate = 0;
  int get IsUserWantUpdate => _IsUserWantUpdate;
  set IsUserWantUpdate(int value) {
    _IsUserWantUpdate = value;
  }

  String _EmployeeDirectoryEmpFullName = '';
  String get EmployeeDirectoryEmpFullName => _EmployeeDirectoryEmpFullName;
  set EmployeeDirectoryEmpFullName(String value) {
    _EmployeeDirectoryEmpFullName = value;
  }

  String _EmployeeDirectoryCompanyName = '';
  String get EmployeeDirectoryCompanyName => _EmployeeDirectoryCompanyName;
  set EmployeeDirectoryCompanyName(String value) {
    _EmployeeDirectoryCompanyName = value;
  }

  String _LoginUserName = '';
  String get LoginUserName => _LoginUserName;
  set LoginUserName(String value) {
    _LoginUserName = value;
  }

  String _UserLoginEmail = '';
  String get UserLoginEmail => _UserLoginEmail;
  set UserLoginEmail(String value) {
    _UserLoginEmail = value;
  }

  int _UserAdminYN = 0;
  int get UserAdminYN => _UserAdminYN;
  set UserAdminYN(int value) {
    _UserAdminYN = value;
  }

  int _CorpIdActiveYnFromCorpIdTableToControlUser = 0;
  int get CorpIdActiveYnFromCorpIdTableToControlUser =>
      _CorpIdActiveYnFromCorpIdTableToControlUser;
  set CorpIdActiveYnFromCorpIdTableToControlUser(int value) {
    _CorpIdActiveYnFromCorpIdTableToControlUser = value;
  }

  int _isDeleteLevel = 0;
  int get isDeleteLevel => _isDeleteLevel;
  set isDeleteLevel(int value) {
    _isDeleteLevel = value;
  }

  int _LevelId = 0;
  int get LevelId => _LevelId;
  set LevelId(int value) {
    _LevelId = value;
  }

  String _AutomationAddRoleEmployeeCode = '';
  String get AutomationAddRoleEmployeeCode => _AutomationAddRoleEmployeeCode;
  set AutomationAddRoleEmployeeCode(String value) {
    _AutomationAddRoleEmployeeCode = value;
  }

  String _AutomationRoleEmployeesDropDownmultiselect = '';
  String get AutomationRoleEmployeesDropDownmultiselect =>
      _AutomationRoleEmployeesDropDownmultiselect;
  set AutomationRoleEmployeesDropDownmultiselect(String value) {
    _AutomationRoleEmployeesDropDownmultiselect = value;
  }

  String _AutomationRoleCompaniesDropdownMultiselect = '';
  String get AutomationRoleCompaniesDropdownMultiselect =>
      _AutomationRoleCompaniesDropdownMultiselect;
  set AutomationRoleCompaniesDropdownMultiselect(String value) {
    _AutomationRoleCompaniesDropdownMultiselect = value;
  }

  String _AutomationRoleBusinessUnitDropdownMultiselect = '';
  String get AutomationRoleBusinessUnitDropdownMultiselect =>
      _AutomationRoleBusinessUnitDropdownMultiselect;
  set AutomationRoleBusinessUnitDropdownMultiselect(String value) {
    _AutomationRoleBusinessUnitDropdownMultiselect = value;
  }

  String _AutomationRoleDepartmentUnitDropdownMultiselect = '';
  String get AutomationRoleDepartmentUnitDropdownMultiselect =>
      _AutomationRoleDepartmentUnitDropdownMultiselect;
  set AutomationRoleDepartmentUnitDropdownMultiselect(String value) {
    _AutomationRoleDepartmentUnitDropdownMultiselect = value;
  }

  String _AutomationRoleSubDepartmentDropdownMultiselect = '';
  String get AutomationRoleSubDepartmentDropdownMultiselect =>
      _AutomationRoleSubDepartmentDropdownMultiselect;
  set AutomationRoleSubDepartmentDropdownMultiselect(String value) {
    _AutomationRoleSubDepartmentDropdownMultiselect = value;
  }

  String _AutomationRoleDesignationDropdownMultiselect = '';
  String get AutomationRoleDesignationDropdownMultiselect =>
      _AutomationRoleDesignationDropdownMultiselect;
  set AutomationRoleDesignationDropdownMultiselect(String value) {
    _AutomationRoleDesignationDropdownMultiselect = value;
  }

  String _AutomationRoleGradeDropdownMultiselect = '';
  String get AutomationRoleGradeDropdownMultiselect =>
      _AutomationRoleGradeDropdownMultiselect;
  set AutomationRoleGradeDropdownMultiselect(String value) {
    _AutomationRoleGradeDropdownMultiselect = value;
  }

  String _AutomationRoleLevelDropdownMultiselect = '';
  String get AutomationRoleLevelDropdownMultiselect =>
      _AutomationRoleLevelDropdownMultiselect;
  set AutomationRoleLevelDropdownMultiselect(String value) {
    _AutomationRoleLevelDropdownMultiselect = value;
  }

  String _AutomationRoleRegionDropdownMultiselect = '';
  String get AutomationRoleRegionDropdownMultiselect =>
      _AutomationRoleRegionDropdownMultiselect;
  set AutomationRoleRegionDropdownMultiselect(String value) {
    _AutomationRoleRegionDropdownMultiselect = value;
  }

  String _AutomationRoleBranchDropdownMultiselect = '';
  String get AutomationRoleBranchDropdownMultiselect =>
      _AutomationRoleBranchDropdownMultiselect;
  set AutomationRoleBranchDropdownMultiselect(String value) {
    _AutomationRoleBranchDropdownMultiselect = value;
  }

  String _AutomationRoleSubBranchDropdownMultiselect = '';
  String get AutomationRoleSubBranchDropdownMultiselect =>
      _AutomationRoleSubBranchDropdownMultiselect;
  set AutomationRoleSubBranchDropdownMultiselect(String value) {
    _AutomationRoleSubBranchDropdownMultiselect = value;
  }

  String _AutomationWorkFlowApplicabilityDropDown = '';
  String get AutomationWorkFlowApplicabilityDropDown =>
      _AutomationWorkFlowApplicabilityDropDown;
  set AutomationWorkFlowApplicabilityDropDown(String value) {
    _AutomationWorkFlowApplicabilityDropDown = value;
  }

  int _isDeleteEmploymentType = 0;
  int get isDeleteEmploymentType => _isDeleteEmploymentType;
  set isDeleteEmploymentType(int value) {
    _isDeleteEmploymentType = value;
  }

  int _EmploymentTypeId = 0;
  int get EmploymentTypeId => _EmploymentTypeId;
  set EmploymentTypeId(int value) {
    _EmploymentTypeId = value;
  }

  int _AutomationWorkflowRecruitmentYn = 0;
  int get AutomationWorkflowRecruitmentYn => _AutomationWorkflowRecruitmentYn;
  set AutomationWorkflowRecruitmentYn(int value) {
    _AutomationWorkflowRecruitmentYn = value;
  }

  int _AutomationWorkflowWorkforceYn = 0;
  int get AutomationWorkflowWorkforceYn => _AutomationWorkflowWorkforceYn;
  set AutomationWorkflowWorkforceYn(int value) {
    _AutomationWorkflowWorkforceYn = value;
  }

  int _AutomationWorkflowOfficetimeYn = 0;
  int get AutomationWorkflowOfficetimeYn => _AutomationWorkflowOfficetimeYn;
  set AutomationWorkflowOfficetimeYn(int value) {
    _AutomationWorkflowOfficetimeYn = value;
  }

  int _AutomationWorkflowPayrollYn = 0;
  int get AutomationWorkflowPayrollYn => _AutomationWorkflowPayrollYn;
  set AutomationWorkflowPayrollYn(int value) {
    _AutomationWorkflowPayrollYn = value;
  }

  int _AutomationWorkflowExpenseYn = 0;
  int get AutomationWorkflowExpenseYn => _AutomationWorkflowExpenseYn;
  set AutomationWorkflowExpenseYn(int value) {
    _AutomationWorkflowExpenseYn = value;
  }

  int _AutomationWorkflowPerformanceYn = 0;
  int get AutomationWorkflowPerformanceYn => _AutomationWorkflowPerformanceYn;
  set AutomationWorkflowPerformanceYn(int value) {
    _AutomationWorkflowPerformanceYn = value;
  }

  int _AutomationWorkflowAssetYn = 0;
  int get AutomationWorkflowAssetYn => _AutomationWorkflowAssetYn;
  set AutomationWorkflowAssetYn(int value) {
    _AutomationWorkflowAssetYn = value;
  }

  String _AutomationWorkkFlowNameDropDown = '';
  String get AutomationWorkkFlowNameDropDown =>
      _AutomationWorkkFlowNameDropDown;
  set AutomationWorkkFlowNameDropDown(String value) {
    _AutomationWorkkFlowNameDropDown = value;
  }

  String _AutomationRequestTypeDropDown = '';
  String get AutomationRequestTypeDropDown => _AutomationRequestTypeDropDown;
  set AutomationRequestTypeDropDown(String value) {
    _AutomationRequestTypeDropDown = value;
  }

  String _AutomationWorkflowApplicabilityDropdownMultiSelect = '';
  String get AutomationWorkflowApplicabilityDropdownMultiSelect =>
      _AutomationWorkflowApplicabilityDropdownMultiSelect;
  set AutomationWorkflowApplicabilityDropdownMultiSelect(String value) {
    _AutomationWorkflowApplicabilityDropdownMultiSelect = value;
  }

  String _AutomationWorkflowAdvanceApplicabilityDropdownMultiselect = '';
  String get AutomationWorkflowAdvanceApplicabilityDropdownMultiselect =>
      _AutomationWorkflowAdvanceApplicabilityDropdownMultiselect;
  set AutomationWorkflowAdvanceApplicabilityDropdownMultiselect(String value) {
    _AutomationWorkflowAdvanceApplicabilityDropdownMultiselect = value;
  }

  String _PublicUid = '0';
  String get PublicUid => _PublicUid;
  set PublicUid(String value) {
    _PublicUid = value;
  }

  int _isAutomationWorkFlowEditBtnApplicabilityYN = 0;
  int get isAutomationWorkFlowEditBtnApplicabilityYN =>
      _isAutomationWorkFlowEditBtnApplicabilityYN;
  set isAutomationWorkFlowEditBtnApplicabilityYN(int value) {
    _isAutomationWorkFlowEditBtnApplicabilityYN = value;
  }

  int _isAutomationWorkFlowEditBtnAdvanceApplicabilityYN = 0;
  int get isAutomationWorkFlowEditBtnAdvanceApplicabilityYN =>
      _isAutomationWorkFlowEditBtnAdvanceApplicabilityYN;
  set isAutomationWorkFlowEditBtnAdvanceApplicabilityYN(int value) {
    _isAutomationWorkFlowEditBtnAdvanceApplicabilityYN = value;
  }

  int _isDeleteSettingsShiftPolicy = 0;
  int get isDeleteSettingsShiftPolicy => _isDeleteSettingsShiftPolicy;
  set isDeleteSettingsShiftPolicy(int value) {
    _isDeleteSettingsShiftPolicy = value;
  }

  String _SettingsShiftPolicyPublicUid = '';
  String get SettingsShiftPolicyPublicUid => _SettingsShiftPolicyPublicUid;
  set SettingsShiftPolicyPublicUid(String value) {
    _SettingsShiftPolicyPublicUid = value;
  }

  int _isEditEmploymentDetailsReportingManagerYn = 0;
  int get isEditEmploymentDetailsReportingManagerYn =>
      _isEditEmploymentDetailsReportingManagerYn;
  set isEditEmploymentDetailsReportingManagerYn(int value) {
    _isEditEmploymentDetailsReportingManagerYn = value;
  }

  int _isEditEmploymentDetailsFunctionalManagerYn = 0;
  int get isEditEmploymentDetailsFunctionalManagerYn =>
      _isEditEmploymentDetailsFunctionalManagerYn;
  set isEditEmploymentDetailsFunctionalManagerYn(int value) {
    _isEditEmploymentDetailsFunctionalManagerYn = value;
  }

  String _MultiSelectDropDownLeavePolicyLeaveType = '';
  String get MultiSelectDropDownLeavePolicyLeaveType =>
      _MultiSelectDropDownLeavePolicyLeaveType;
  set MultiSelectDropDownLeavePolicyLeaveType(String value) {
    _MultiSelectDropDownLeavePolicyLeaveType = value;
  }

  int _isEditEmploymentDetailsReportinManager3Yn = 0;
  int get isEditEmploymentDetailsReportinManager3Yn =>
      _isEditEmploymentDetailsReportinManager3Yn;
  set isEditEmploymentDetailsReportinManager3Yn(int value) {
    _isEditEmploymentDetailsReportinManager3Yn = value;
  }

  String _DropdownMultiSelectPayGroupConfigPayComponent = '';
  String get DropdownMultiSelectPayGroupConfigPayComponent =>
      _DropdownMultiSelectPayGroupConfigPayComponent;
  set DropdownMultiSelectPayGroupConfigPayComponent(String value) {
    _DropdownMultiSelectPayGroupConfigPayComponent = value;
  }

  int _isPayGroupComponentEditBtnYn = 0;
  int get isPayGroupComponentEditBtnYn => _isPayGroupComponentEditBtnYn;
  set isPayGroupComponentEditBtnYn(int value) {
    _isPayGroupComponentEditBtnYn = value;
  }

  String _DropdownMultiSelectPayGroupConfigCtcAllowances = '';
  String get DropdownMultiSelectPayGroupConfigCtcAllowances =>
      _DropdownMultiSelectPayGroupConfigCtcAllowances;
  set DropdownMultiSelectPayGroupConfigCtcAllowances(String value) {
    _DropdownMultiSelectPayGroupConfigCtcAllowances = value;
  }

  int _isPayGroupCtcAllowancesEditBtnYn = 0;
  int get isPayGroupCtcAllowancesEditBtnYn => _isPayGroupCtcAllowancesEditBtnYn;
  set isPayGroupCtcAllowancesEditBtnYn(int value) {
    _isPayGroupCtcAllowancesEditBtnYn = value;
  }

  List<dynamic> _grossList = [];
  List<dynamic> get grossList => _grossList;
  set grossList(List<dynamic> value) {
    _grossList = value;
  }

  void addToGrossList(dynamic value) {
    grossList.add(value);
  }

  void removeFromGrossList(dynamic value) {
    grossList.remove(value);
  }

  void removeAtIndexFromGrossList(int index) {
    grossList.removeAt(index);
  }

  void updateGrossListAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    grossList[index] = updateFn(_grossList[index]);
  }

  void insertAtIndexInGrossList(int index, dynamic value) {
    grossList.insert(index, value);
  }

  List<dynamic> _allowancesList = [];
  List<dynamic> get allowancesList => _allowancesList;
  set allowancesList(List<dynamic> value) {
    _allowancesList = value;
  }

  void addToAllowancesList(dynamic value) {
    allowancesList.add(value);
  }

  void removeFromAllowancesList(dynamic value) {
    allowancesList.remove(value);
  }

  void removeAtIndexFromAllowancesList(int index) {
    allowancesList.removeAt(index);
  }

  void updateAllowancesListAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    allowancesList[index] = updateFn(_allowancesList[index]);
  }

  void insertAtIndexInAllowancesList(int index, dynamic value) {
    allowancesList.insert(index, value);
  }

  List<dynamic> _deductionsList = [];
  List<dynamic> get deductionsList => _deductionsList;
  set deductionsList(List<dynamic> value) {
    _deductionsList = value;
  }

  void addToDeductionsList(dynamic value) {
    deductionsList.add(value);
  }

  void removeFromDeductionsList(dynamic value) {
    deductionsList.remove(value);
  }

  void removeAtIndexFromDeductionsList(int index) {
    deductionsList.removeAt(index);
  }

  void updateDeductionsListAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    deductionsList[index] = updateFn(_deductionsList[index]);
  }

  void insertAtIndexInDeductionsList(int index, dynamic value) {
    deductionsList.insert(index, value);
  }

  String _TextFieldEmployeeOtherAllowances = '0';
  String get TextFieldEmployeeOtherAllowances =>
      _TextFieldEmployeeOtherAllowances;
  set TextFieldEmployeeOtherAllowances(String value) {
    _TextFieldEmployeeOtherAllowances = value;
  }

  String _TextFieldEmployeeMonthlyBasic = '0';
  String get TextFieldEmployeeMonthlyBasic => _TextFieldEmployeeMonthlyBasic;
  set TextFieldEmployeeMonthlyBasic(String value) {
    _TextFieldEmployeeMonthlyBasic = value;
  }

  DateTime? _selectedStartDate;
  DateTime? get selectedStartDate => _selectedStartDate;
  set selectedStartDate(DateTime? value) {
    _selectedStartDate = value;
  }

  DateTime? _selectedEndDate;
  DateTime? get selectedEndDate => _selectedEndDate;
  set selectedEndDate(DateTime? value) {
    _selectedEndDate = value;
  }

  String _applicability = '';
  String get applicability => _applicability;
  set applicability(String value) {
    _applicability = value;
  }

  String _advanceApplicability = '';
  String get advanceApplicability => _advanceApplicability;
  set advanceApplicability(String value) {
    _advanceApplicability = value;
  }

  String _UserEmpCode = '0';
  String get UserEmpCode => _UserEmpCode;
  set UserEmpCode(String value) {
    _UserEmpCode = value;
  }

  String _UserCompanyName = '0';
  String get UserCompanyName => _UserCompanyName;
  set UserCompanyName(String value) {
    _UserCompanyName = value;
  }

  int _AttendanceMonth = 0;
  int get AttendanceMonth => _AttendanceMonth;
  set AttendanceMonth(int value) {
    _AttendanceMonth = value;
  }

  String _AttendanceMonthName = '';
  String get AttendanceMonthName => _AttendanceMonthName;
  set AttendanceMonthName(String value) {
    _AttendanceMonthName = value;
  }

  int _AttendanceYear = 0;
  int get AttendanceYear => _AttendanceYear;
  set AttendanceYear(int value) {
    _AttendanceYear = value;
  }

  String _totalMonthlyGrossCalculatedValue = '';
  String get totalMonthlyGrossCalculatedValue =>
      _totalMonthlyGrossCalculatedValue;
  set totalMonthlyGrossCalculatedValue(String value) {
    _totalMonthlyGrossCalculatedValue = value;
  }

  String _totalAnnualGrossCalculatedValue = '';
  String get totalAnnualGrossCalculatedValue =>
      _totalAnnualGrossCalculatedValue;
  set totalAnnualGrossCalculatedValue(String value) {
    _totalAnnualGrossCalculatedValue = value;
  }

  String _totalMonthlyDeductionsCalculatedValue = '';
  String get totalMonthlyDeductionsCalculatedValue =>
      _totalMonthlyDeductionsCalculatedValue;
  set totalMonthlyDeductionsCalculatedValue(String value) {
    _totalMonthlyDeductionsCalculatedValue = value;
  }

  String _totalAnnualDeductionsCalculatedValue = '';
  String get totalAnnualDeductionsCalculatedValue =>
      _totalAnnualDeductionsCalculatedValue;
  set totalAnnualDeductionsCalculatedValue(String value) {
    _totalAnnualDeductionsCalculatedValue = value;
  }

  String _totalMonthlyAllowanceCalculatedValue = '';
  String get totalMonthlyAllowanceCalculatedValue =>
      _totalMonthlyAllowanceCalculatedValue;
  set totalMonthlyAllowanceCalculatedValue(String value) {
    _totalMonthlyAllowanceCalculatedValue = value;
  }

  String _totalAnnualAllowanceCalculatedValue = '';
  String get totalAnnualAllowanceCalculatedValue =>
      _totalAnnualAllowanceCalculatedValue;
  set totalAnnualAllowanceCalculatedValue(String value) {
    _totalAnnualAllowanceCalculatedValue = value;
  }

  int _listRefreshTrigger = 0;
  int get listRefreshTrigger => _listRefreshTrigger;
  set listRefreshTrigger(int value) {
    _listRefreshTrigger = value;
  }

  String _payrollYear = '';
  String get payrollYear => _payrollYear;
  set payrollYear(String value) {
    _payrollYear = value;
  }

  String _payrollMonth = '';
  String get payrollMonth => _payrollMonth;
  set payrollMonth(String value) {
    _payrollMonth = value;
  }

  bool _isPayrollMonthSelected = false;
  bool get isPayrollMonthSelected => _isPayrollMonthSelected;
  set isPayrollMonthSelected(bool value) {
    _isPayrollMonthSelected = value;
  }

  String _attendanceReportMonth = '';
  String get attendanceReportMonth => _attendanceReportMonth;
  set attendanceReportMonth(String value) {
    _attendanceReportMonth = value;
  }

  String _attendanceReportYear = '';
  String get attendanceReportYear => _attendanceReportYear;
  set attendanceReportYear(String value) {
    _attendanceReportYear = value;
  }

  String _attendanceReportCompany = '';
  String get attendanceReportCompany => _attendanceReportCompany;
  set attendanceReportCompany(String value) {
    _attendanceReportCompany = value;
  }

  bool _isShowAttendanceReport = false;
  bool get isShowAttendanceReport => _isShowAttendanceReport;
  set isShowAttendanceReport(bool value) {
    _isShowAttendanceReport = value;
  }

  String _paySlipUrl = '';
  String get paySlipUrl => _paySlipUrl;
  set paySlipUrl(String value) {
    _paySlipUrl = value;
  }

  List<String> _selectedValues = [];
  List<String> get selectedValues => _selectedValues;
  set selectedValues(List<String> value) {
    _selectedValues = value;
  }

  void addToSelectedValues(String value) {
    selectedValues.add(value);
  }

  void removeFromSelectedValues(String value) {
    selectedValues.remove(value);
  }

  void removeAtIndexFromSelectedValues(int index) {
    selectedValues.removeAt(index);
  }

  void updateSelectedValuesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    selectedValues[index] = updateFn(_selectedValues[index]);
  }

  void insertAtIndexInSelectedValues(int index, String value) {
    selectedValues.insert(index, value);
  }

  bool _isCardView = false;
  bool get isCardView => _isCardView;
  set isCardView(bool value) {
    _isCardView = value;
  }

  bool _isGridView = true;
  bool get isGridView => _isGridView;
  set isGridView(bool value) {
    _isGridView = value;
  }

  List<String> _selectedFilteredEmpCodesForSalaryProcess = [];
  List<String> get selectedFilteredEmpCodesForSalaryProcess =>
      _selectedFilteredEmpCodesForSalaryProcess;
  set selectedFilteredEmpCodesForSalaryProcess(List<String> value) {
    _selectedFilteredEmpCodesForSalaryProcess = value;
  }

  void addToSelectedFilteredEmpCodesForSalaryProcess(String value) {
    selectedFilteredEmpCodesForSalaryProcess.add(value);
  }

  void removeFromSelectedFilteredEmpCodesForSalaryProcess(String value) {
    selectedFilteredEmpCodesForSalaryProcess.remove(value);
  }

  void removeAtIndexFromSelectedFilteredEmpCodesForSalaryProcess(int index) {
    selectedFilteredEmpCodesForSalaryProcess.removeAt(index);
  }

  void updateSelectedFilteredEmpCodesForSalaryProcessAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    selectedFilteredEmpCodesForSalaryProcess[index] =
        updateFn(_selectedFilteredEmpCodesForSalaryProcess[index]);
  }

  void insertAtIndexInSelectedFilteredEmpCodesForSalaryProcess(
      int index, String value) {
    selectedFilteredEmpCodesForSalaryProcess.insert(index, value);
  }

  String _EmployeeDirectoryYear = '0';
  String get EmployeeDirectoryYear => _EmployeeDirectoryYear;
  set EmployeeDirectoryYear(String value) {
    _EmployeeDirectoryYear = value;
  }

  bool _isEmployeeDirectoryContainerCTC = true;
  bool get isEmployeeDirectoryContainerCTC => _isEmployeeDirectoryContainerCTC;
  set isEmployeeDirectoryContainerCTC(bool value) {
    _isEmployeeDirectoryContainerCTC = value;
  }

  String _EmployeeDirectorySalaryRevisionMonth = 'NA';
  String get EmployeeDirectorySalaryRevisionMonth =>
      _EmployeeDirectorySalaryRevisionMonth;
  set EmployeeDirectorySalaryRevisionMonth(String value) {
    _EmployeeDirectorySalaryRevisionMonth = value;
  }

  String _EmployeeDirectoryArrearWithEffectFrom = '';
  String get EmployeeDirectoryArrearWithEffectFrom =>
      _EmployeeDirectoryArrearWithEffectFrom;
  set EmployeeDirectoryArrearWithEffectFrom(String value) {
    _EmployeeDirectoryArrearWithEffectFrom = value;
  }

  String _EmployeeDirectoryPayGroup = '';
  String get EmployeeDirectoryPayGroup => _EmployeeDirectoryPayGroup;
  set EmployeeDirectoryPayGroup(String value) {
    _EmployeeDirectoryPayGroup = value;
  }

  String _EmployeeDirectoryCtc = '0';
  String get EmployeeDirectoryCtc => _EmployeeDirectoryCtc;
  set EmployeeDirectoryCtc(String value) {
    _EmployeeDirectoryCtc = value;
  }

  String _EmployeeDirectoryMonthlyBasic = '0';
  String get EmployeeDirectoryMonthlyBasic => _EmployeeDirectoryMonthlyBasic;
  set EmployeeDirectoryMonthlyBasic(String value) {
    _EmployeeDirectoryMonthlyBasic = value;
  }

  String _EmployeeDirectoryPerformanceBonus = '0';
  String get EmployeeDirectoryPerformanceBonus =>
      _EmployeeDirectoryPerformanceBonus;
  set EmployeeDirectoryPerformanceBonus(String value) {
    _EmployeeDirectoryPerformanceBonus = value;
  }

  String _EmployeeDirectoryLeaveOnGross = '0';
  String get EmployeeDirectoryLeaveOnGross => _EmployeeDirectoryLeaveOnGross;
  set EmployeeDirectoryLeaveOnGross(String value) {
    _EmployeeDirectoryLeaveOnGross = value;
  }

  bool _isEmployeeDirectoryEditable = false;
  bool get isEmployeeDirectoryEditable => _isEmployeeDirectoryEditable;
  set isEmployeeDirectoryEditable(bool value) {
    _isEmployeeDirectoryEditable = value;
  }

  String _FmsCompanyName = '';
  String get FmsCompanyName => _FmsCompanyName;
  set FmsCompanyName(String value) {
    _FmsCompanyName = value;
  }

  String _FmsEmployeeName = '';
  String get FmsEmployeeName => _FmsEmployeeName;
  set FmsEmployeeName(String value) {
    _FmsEmployeeName = value;
  }

  final _queryCacheDocumentsManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheDocuments({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheDocumentsManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheDocumentsCache() => _queryCacheDocumentsManager.clear();
  void clearQueryCacheDocumentsCacheKey(String? uniqueKey) =>
      _queryCacheDocumentsManager.clearRequest(uniqueKey);

  final _queryCacheLeaveTypeManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheLeaveType({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheLeaveTypeManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheLeaveTypeCache() => _queryCacheLeaveTypeManager.clear();
  void clearQueryCacheLeaveTypeCacheKey(String? uniqueKey) =>
      _queryCacheLeaveTypeManager.clearRequest(uniqueKey);

  final _queryCacheGroupCompanyManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheGroupCompany({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheGroupCompanyManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheGroupCompanyCache() =>
      _queryCacheGroupCompanyManager.clear();
  void clearQueryCacheGroupCompanyCacheKey(String? uniqueKey) =>
      _queryCacheGroupCompanyManager.clearRequest(uniqueKey);

  final _queryCacheEmployeeDetailsDirectoryManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheEmployeeDetailsDirectory({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheEmployeeDetailsDirectoryManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheEmployeeDetailsDirectoryCache() =>
      _queryCacheEmployeeDetailsDirectoryManager.clear();
  void clearQueryCacheEmployeeDetailsDirectoryCacheKey(String? uniqueKey) =>
      _queryCacheEmployeeDetailsDirectoryManager.clearRequest(uniqueKey);

  final _queryCacheLeaveTypeListViewManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheLeaveTypeListView({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheLeaveTypeListViewManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheLeaveTypeListViewCache() =>
      _queryCacheLeaveTypeListViewManager.clear();
  void clearQueryCacheLeaveTypeListViewCacheKey(String? uniqueKey) =>
      _queryCacheLeaveTypeListViewManager.clearRequest(uniqueKey);

  final _queryCacheEmployeeCodeDataManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheEmployeeCodeData({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheEmployeeCodeDataManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheEmployeeCodeDataCache() =>
      _queryCacheEmployeeCodeDataManager.clear();
  void clearQueryCacheEmployeeCodeDataCacheKey(String? uniqueKey) =>
      _queryCacheEmployeeCodeDataManager.clearRequest(uniqueKey);

  final _queryCacheLeaveTypeFullConfigurationManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheLeaveTypeFullConfiguration({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheLeaveTypeFullConfigurationManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheLeaveTypeFullConfigurationCache() =>
      _queryCacheLeaveTypeFullConfigurationManager.clear();
  void clearQueryCacheLeaveTypeFullConfigurationCacheKey(String? uniqueKey) =>
      _queryCacheLeaveTypeFullConfigurationManager.clearRequest(uniqueKey);

  final _queryCacheAttendanceListManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheAttendanceList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheAttendanceListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheAttendanceListCache() =>
      _queryCacheAttendanceListManager.clear();
  void clearQueryCacheAttendanceListCacheKey(String? uniqueKey) =>
      _queryCacheAttendanceListManager.clearRequest(uniqueKey);

  final _queryCacheWeeklyScheduleListManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheWeeklyScheduleList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheWeeklyScheduleListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheWeeklyScheduleListCache() =>
      _queryCacheWeeklyScheduleListManager.clear();
  void clearQueryCacheWeeklyScheduleListCacheKey(String? uniqueKey) =>
      _queryCacheWeeklyScheduleListManager.clearRequest(uniqueKey);

  final _queryCacheCompanyWiseHolidayListManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheCompanyWiseHolidayList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheCompanyWiseHolidayListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheCompanyWiseHolidayListCache() =>
      _queryCacheCompanyWiseHolidayListManager.clear();
  void clearQueryCacheCompanyWiseHolidayListCacheKey(String? uniqueKey) =>
      _queryCacheCompanyWiseHolidayListManager.clearRequest(uniqueKey);

  final _queryCacheLeaveRequestListsByAdmiManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheLeaveRequestListsByAdmi({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheLeaveRequestListsByAdmiManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheLeaveRequestListsByAdmiCache() =>
      _queryCacheLeaveRequestListsByAdmiManager.clear();
  void clearQueryCacheLeaveRequestListsByAdmiCacheKey(String? uniqueKey) =>
      _queryCacheLeaveRequestListsByAdmiManager.clearRequest(uniqueKey);

  final _queryCachePayrollEmpListViewManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCachePayrollEmpListView({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCachePayrollEmpListViewManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCachePayrollEmpListViewCache() =>
      _queryCachePayrollEmpListViewManager.clear();
  void clearQueryCachePayrollEmpListViewCacheKey(String? uniqueKey) =>
      _queryCachePayrollEmpListViewManager.clearRequest(uniqueKey);

  final _queryCacheShiftMappingCompanyListManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCacheShiftMappingCompanyList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCacheShiftMappingCompanyListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCacheShiftMappingCompanyListCache() =>
      _queryCacheShiftMappingCompanyListManager.clear();
  void clearQueryCacheShiftMappingCompanyListCacheKey(String? uniqueKey) =>
      _queryCacheShiftMappingCompanyListManager.clearRequest(uniqueKey);

  final _queryCachePostNewsManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> queryCachePostNews({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _queryCachePostNewsManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQueryCachePostNewsCache() => _queryCachePostNewsManager.clear();
  void clearQueryCachePostNewsCacheKey(String? uniqueKey) =>
      _queryCachePostNewsManager.clearRequest(uniqueKey);
}
