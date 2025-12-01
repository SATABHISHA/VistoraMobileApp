import '/backend/api_requests/api_calls.dart';
import '/common_components/component_update_alert/component_update_alert_widget.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/common_components/successful_update_component/successful_update_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'employee_details_bank_info_component_model.dart';
export 'employee_details_bank_info_component_model.dart';

class EmployeeDetailsBankInfoComponentWidget extends StatefulWidget {
  const EmployeeDetailsBankInfoComponentWidget({super.key});

  @override
  State<EmployeeDetailsBankInfoComponentWidget> createState() =>
      _EmployeeDetailsBankInfoComponentWidgetState();
}

class _EmployeeDetailsBankInfoComponentWidgetState
    extends State<EmployeeDetailsBankInfoComponentWidget> {
  late EmployeeDetailsBankInfoComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model =
        createModel(context, () => EmployeeDetailsBankInfoComponentModel());

    _model.textFieldSalaryBankNameFocusNode ??= FocusNode();

    _model.textFieldSalaryBranchNameFocusNode ??= FocusNode();

    _model.textFieldSalaryIFSCCodeFocusNode ??= FocusNode();

    _model.textFieldSalaryAccountNumberFocusNode ??= FocusNode();

    _model.textFieldReimbBankNameFocusNode ??= FocusNode();

    _model.textFieldReimbBranchNameFocusNode ??= FocusNode();

    _model.textFieldReimbIFSCCodeFocusNode ??= FocusNode();

    _model.textFieldReimbAccountNumberFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return FutureBuilder<ApiCallResponse>(
      future:
          VistoraEmployeeApiGroup.checkEmployeeBankDetailsExistsOrNotCall.call(
        corpId: FFAppState().CorpId,
        empcode: FFAppState().EmpDetailsEmpCode,
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Center(
            child: SizedBox(
              width: 50.0,
              height: 50.0,
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  FlutterFlowTheme.of(context).primary,
                ),
              ),
            ),
          );
        }
        final containerCheckEmployeeBankDetailsExistsOrNotResponse =
            snapshot.data!;

        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFF6F6F8), Color(0xFFC6F4CA)],
              stops: [0.0, 1.0],
              begin: AlignmentDirectional(0.0, -1.0),
              end: AlignmentDirectional(0, 1.0),
            ),
          ),
          child: FutureBuilder<ApiCallResponse>(
            future: VistoraEmployeeApiGroup.fetchEmployeeBankDetailsCall.call(
              corpId: FFAppState().CorpId,
              empcode: FFAppState().EmpDetailsEmpCode,
            ),
            builder: (context, snapshot) {
              // Customize what your widget looks like when it's loading.
              if (!snapshot.hasData) {
                return Center(
                  child: SizedBox(
                    width: 50.0,
                    height: 50.0,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        FlutterFlowTheme.of(context).primary,
                      ),
                    ),
                  ),
                );
              }
              final columnFetchEmployeeBankDetailsResponse = snapshot.data!;

              return SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Form(
                      key: _model.formKey,
                      autovalidateMode: AutovalidateMode.disabled,
                      child: Padding(
                        padding: EdgeInsets.all(20.0),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Color(0xFFF3E5F5),
                            borderRadius: BorderRadius.circular(16.0),
                            border: Border.all(
                              color: Colors.purple,
                              width: 2.0,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.account_balance_rounded,
                                      color: Color(0xFF673AB7),
                                      size: 28.0,
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          12.0, 0.0, 12.0, 0.0),
                                      child: Text(
                                        'Bank Information',
                                        style: FlutterFlowTheme.of(context)
                                            .headlineMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight: FontWeight.bold,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .headlineMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF673AB7),
                                              fontSize: 24.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                                Column(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    FlutterFlowDropDown<String>(
                                      controller: _model
                                              .dropDownSalaryPayModeValueController ??=
                                          FormFieldController<String>(
                                        _model.dropDownSalaryPayModeValue ??=
                                            (VistoraEmployeeApiGroup
                                                                .fetchEmployeeBankDetailsCall
                                                                .data(
                                                              columnFetchEmployeeBankDetailsResponse
                                                                  .jsonBody,
                                                            ) !=
                                                            null &&
                                                        (VistoraEmployeeApiGroup
                                                                .fetchEmployeeBankDetailsCall
                                                                .data(
                                                          columnFetchEmployeeBankDetailsResponse
                                                              .jsonBody,
                                                        ))!
                                                            .isNotEmpty) !=
                                                    null
                                                ? VistoraEmployeeApiGroup
                                                    .fetchEmployeeBankDetailsCall
                                                    .slryPayMode(
                                                    columnFetchEmployeeBankDetailsResponse
                                                        .jsonBody,
                                                  )
                                                : '',
                                      ),
                                      options: [
                                        'Online Bank Transfer',
                                        'Cash',
                                        'Cheque'
                                      ],
                                      onChanged: (val) => safeSetState(() =>
                                          _model.dropDownSalaryPayModeValue =
                                              val),
                                      width: double.infinity,
                                      height: 56.0,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.readexPro(
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: Color(0xFF14181B),
                                            fontSize: 16.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                      hintText: 'Select Salary Pay Mode',
                                      icon: Icon(
                                        Icons.keyboard_arrow_down_rounded,
                                        color: Colors.green,
                                        size: 24.0,
                                      ),
                                      fillColor: Colors.white,
                                      elevation: 2.0,
                                      borderColor: Colors.green,
                                      borderWidth: 2.0,
                                      borderRadius: 12.0,
                                      margin: EdgeInsetsDirectional.fromSTEB(
                                          10.0, 0.0, 0.0, 0.0),
                                      hidesUnderline: true,
                                      isSearchable: false,
                                      isMultiSelect: false,
                                    ),
                                    Container(
                                      width: double.infinity,
                                      child: TextFormField(
                                        controller: _model
                                                .textFieldSalaryBankNameTextController ??=
                                            TextEditingController(
                                          text: (VistoraEmployeeApiGroup
                                                              .fetchEmployeeBankDetailsCall
                                                              .data(
                                                            columnFetchEmployeeBankDetailsResponse
                                                                .jsonBody,
                                                          ) !=
                                                          null &&
                                                      (VistoraEmployeeApiGroup
                                                              .fetchEmployeeBankDetailsCall
                                                              .data(
                                                        columnFetchEmployeeBankDetailsResponse
                                                            .jsonBody,
                                                      ))!
                                                          .isNotEmpty) !=
                                                  null
                                              ? VistoraEmployeeApiGroup
                                                  .fetchEmployeeBankDetailsCall
                                                  .slryBankName(
                                                  columnFetchEmployeeBankDetailsResponse
                                                      .jsonBody,
                                                )
                                              : '',
                                        ),
                                        focusNode: _model
                                            .textFieldSalaryBankNameFocusNode,
                                        autofocus: false,
                                        textInputAction: TextInputAction.next,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText: 'Salary Bank Name',
                                          labelStyle: FlutterFlowTheme.of(
                                                  context)
                                              .labelMedium
                                              .override(
                                                font: GoogleFonts.readexPro(
                                                  fontWeight: FontWeight.w500,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelMedium
                                                          .fontStyle,
                                                ),
                                                color: Color(0xFF57636C),
                                                fontSize: 14.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w500,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                          hintText: 'Enter Salary Bank Name',
                                          hintStyle: FlutterFlowTheme.of(
                                                  context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.readexPro(
                                                  fontWeight: FontWeight.normal,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color: Color(0xFF57636C),
                                                fontSize: 14.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.normal,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Colors.blue,
                                              width: 2.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Colors.blue,
                                              width: 2.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFFFF5963),
                                              width: 2.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFFFF5963),
                                              width: 2.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                          ),
                                          filled: true,
                                          fillColor: Colors.white,
                                          contentPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  16.0, 16.0, 16.0, 16.0),
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.readexPro(
                                                fontWeight: FontWeight.normal,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF14181B),
                                              fontSize: 16.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.normal,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                        validator: _model
                                            .textFieldSalaryBankNameTextControllerValidator
                                            .asValidator(context),
                                      ),
                                    ),
                                    Container(
                                      width: double.infinity,
                                      child: TextFormField(
                                        controller: _model
                                                .textFieldSalaryBranchNameTextController ??=
                                            TextEditingController(
                                          text: (VistoraEmployeeApiGroup
                                                              .fetchEmployeeBankDetailsCall
                                                              .data(
                                                            columnFetchEmployeeBankDetailsResponse
                                                                .jsonBody,
                                                          ) !=
                                                          null &&
                                                      (VistoraEmployeeApiGroup
                                                              .fetchEmployeeBankDetailsCall
                                                              .data(
                                                        columnFetchEmployeeBankDetailsResponse
                                                            .jsonBody,
                                                      ))!
                                                          .isNotEmpty) !=
                                                  null
                                              ? VistoraEmployeeApiGroup
                                                  .fetchEmployeeBankDetailsCall
                                                  .slryBranchName(
                                                  columnFetchEmployeeBankDetailsResponse
                                                      .jsonBody,
                                                )
                                              : '',
                                        ),
                                        focusNode: _model
                                            .textFieldSalaryBranchNameFocusNode,
                                        autofocus: false,
                                        textInputAction: TextInputAction.next,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText: 'Salary Branch Name',
                                          labelStyle: FlutterFlowTheme.of(
                                                  context)
                                              .labelMedium
                                              .override(
                                                font: GoogleFonts.readexPro(
                                                  fontWeight: FontWeight.w500,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelMedium
                                                          .fontStyle,
                                                ),
                                                color: Color(0xFF57636C),
                                                fontSize: 14.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w500,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                          hintText: 'Enter Salary Branch Name',
                                          hintStyle: FlutterFlowTheme.of(
                                                  context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.readexPro(
                                                  fontWeight: FontWeight.normal,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color: Color(0xFF57636C),
                                                fontSize: 14.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.normal,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Colors.orange,
                                              width: 2.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Colors.orange,
                                              width: 2.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFFFF5963),
                                              width: 2.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFFFF5963),
                                              width: 2.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                          ),
                                          filled: true,
                                          fillColor: Colors.white,
                                          contentPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  16.0, 16.0, 16.0, 16.0),
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.readexPro(
                                                fontWeight: FontWeight.normal,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF14181B),
                                              fontSize: 16.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.normal,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                        validator: _model
                                            .textFieldSalaryBranchNameTextControllerValidator
                                            .asValidator(context),
                                      ),
                                    ),
                                    Container(
                                      width: double.infinity,
                                      child: TextFormField(
                                        controller: _model
                                                .textFieldSalaryIFSCCodeTextController ??=
                                            TextEditingController(
                                          text: (VistoraEmployeeApiGroup
                                                              .fetchEmployeeBankDetailsCall
                                                              .data(
                                                            columnFetchEmployeeBankDetailsResponse
                                                                .jsonBody,
                                                          ) !=
                                                          null &&
                                                      (VistoraEmployeeApiGroup
                                                              .fetchEmployeeBankDetailsCall
                                                              .data(
                                                        columnFetchEmployeeBankDetailsResponse
                                                            .jsonBody,
                                                      ))!
                                                          .isNotEmpty) !=
                                                  null
                                              ? VistoraEmployeeApiGroup
                                                  .fetchEmployeeBankDetailsCall
                                                  .slryIFSCCode(
                                                  columnFetchEmployeeBankDetailsResponse
                                                      .jsonBody,
                                                )
                                              : '',
                                        ),
                                        focusNode: _model
                                            .textFieldSalaryIFSCCodeFocusNode,
                                        autofocus: false,
                                        textInputAction: TextInputAction.next,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText: 'Salary IFSC Code',
                                          labelStyle: FlutterFlowTheme.of(
                                                  context)
                                              .labelMedium
                                              .override(
                                                font: GoogleFonts.readexPro(
                                                  fontWeight: FontWeight.w500,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelMedium
                                                          .fontStyle,
                                                ),
                                                color: Color(0xFF57636C),
                                                fontSize: 14.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w500,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                          hintText: 'Enter Salary IFSC Code',
                                          hintStyle: FlutterFlowTheme.of(
                                                  context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.readexPro(
                                                  fontWeight: FontWeight.normal,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color: Color(0xFF57636C),
                                                fontSize: 14.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.normal,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFFE91E63),
                                              width: 2.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFFE91E63),
                                              width: 2.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFFFF5963),
                                              width: 2.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFFFF5963),
                                              width: 2.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                          ),
                                          filled: true,
                                          fillColor: Colors.white,
                                          contentPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  16.0, 16.0, 16.0, 16.0),
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.readexPro(
                                                fontWeight: FontWeight.normal,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF14181B),
                                              fontSize: 16.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.normal,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                        validator: _model
                                            .textFieldSalaryIFSCCodeTextControllerValidator
                                            .asValidator(context),
                                      ),
                                    ),
                                    Container(
                                      width: double.infinity,
                                      child: TextFormField(
                                        controller: _model
                                                .textFieldSalaryAccountNumberTextController ??=
                                            TextEditingController(
                                          text: (VistoraEmployeeApiGroup
                                                              .fetchEmployeeBankDetailsCall
                                                              .data(
                                                            columnFetchEmployeeBankDetailsResponse
                                                                .jsonBody,
                                                          ) !=
                                                          null &&
                                                      (VistoraEmployeeApiGroup
                                                              .fetchEmployeeBankDetailsCall
                                                              .data(
                                                        columnFetchEmployeeBankDetailsResponse
                                                            .jsonBody,
                                                      ))!
                                                          .isNotEmpty) !=
                                                  null
                                              ? VistoraEmployeeApiGroup
                                                  .fetchEmployeeBankDetailsCall
                                                  .slryAcntNo(
                                                  columnFetchEmployeeBankDetailsResponse
                                                      .jsonBody,
                                                )
                                              : '',
                                        ),
                                        focusNode: _model
                                            .textFieldSalaryAccountNumberFocusNode,
                                        autofocus: false,
                                        textInputAction: TextInputAction.next,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText: 'Salary Account Number',
                                          labelStyle: FlutterFlowTheme.of(
                                                  context)
                                              .labelMedium
                                              .override(
                                                font: GoogleFonts.readexPro(
                                                  fontWeight: FontWeight.w500,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelMedium
                                                          .fontStyle,
                                                ),
                                                color: Color(0xFF57636C),
                                                fontSize: 14.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w500,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                          hintText:
                                              'Enter Salary Account Number',
                                          hintStyle: FlutterFlowTheme.of(
                                                  context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.readexPro(
                                                  fontWeight: FontWeight.normal,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color: Color(0xFF57636C),
                                                fontSize: 14.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.normal,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFF00BCD4),
                                              width: 2.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFF00BCD4),
                                              width: 2.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFFFF5963),
                                              width: 2.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFFFF5963),
                                              width: 2.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                          ),
                                          filled: true,
                                          fillColor: Colors.white,
                                          contentPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  16.0, 16.0, 16.0, 16.0),
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.readexPro(
                                                fontWeight: FontWeight.normal,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF14181B),
                                              fontSize: 16.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.normal,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                        keyboardType: TextInputType.number,
                                        validator: _model
                                            .textFieldSalaryAccountNumberTextControllerValidator
                                            .asValidator(context),
                                      ),
                                    ),
                                  ].divide(SizedBox(height: 16.0)),
                                ),
                              ].divide(SizedBox(height: 20.0)),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(20.0),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(0xFFE8F5E8),
                          borderRadius: BorderRadius.circular(16.0),
                          border: Border.all(
                            color: Colors.green,
                            width: 2.0,
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.receipt_long_rounded,
                                    color: Color(0xFF388E3C),
                                    size: 28.0,
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        12.0, 0.0, 12.0, 0.0),
                                    child: Text(
                                      'Reimbursement',
                                      style: FlutterFlowTheme.of(context)
                                          .headlineMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineMedium
                                                      .fontStyle,
                                            ),
                                            color: Color(0xFF388E3C),
                                            fontSize: 24.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .headlineMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Theme(
                                    data: ThemeData(
                                      checkboxTheme: CheckboxThemeData(
                                        visualDensity: VisualDensity.compact,
                                        materialTapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                      ),
                                      unselectedWidgetColor: Color(0xFF57636C),
                                    ),
                                    child: Checkbox(
                                      value: _model
                                              .checkboxSameAsSalaryValue ??=
                                          (VistoraEmployeeApiGroup
                                                      .fetchEmployeeBankDetailsCall
                                                      .status(
                                                    columnFetchEmployeeBankDetailsResponse
                                                        .jsonBody,
                                                  ) ==
                                                  true) &&
                                              (VistoraEmployeeApiGroup
                                                      .fetchEmployeeBankDetailsCall
                                                      .sameassalaryyn(
                                                    columnFetchEmployeeBankDetailsResponse
                                                        .jsonBody,
                                                  ) ==
                                                  1),
                                      onChanged: (newValue) async {
                                        safeSetState(() =>
                                            _model.checkboxSameAsSalaryValue =
                                                newValue!);
                                      },
                                      side: (Color(0xFF57636C) != null)
                                          ? BorderSide(
                                              width: 2,
                                              color: Color(0xFF57636C)!,
                                            )
                                          : null,
                                      activeColor: Colors.green,
                                      checkColor: Colors.white,
                                    ),
                                  ),
                                  Text(
                                    'Same as Salary',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.readexPro(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: Color(0xFF388E3C),
                                          fontSize: 16.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ].divide(SizedBox(width: 12.0)),
                              ),
                              Column(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  FlutterFlowDropDown<String>(
                                    controller: _model
                                            .dropDownReimbPayModeValueController ??=
                                        FormFieldController<String>(
                                      _model.dropDownReimbPayModeValue ??=
                                          (VistoraEmployeeApiGroup
                                                              .fetchEmployeeBankDetailsCall
                                                              .data(
                                                            columnFetchEmployeeBankDetailsResponse
                                                                .jsonBody,
                                                          ) !=
                                                          null &&
                                                      (VistoraEmployeeApiGroup
                                                              .fetchEmployeeBankDetailsCall
                                                              .data(
                                                        columnFetchEmployeeBankDetailsResponse
                                                            .jsonBody,
                                                      ))!
                                                          .isNotEmpty) !=
                                                  null
                                              ? VistoraEmployeeApiGroup
                                                  .fetchEmployeeBankDetailsCall
                                                  .rimbPayMode(
                                                  columnFetchEmployeeBankDetailsResponse
                                                      .jsonBody,
                                                )
                                              : '',
                                    ),
                                    options: [
                                      'Bank Transfer',
                                      'Cash',
                                      'Cheque'
                                    ],
                                    onChanged: (val) => safeSetState(() =>
                                        _model.dropDownReimbPayModeValue = val),
                                    width: double.infinity,
                                    height: 56.0,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.readexPro(
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: Color(0xFF14181B),
                                          fontSize: 16.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w500,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                    hintText: 'Select Reimbursement Pay Mode',
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: Color(0xFFFF5722),
                                      size: 24.0,
                                    ),
                                    fillColor: Colors.white,
                                    elevation: 2.0,
                                    borderColor: Color(0xFFFF5722),
                                    borderWidth: 2.0,
                                    borderRadius: 12.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        10.0, 0.0, 0.0, 0.0),
                                    hidesUnderline: true,
                                    disabled:
                                        _model.checkboxSameAsSalaryValue ==
                                            true,
                                    isSearchable: false,
                                    isMultiSelect: false,
                                  ),
                                  Container(
                                    width: double.infinity,
                                    child: TextFormField(
                                      controller: _model
                                              .textFieldReimbBankNameTextController ??=
                                          TextEditingController(
                                        text: (VistoraEmployeeApiGroup
                                                            .fetchEmployeeBankDetailsCall
                                                            .data(
                                                          columnFetchEmployeeBankDetailsResponse
                                                              .jsonBody,
                                                        ) !=
                                                        null &&
                                                    (VistoraEmployeeApiGroup
                                                            .fetchEmployeeBankDetailsCall
                                                            .data(
                                                      columnFetchEmployeeBankDetailsResponse
                                                          .jsonBody,
                                                    ))!
                                                        .isNotEmpty) !=
                                                null
                                            ? VistoraEmployeeApiGroup
                                                .fetchEmployeeBankDetailsCall
                                                .rimbBankName(
                                                columnFetchEmployeeBankDetailsResponse
                                                    .jsonBody,
                                              )
                                            : '',
                                      ),
                                      focusNode: _model
                                          .textFieldReimbBankNameFocusNode,
                                      autofocus: false,
                                      textInputAction: TextInputAction.next,
                                      readOnly:
                                          _model.checkboxSameAsSalaryValue ==
                                              true,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        labelText: 'Reimbursement Bank Name',
                                        labelStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.readexPro(
                                                fontWeight: FontWeight.w500,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF57636C),
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                        hintText:
                                            'Enter Reimbursement Bank Name',
                                        hintStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.readexPro(
                                                fontWeight: FontWeight.normal,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF57636C),
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.normal,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFF3F51B5),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFF3F51B5),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFFFF5963),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFFFF5963),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        filled: true,
                                        fillColor: Colors.white,
                                        contentPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                16.0, 16.0, 16.0, 16.0),
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.readexPro(
                                              fontWeight: FontWeight.normal,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: Color(0xFF14181B),
                                            fontSize: 16.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.normal,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                      validator: _model
                                          .textFieldReimbBankNameTextControllerValidator
                                          .asValidator(context),
                                    ),
                                  ),
                                  Container(
                                    width: double.infinity,
                                    child: TextFormField(
                                      controller: _model
                                              .textFieldReimbBranchNameTextController ??=
                                          TextEditingController(
                                        text: (VistoraEmployeeApiGroup
                                                            .fetchEmployeeBankDetailsCall
                                                            .data(
                                                          columnFetchEmployeeBankDetailsResponse
                                                              .jsonBody,
                                                        ) !=
                                                        null &&
                                                    (VistoraEmployeeApiGroup
                                                            .fetchEmployeeBankDetailsCall
                                                            .data(
                                                      columnFetchEmployeeBankDetailsResponse
                                                          .jsonBody,
                                                    ))!
                                                        .isNotEmpty) !=
                                                null
                                            ? VistoraEmployeeApiGroup
                                                .fetchEmployeeBankDetailsCall
                                                .rimbBranchName(
                                                columnFetchEmployeeBankDetailsResponse
                                                    .jsonBody,
                                              )
                                            : '',
                                      ),
                                      focusNode: _model
                                          .textFieldReimbBranchNameFocusNode,
                                      autofocus: false,
                                      textInputAction: TextInputAction.next,
                                      readOnly:
                                          _model.checkboxSameAsSalaryValue ==
                                              true,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        labelText: 'Reimbursement Branch Name',
                                        labelStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.readexPro(
                                                fontWeight: FontWeight.w500,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF57636C),
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                        hintText:
                                            'Enter Reimbursement Branch Name',
                                        hintStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.readexPro(
                                                fontWeight: FontWeight.normal,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF57636C),
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.normal,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFF795548),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFF795548),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFFFF5963),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFFFF5963),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        filled: true,
                                        fillColor: Colors.white,
                                        contentPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                16.0, 16.0, 16.0, 16.0),
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.readexPro(
                                              fontWeight: FontWeight.normal,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: Color(0xFF14181B),
                                            fontSize: 16.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.normal,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                      validator: _model
                                          .textFieldReimbBranchNameTextControllerValidator
                                          .asValidator(context),
                                    ),
                                  ),
                                  Container(
                                    width: double.infinity,
                                    child: TextFormField(
                                      controller: _model
                                              .textFieldReimbIFSCCodeTextController ??=
                                          TextEditingController(
                                        text: (VistoraEmployeeApiGroup
                                                            .fetchEmployeeBankDetailsCall
                                                            .data(
                                                          columnFetchEmployeeBankDetailsResponse
                                                              .jsonBody,
                                                        ) !=
                                                        null &&
                                                    (VistoraEmployeeApiGroup
                                                            .fetchEmployeeBankDetailsCall
                                                            .data(
                                                      columnFetchEmployeeBankDetailsResponse
                                                          .jsonBody,
                                                    ))!
                                                        .isNotEmpty) !=
                                                null
                                            ? VistoraEmployeeApiGroup
                                                .fetchEmployeeBankDetailsCall
                                                .rimbIFSCCode(
                                                columnFetchEmployeeBankDetailsResponse
                                                    .jsonBody,
                                              )
                                            : '',
                                      ),
                                      focusNode: _model
                                          .textFieldReimbIFSCCodeFocusNode,
                                      autofocus: false,
                                      textInputAction: TextInputAction.next,
                                      readOnly:
                                          _model.checkboxSameAsSalaryValue ==
                                              true,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        labelText: 'Reimbursement IFSC Code',
                                        labelStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.readexPro(
                                                fontWeight: FontWeight.w500,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF57636C),
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                        hintText:
                                            'Enter Reimbursement IFSC Code',
                                        hintStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.readexPro(
                                                fontWeight: FontWeight.normal,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF57636C),
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.normal,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFF607D8B),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFF607D8B),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFFFF5963),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFFFF5963),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        filled: true,
                                        fillColor: Colors.white,
                                        contentPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                16.0, 16.0, 16.0, 16.0),
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.readexPro(
                                              fontWeight: FontWeight.normal,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: Color(0xFF14181B),
                                            fontSize: 16.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.normal,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                      validator: _model
                                          .textFieldReimbIFSCCodeTextControllerValidator
                                          .asValidator(context),
                                    ),
                                  ),
                                  Container(
                                    width: double.infinity,
                                    child: TextFormField(
                                      controller: _model
                                              .textFieldReimbAccountNumberTextController ??=
                                          TextEditingController(
                                        text: (VistoraEmployeeApiGroup
                                                            .fetchEmployeeBankDetailsCall
                                                            .data(
                                                          columnFetchEmployeeBankDetailsResponse
                                                              .jsonBody,
                                                        ) !=
                                                        null &&
                                                    (VistoraEmployeeApiGroup
                                                            .fetchEmployeeBankDetailsCall
                                                            .data(
                                                      columnFetchEmployeeBankDetailsResponse
                                                          .jsonBody,
                                                    ))!
                                                        .isNotEmpty) !=
                                                null
                                            ? VistoraEmployeeApiGroup
                                                .fetchEmployeeBankDetailsCall
                                                .rimbAcntNo(
                                                columnFetchEmployeeBankDetailsResponse
                                                    .jsonBody,
                                              )
                                            : '',
                                      ),
                                      focusNode: _model
                                          .textFieldReimbAccountNumberFocusNode,
                                      autofocus: false,
                                      textInputAction: TextInputAction.done,
                                      readOnly:
                                          _model.checkboxSameAsSalaryValue ==
                                              true,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        labelText:
                                            'Reimbursement Account Number',
                                        labelStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.readexPro(
                                                fontWeight: FontWeight.w500,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF57636C),
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                        hintText:
                                            'Enter Reimbursement Account Number',
                                        hintStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.readexPro(
                                                fontWeight: FontWeight.normal,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF57636C),
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.normal,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFF9E9E9E),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFF9E9E9E),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFFFF5963),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFFFF5963),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        filled: true,
                                        fillColor: Colors.white,
                                        contentPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                16.0, 16.0, 16.0, 16.0),
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.readexPro(
                                              fontWeight: FontWeight.normal,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: Color(0xFF14181B),
                                            fontSize: 16.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.normal,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                      keyboardType: TextInputType.number,
                                      validator: _model
                                          .textFieldReimbAccountNumberTextControllerValidator
                                          .asValidator(context),
                                    ),
                                  ),
                                ].divide(SizedBox(height: 16.0)),
                              ),
                            ].divide(SizedBox(height: 20.0)),
                          ),
                        ),
                      ),
                    ),
                    FutureBuilder<ApiCallResponse>(
                      future: VistoraEmployeeApiGroup
                          .checkEmploymentEmpCodeDataCall
                          .call(
                        corpId: FFAppState().CorpId,
                        empCode: FFAppState().EmpDetailsEmpCode,
                      ),
                      builder: (context, snapshot) {
                        // Customize what your widget looks like when it's loading.
                        if (!snapshot.hasData) {
                          return Center(
                            child: SizedBox(
                              width: 50.0,
                              height: 50.0,
                              child: CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  FlutterFlowTheme.of(context).primary,
                                ),
                              ),
                            ),
                          );
                        }
                        final columnCheckEmploymentEmpCodeDataResponse =
                            snapshot.data!;

                        return Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Container(
                              decoration: BoxDecoration(),
                              child: Visibility(
                                visible: (VistoraEmployeeApiGroup
                                            .checkEmploymentEmpCodeDataCall
                                            .status(
                                          columnCheckEmploymentEmpCodeDataResponse
                                              .jsonBody,
                                        ) ==
                                        true) &&
                                    (VistoraEmployeeApiGroup
                                            .checkEmployeeBankDetailsExistsOrNotCall
                                            .status(
                                          containerCheckEmployeeBankDetailsExistsOrNotResponse
                                              .jsonBody,
                                        ) ==
                                        false),
                                child: Builder(
                                  builder: (context) => FFButtonWidget(
                                    onPressed: () async {
                                      _model.apiResulteiu =
                                          await VistoraEmployeeApiGroup
                                              .addEmployeeBankDetailsCall
                                              .call(
                                        corpId: FFAppState().CorpId,
                                        empcode: FFAppState().EmpDetailsEmpCode,
                                        slryPayMode:
                                            _model.dropDownSalaryPayModeValue,
                                        slryBankName: _model
                                            .textFieldSalaryBankNameTextController
                                            .text,
                                        slryBranchName: _model
                                            .textFieldSalaryBranchNameTextController
                                            .text,
                                        slryIFSCCode: _model
                                            .textFieldSalaryIFSCCodeTextController
                                            .text,
                                        slryAcntNo: _model
                                            .textFieldSalaryAccountNumberTextController
                                            .text,
                                        rimbPayMode:
                                            _model.dropDownReimbPayModeValue,
                                        rimbBankName: _model
                                            .textFieldReimbBankNameTextController
                                            .text,
                                        rimbBranchName: _model
                                            .textFieldReimbBranchNameTextController
                                            .text,
                                        rimbIFSCCode: _model
                                            .textFieldReimbIFSCCodeTextController
                                            .text,
                                        rimbAcntNo: _model
                                            .textFieldReimbAccountNumberTextController
                                            .text,
                                        sameAsSalaryYn: (bool var1) {
                                          return var1 == true ? 1 : 0;
                                        }(_model.checkboxSameAsSalaryValue!),
                                      );

                                      if ((_model.apiResulteiu?.succeeded ??
                                          true)) {
                                        await showDialog(
                                          context: context,
                                          builder: (dialogContext) {
                                            return Dialog(
                                              elevation: 0,
                                              insetPadding: EdgeInsets.zero,
                                              backgroundColor:
                                                  Colors.transparent,
                                              alignment:
                                                  AlignmentDirectional(0.0, 0.0)
                                                      .resolve(
                                                          Directionality.of(
                                                              context)),
                                              child: Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        0.38,
                                                child:
                                                    ComponentSuccessfullyAddedWidget(),
                                              ),
                                            );
                                          },
                                        );
                                      } else {
                                        await showDialog(
                                          context: context,
                                          builder: (dialogContext) {
                                            return Dialog(
                                              elevation: 0,
                                              insetPadding: EdgeInsets.zero,
                                              backgroundColor:
                                                  Colors.transparent,
                                              alignment:
                                                  AlignmentDirectional(0.0, 0.0)
                                                      .resolve(
                                                          Directionality.of(
                                                              context)),
                                              child: Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        0.35,
                                                child:
                                                    ErrorMessageComponentWidget(),
                                              ),
                                            );
                                          },
                                        );
                                      }

                                      safeSetState(() {});
                                    },
                                    text: 'Add Bank Details',
                                    icon: Icon(
                                      Icons.add_circle_rounded,
                                      size: 24.0,
                                    ),
                                    options: FFButtonOptions(
                                      width: double.infinity,
                                      height: 56.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          32.0, 0.0, 32.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      iconColor: Colors.white,
                                      color: Colors.green,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .override(
                                            font: GoogleFonts.readexPro(
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMedium
                                                      .fontStyle,
                                            ),
                                            color: Colors.white,
                                            fontSize: 16.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleMedium
                                                    .fontStyle,
                                          ),
                                      elevation: 4.0,
                                      borderSide: BorderSide(
                                        color: Color(0xFF388E3C),
                                        width: 2.0,
                                      ),
                                      borderRadius: BorderRadius.circular(16.0),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(),
                              child: Visibility(
                                visible: (VistoraEmployeeApiGroup
                                            .checkEmploymentEmpCodeDataCall
                                            .status(
                                          columnCheckEmploymentEmpCodeDataResponse
                                              .jsonBody,
                                        ) ==
                                        true) &&
                                    (VistoraEmployeeApiGroup
                                            .checkEmployeeBankDetailsExistsOrNotCall
                                            .status(
                                          containerCheckEmployeeBankDetailsExistsOrNotResponse
                                              .jsonBody,
                                        ) ==
                                        true),
                                child: Builder(
                                  builder: (context) => FFButtonWidget(
                                    onPressed: () async {
                                      await showDialog(
                                        context: context,
                                        builder: (dialogContext) {
                                          return Dialog(
                                            elevation: 0,
                                            insetPadding: EdgeInsets.zero,
                                            backgroundColor: Colors.transparent,
                                            alignment: AlignmentDirectional(
                                                    0.0, 0.0)
                                                .resolve(
                                                    Directionality.of(context)),
                                            child: Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.4,
                                              child:
                                                  ComponentUpdateAlertWidget(),
                                            ),
                                          );
                                        },
                                      );

                                      if (FFAppState().IsUserWantUpdate == 1) {
                                        _model.apiResultd1u =
                                            await VistoraEmployeeApiGroup
                                                .updateEmployeeBankDetailsCall
                                                .call(
                                          corpId: FFAppState().CorpId,
                                          empcode:
                                              FFAppState().EmpDetailsEmpCode,
                                          slryPayMode:
                                              _model.dropDownSalaryPayModeValue,
                                          slryBankName: _model
                                              .textFieldSalaryBankNameTextController
                                              .text,
                                          slryBranchName: _model
                                              .textFieldSalaryBranchNameTextController
                                              .text,
                                          slryIFSCCode: _model
                                              .textFieldSalaryIFSCCodeTextController
                                              .text,
                                          slryAcntNo: _model
                                              .textFieldSalaryAccountNumberTextController
                                              .text,
                                          rimbPayMode:
                                              _model.dropDownReimbPayModeValue,
                                          rimbBankName: _model
                                              .textFieldReimbBankNameTextController
                                              .text,
                                          rimbBranchName: _model
                                              .textFieldReimbBranchNameTextController
                                              .text,
                                          rimbIFSCCode: _model
                                              .textFieldReimbIFSCCodeTextController
                                              .text,
                                          rimbAcntNo: _model
                                              .textFieldReimbAccountNumberTextController
                                              .text,
                                          sameAsSalaryYn: (bool var1) {
                                            return var1 == true ? 1 : 0;
                                          }(_model.checkboxSameAsSalaryValue!),
                                        );

                                        if ((_model.apiResultd1u?.succeeded ??
                                            true)) {
                                          await showDialog(
                                            context: context,
                                            builder: (dialogContext) {
                                              return Dialog(
                                                elevation: 0,
                                                insetPadding: EdgeInsets.zero,
                                                backgroundColor:
                                                    Colors.transparent,
                                                alignment: AlignmentDirectional(
                                                        0.0, 0.0)
                                                    .resolve(Directionality.of(
                                                        context)),
                                                child: Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          0.38,
                                                  child:
                                                      SuccessfulUpdateComponentWidget(),
                                                ),
                                              );
                                            },
                                          );
                                        } else {
                                          await showDialog(
                                            context: context,
                                            builder: (dialogContext) {
                                              return Dialog(
                                                elevation: 0,
                                                insetPadding: EdgeInsets.zero,
                                                backgroundColor:
                                                    Colors.transparent,
                                                alignment: AlignmentDirectional(
                                                        0.0, 0.0)
                                                    .resolve(Directionality.of(
                                                        context)),
                                                child: Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          0.35,
                                                  child:
                                                      ErrorMessageComponentWidget(),
                                                ),
                                              );
                                            },
                                          );
                                        }
                                      }

                                      safeSetState(() {});
                                    },
                                    text: 'Update Bank Details',
                                    icon: Icon(
                                      Icons.update_rounded,
                                      size: 24.0,
                                    ),
                                    options: FFButtonOptions(
                                      width: double.infinity,
                                      height: 56.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          32.0, 0.0, 32.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      iconColor: Colors.white,
                                      color: Color(0xFFE8851E),
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .override(
                                            font: GoogleFonts.readexPro(
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMedium
                                                      .fontStyle,
                                            ),
                                            color: Colors.white,
                                            fontSize: 16.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleMedium
                                                    .fontStyle,
                                          ),
                                      elevation: 4.0,
                                      borderSide: BorderSide(
                                        color: Color(0xFFE2D36A),
                                        width: 2.0,
                                      ),
                                      borderRadius: BorderRadius.circular(16.0),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ]
                      .divide(SizedBox(height: 24.0))
                      .addToStart(SizedBox(height: 20.0))
                      .addToEnd(SizedBox(height: 20.0)),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
