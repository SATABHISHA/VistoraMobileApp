import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_page/core_hr/core_hr_bank_payment/bank_common_components/bank_challan_report_name_component/bank_challan_report_name_component_widget.dart';
import '/settings_page/core_hr/core_hr_bank_payment/bank_common_components/bank_name_component/bank_name_component_widget.dart';
import 'dart:ui';
import 'bank_acount_details_component_widget.dart'
    show BankAcountDetailsComponentWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class BankAcountDetailsComponentModel
    extends FlutterFlowModel<BankAcountDetailsComponentWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for DropDownBankName widget.
  String? dropDownBankNameValue;
  FormFieldController<String>? dropDownBankNameValueController;
  // State field(s) for TxtFldAliasName widget.
  FocusNode? txtFldAliasNameFocusNode;
  TextEditingController? txtFldAliasNameTextController;
  String? Function(BuildContext, String?)?
      txtFldAliasNameTextControllerValidator;
  String? _txtFldAliasNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for TxtFldAccNo widget.
  FocusNode? txtFldAccNoFocusNode;
  TextEditingController? txtFldAccNoTextController;
  String? Function(BuildContext, String?)? txtFldAccNoTextControllerValidator;
  String? _txtFldAccNoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for RadioButton widget.
  FormFieldController<String>? radioButtonValueController;
  // State field(s) for DropDownBankChallanReport widget.
  String? dropDownBankChallanReportValue;
  FormFieldController<String>? dropDownBankChallanReportValueController;
  // State field(s) for DropDownTransactionType widget.
  String? dropDownTransactionTypeValue;
  FormFieldController<String>? dropDownTransactionTypeValueController;
  // State field(s) for TxtFldBranchName widget.
  FocusNode? txtFldBranchNameFocusNode;
  TextEditingController? txtFldBranchNameTextController;
  String? Function(BuildContext, String?)?
      txtFldBranchNameTextControllerValidator;
  String? _txtFldBranchNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for TstFldBsrCode widget.
  FocusNode? tstFldBsrCodeFocusNode;
  TextEditingController? tstFldBsrCodeTextController;
  String? Function(BuildContext, String?)? tstFldBsrCodeTextControllerValidator;
  String? _tstFldBsrCodeTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for TxtFldIfscCode widget.
  FocusNode? txtFldIfscCodeFocusNode;
  TextEditingController? txtFldIfscCodeTextController;
  String? Function(BuildContext, String?)?
      txtFldIfscCodeTextControllerValidator;
  String? _txtFldIfscCodeTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for TxtFldIMicrCode widget.
  FocusNode? txtFldIMicrCodeFocusNode;
  TextEditingController? txtFldIMicrCodeTextController;
  String? Function(BuildContext, String?)?
      txtFldIMicrCodeTextControllerValidator;
  // State field(s) for TxtFldIbanNo widget.
  FocusNode? txtFldIbanNoFocusNode;
  TextEditingController? txtFldIbanNoTextController;
  String? Function(BuildContext, String?)? txtFldIbanNoTextControllerValidator;
  // State field(s) for TxtFldLocation widget.
  FocusNode? txtFldLocationFocusNode;
  TextEditingController? txtFldLocationTextController;
  String? Function(BuildContext, String?)?
      txtFldLocationTextControllerValidator;
  // State field(s) for TxtFldAddress widget.
  FocusNode? txtFldAddressFocusNode;
  TextEditingController? txtFldAddressTextController;
  String? Function(BuildContext, String?)? txtFldAddressTextControllerValidator;
  // Stores action output result for [Backend Call - API (AddPaymentbankDetails)] action in Container widget.
  ApiCallResponse? apiResultfvq;
  // Stores action output result for [Backend Call - API (UpdatePaymentBankDetails)] action in ContainerUpdate widget.
  ApiCallResponse? apiResultUpdateBank;

  @override
  void initState(BuildContext context) {
    txtFldAliasNameTextControllerValidator =
        _txtFldAliasNameTextControllerValidator;
    txtFldAccNoTextControllerValidator = _txtFldAccNoTextControllerValidator;
    txtFldBranchNameTextControllerValidator =
        _txtFldBranchNameTextControllerValidator;
    tstFldBsrCodeTextControllerValidator =
        _tstFldBsrCodeTextControllerValidator;
    txtFldIfscCodeTextControllerValidator =
        _txtFldIfscCodeTextControllerValidator;
  }

  @override
  void dispose() {
    txtFldAliasNameFocusNode?.dispose();
    txtFldAliasNameTextController?.dispose();

    txtFldAccNoFocusNode?.dispose();
    txtFldAccNoTextController?.dispose();

    txtFldBranchNameFocusNode?.dispose();
    txtFldBranchNameTextController?.dispose();

    tstFldBsrCodeFocusNode?.dispose();
    tstFldBsrCodeTextController?.dispose();

    txtFldIfscCodeFocusNode?.dispose();
    txtFldIfscCodeTextController?.dispose();

    txtFldIMicrCodeFocusNode?.dispose();
    txtFldIMicrCodeTextController?.dispose();

    txtFldIbanNoFocusNode?.dispose();
    txtFldIbanNoTextController?.dispose();

    txtFldLocationFocusNode?.dispose();
    txtFldLocationTextController?.dispose();

    txtFldAddressFocusNode?.dispose();
    txtFldAddressTextController?.dispose();
  }

  /// Additional helper methods.
  String? get radioButtonValue => radioButtonValueController?.value;
}
