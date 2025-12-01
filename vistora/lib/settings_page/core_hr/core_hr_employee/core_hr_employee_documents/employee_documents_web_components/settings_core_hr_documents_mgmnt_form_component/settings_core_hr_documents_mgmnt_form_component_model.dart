import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/upload_data.dart';
import '/settings_page/core_hr/core_hr_employee/core_hr_employee_documents/employee_documents_common_components/add_field_list_component/add_field_list_component_widget.dart';
import '/settings_page/core_hr/core_hr_employee/core_hr_employee_documents/employee_documents_common_components/add_form_list/add_form_list_widget.dart';
import '/settings_page/core_hr/core_hr_employee/core_hr_employee_documents/employee_documents_common_components/document_type_component/document_type_component_widget.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'settings_core_hr_documents_mgmnt_form_component_widget.dart'
    show SettingsCoreHrDocumentsMgmntFormComponentWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SettingsCoreHrDocumentsMgmntFormComponentModel
    extends FlutterFlowModel<SettingsCoreHrDocumentsMgmntFormComponentWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for txtfldName widget.
  FocusNode? txtfldNameFocusNode;
  TextEditingController? txtfldNameTextController;
  String? Function(BuildContext, String?)? txtfldNameTextControllerValidator;
  String? _txtfldNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Document  Name is required';
    }

    return null;
  }

  // State field(s) for DropDownDocType widget.
  String? dropDownDocTypeValue;
  FormFieldController<String>? dropDownDocTypeValueController;
  // State field(s) for RadioButtonTrackYN widget.
  FormFieldController<String>? radioButtonTrackYNValueController;
  // State field(s) for ChckBoxCandViewYN widget.
  bool? chckBoxCandViewYNValue;
  // State field(s) for ChckBoxEmpViewYN widget.
  bool? chckBoxEmpViewYNValue;
  // State field(s) for ChckBoxMandatoryEmpYN widget.
  bool? chckBoxMandatoryEmpYNValue;
  // State field(s) for ChckMandatoryToConvertEmpYN widget.
  bool? chckMandatoryToConvertEmpYNValue;
  // State field(s) for ChckBoxCandEditYN widget.
  bool? chckBoxCandEditYNValue;
  // State field(s) for ChckBoxEmpEditYN widget.
  bool? chckBoxEmpEditYNValue;
  // State field(s) for ChckBoxMandatoyrCandidateYN widget.
  bool? chckBoxMandatoyrCandidateYNValue;
  // State field(s) for ChckBoxMandatoryUpcomingJoinYN widget.
  bool? chckBoxMandatoryUpcomingJoinYNValue;
  // State field(s) for DropDownFormList widget.
  String? dropDownFormListValue;
  FormFieldController<String>? dropDownFormListValueController;
  // State field(s) for DropDownFieldList widget.
  String? dropDownFieldListValue;
  FormFieldController<String>? dropDownFieldListValueController;
  bool isDataUploading_uploadDataRpw = false;
  FFUploadedFile uploadedLocalFile_uploadDataRpw =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Backend Call - API (AddDocuments)] action in ButtonAdd widget.
  ApiCallResponse? apiResultgeh;
  // Stores action output result for [Backend Call - API (EmployeeUpdateDocument)] action in ButtonUpdate widget.
  ApiCallResponse? apiResultc8u;

  @override
  void initState(BuildContext context) {
    txtfldNameTextControllerValidator = _txtfldNameTextControllerValidator;
  }

  @override
  void dispose() {
    txtfldNameFocusNode?.dispose();
    txtfldNameTextController?.dispose();
  }

  /// Additional helper methods.
  String? get radioButtonTrackYNValue =>
      radioButtonTrackYNValueController?.value;
}
