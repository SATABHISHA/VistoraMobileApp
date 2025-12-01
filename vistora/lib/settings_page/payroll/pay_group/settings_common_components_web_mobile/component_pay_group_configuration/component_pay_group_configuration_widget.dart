import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/common_components/successful_update_component/successful_update_component_widget.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'component_pay_group_configuration_model.dart';
export 'component_pay_group_configuration_model.dart';

/// Create a colorful and lucrative Pay Group component with the following
/// structured sections and fields:
/// Section: Details
/// Name this Group – TextField
/// Description – TextField
/// Payslip – Dropdown
/// Reimbursement – Dropdown
/// Tax Slip – Dropdown
/// Appointment Letter – Dropdown
/// Salary Revision Letter – Dropdown
/// Contract Letter – Dropdown
/// Select Components to Include in this Group – Label + Multi-select Dropdown
/// with search capability
/// Section: Advanced Settings
/// Enable FBP for this Pay Group?
///
/// – Label with Yes / No Choice Chips
/// If the effective PF Gross is less than ₹15,000 for a month, which
/// components should be considered as part of PF wages? – Label with Yes / No
/// Choice Chips
/// Select Formula Tags for Auto-Computing CTC – Label with Checkboxes:
/// CTC Yearly
/// Monthly Basic
/// Leave Encashed on Gross
/// Cost to Company
/// PB
/// Select CTC Allowances to Enable for this Pay Group – Label + Multi-select
/// Dropdown
class ComponentPayGroupConfigurationWidget extends StatefulWidget {
  const ComponentPayGroupConfigurationWidget({super.key});

  @override
  State<ComponentPayGroupConfigurationWidget> createState() =>
      _ComponentPayGroupConfigurationWidgetState();
}

class _ComponentPayGroupConfigurationWidgetState
    extends State<ComponentPayGroupConfigurationWidget> {
  late ComponentPayGroupConfigurationModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ComponentPayGroupConfigurationModel());

    _model.textFieldGroupNameFocusNode ??= FocusNode();

    _model.textFieldDescriptionFocusNode ??= FocusNode();

    _model.textFieldPayGroupComponentFocusNode ??= FocusNode();

    _model.textFieldPayGroupCTCAllowancesFocusNode ??= FocusNode();

    _model.textFieldUpdateApplicabilityFocusNode ??= FocusNode();

    _model.textFieldUpdateAdvanceApplicabilityFocusNode ??= FocusNode();

    _model.textFieldFromDaysFocusNode ??= FocusNode();

    _model.textFieldToDaysFocusNode ??= FocusNode();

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

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            blurRadius: 8.0,
            color: Color(0x33000000),
            offset: Offset(
              0.0,
              2.0,
            ),
            spreadRadius: 0.0,
          )
        ],
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
        child: FutureBuilder<ApiCallResponse>(
          future: VistoraApiGroup.fetchPayGroupConfigurationByPuidCall.call(
            puid: FFAppState().PublicUid,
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
            final columnFetchPayGroupConfigurationByPuidResponse =
                snapshot.data!;

            return SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Pay Group Configuration',
                    style: FlutterFlowTheme.of(context).headlineMedium.override(
                          font: GoogleFonts.interTight(
                            fontWeight: FlutterFlowTheme.of(context)
                                .headlineMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .headlineMedium
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).primary,
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .fontStyle,
                        ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            20.0, 0.0, 20.0, 0.0),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0xFFCFF776), Color(0xFFCCD0CC)],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(0.0, -1.0),
                              end: AlignmentDirectional(0, 1.0),
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                            border: Border.all(
                              color: Color(0xFFD4F675),
                              width: 2.0,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(20.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Details',
                                  style: FlutterFlowTheme.of(context)
                                      .titleLarge
                                      .override(
                                        font: GoogleFonts.interTight(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleLarge
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleLarge
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleLarge
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleLarge
                                            .fontStyle,
                                      ),
                                ),
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 4.0),
                                          child: Text(
                                            'Name this Group',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  color: Color(0xFF14181B),
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                        ),
                                        TextFormField(
                                          controller: _model
                                                  .textFieldGroupNameTextController ??=
                                              TextEditingController(
                                            text: (FFAppState().isUpdateYN ==
                                                        1) &&
                                                    (VistoraApiGroup
                                                            .fetchPayGroupConfigurationByPuidCall
                                                            .status(
                                                          columnFetchPayGroupConfigurationByPuidResponse
                                                              .jsonBody,
                                                        ) ==
                                                        true)
                                                ? VistoraApiGroup
                                                    .fetchPayGroupConfigurationByPuidCall
                                                    .groupName(
                                                    columnFetchPayGroupConfigurationByPuidResponse
                                                        .jsonBody,
                                                  )
                                                : '',
                                          ),
                                          focusNode: _model
                                              .textFieldGroupNameFocusNode,
                                          autofocus: false,
                                          textInputAction: TextInputAction.next,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            hintText: 'Enter group name',
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyLarge
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyLarge
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyLarge
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyLarge
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyLarge
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color: Color(0xFFE0E3E7),
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color: Color(0xFFE0E3E7),
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color: Color(0x00000000),
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color: Color(0x00000000),
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor: Colors.white,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color: Color(0xFF14181B),
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                          validator: _model
                                              .textFieldGroupNameTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 4.0),
                                          child: Text(
                                            'Description',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  color: Color(0xFF14181B),
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                        ),
                                        TextFormField(
                                          controller: _model
                                                  .textFieldDescriptionTextController ??=
                                              TextEditingController(
                                            text: (FFAppState().isUpdateYN ==
                                                        1) &&
                                                    (VistoraApiGroup
                                                            .fetchPayGroupConfigurationByPuidCall
                                                            .status(
                                                          columnFetchPayGroupConfigurationByPuidResponse
                                                              .jsonBody,
                                                        ) ==
                                                        true)
                                                ? VistoraApiGroup
                                                    .fetchPayGroupConfigurationByPuidCall
                                                    .description(
                                                    columnFetchPayGroupConfigurationByPuidResponse
                                                        .jsonBody,
                                                  )
                                                : '',
                                          ),
                                          focusNode: _model
                                              .textFieldDescriptionFocusNode,
                                          autofocus: false,
                                          textInputAction: TextInputAction.done,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            hintText: 'Enter description',
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyLarge
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyLarge
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyLarge
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFF14181B),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyLarge
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyLarge
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color: Color(0xFFE0E3E7),
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color: Color(0xFFE0E3E7),
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color: Color(0x00000000),
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color: Color(0x00000000),
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor: Colors.white,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color: Color(0xFF14181B),
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                          maxLines: 5,
                                          minLines: 3,
                                          validator: _model
                                              .textFieldDescriptionTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 4.0),
                                                child: Text(
                                                  'Payslip',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF14181B),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                              Container(
                                                width: double.infinity,
                                                height: 50.0,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                  border: Border.all(
                                                    color: Color(0xFFE0E3E7),
                                                    width: 1.0,
                                                  ),
                                                ),
                                                child:
                                                    FlutterFlowDropDown<String>(
                                                  controller: _model
                                                          .dropDownPayslipValueController ??=
                                                      FormFieldController<
                                                          String>(
                                                    _model.dropDownPayslipValue ??=
                                                        (FFAppState().isUpdateYN ==
                                                                    1) &&
                                                                (VistoraApiGroup
                                                                        .fetchPayGroupConfigurationByPuidCall
                                                                        .status(
                                                                      columnFetchPayGroupConfigurationByPuidResponse
                                                                          .jsonBody,
                                                                    ) ==
                                                                    true)
                                                            ? VistoraApiGroup
                                                                .fetchPayGroupConfigurationByPuidCall
                                                                .payslip(
                                                                columnFetchPayGroupConfigurationByPuidResponse
                                                                    .jsonBody,
                                                              )
                                                            : '',
                                                  ),
                                                  options: [
                                                    'Salary Slip',
                                                    'Salary Slip Mehsana Rig'
                                                  ],
                                                  onChanged: (val) =>
                                                      safeSetState(() => _model
                                                              .dropDownPayslipValue =
                                                          val),
                                                  width: 200.0,
                                                  height: 40.0,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF14181B),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  hintText: 'Select...',
                                                  icon: Icon(
                                                    Icons
                                                        .keyboard_arrow_down_rounded,
                                                    color: Color(0xFF57636C),
                                                    size: 24.0,
                                                  ),
                                                  fillColor: Colors.white,
                                                  elevation: 2.0,
                                                  borderColor:
                                                      Colors.transparent,
                                                  borderWidth: 0.0,
                                                  borderRadius: 8.0,
                                                  margin: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          12.0, 0.0, 12.0, 0.0),
                                                  hidesUnderline: true,
                                                  isOverButton: false,
                                                  isSearchable: false,
                                                  isMultiSelect: false,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 4.0),
                                                child: Text(
                                                  'Reimbursement',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF14181B),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                              Container(
                                                width: double.infinity,
                                                height: 50.0,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                  border: Border.all(
                                                    color: Color(0xFFE0E3E7),
                                                    width: 1.0,
                                                  ),
                                                ),
                                                child:
                                                    FlutterFlowDropDown<String>(
                                                  controller: _model
                                                          .dropDownReimbursementValueController ??=
                                                      FormFieldController<
                                                          String>(
                                                    _model.dropDownReimbursementValue ??=
                                                        (FFAppState().isUpdateYN ==
                                                                    1) &&
                                                                (VistoraApiGroup
                                                                        .fetchPayGroupConfigurationByPuidCall
                                                                        .status(
                                                                      columnFetchPayGroupConfigurationByPuidResponse
                                                                          .jsonBody,
                                                                    ) ==
                                                                    true)
                                                            ? VistoraApiGroup
                                                                .fetchPayGroupConfigurationByPuidCall
                                                                .reimbursement(
                                                                columnFetchPayGroupConfigurationByPuidResponse
                                                                    .jsonBody,
                                                              )
                                                            : '',
                                                  ),
                                                  options: [
                                                    'Reimbursement Slip'
                                                  ],
                                                  onChanged: (val) =>
                                                      safeSetState(() => _model
                                                              .dropDownReimbursementValue =
                                                          val),
                                                  width: 200.0,
                                                  height: 40.0,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF14181B),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  hintText: 'Select...',
                                                  icon: Icon(
                                                    Icons
                                                        .keyboard_arrow_down_rounded,
                                                    color: Color(0xFF57636C),
                                                    size: 24.0,
                                                  ),
                                                  fillColor: Colors.white,
                                                  elevation: 2.0,
                                                  borderColor:
                                                      Colors.transparent,
                                                  borderWidth: 0.0,
                                                  borderRadius: 8.0,
                                                  margin: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          12.0, 0.0, 12.0, 0.0),
                                                  hidesUnderline: true,
                                                  isOverButton: false,
                                                  isSearchable: false,
                                                  isMultiSelect: false,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ].divide(SizedBox(width: 12.0)),
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 4.0),
                                                child: Text(
                                                  'Tax Slip',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF14181B),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                              Container(
                                                width: double.infinity,
                                                height: 50.0,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                  border: Border.all(
                                                    color: Color(0xFFE0E3E7),
                                                    width: 1.0,
                                                  ),
                                                ),
                                                child:
                                                    FlutterFlowDropDown<String>(
                                                  controller: _model
                                                          .dropDownTaxSlipValueController ??=
                                                      FormFieldController<
                                                          String>(
                                                    _model.dropDownTaxSlipValue ??=
                                                        (FFAppState().isUpdateYN ==
                                                                    1) &&
                                                                (VistoraApiGroup
                                                                        .fetchPayGroupConfigurationByPuidCall
                                                                        .status(
                                                                      columnFetchPayGroupConfigurationByPuidResponse
                                                                          .jsonBody,
                                                                    ) ==
                                                                    true)
                                                            ? VistoraApiGroup
                                                                .fetchPayGroupConfigurationByPuidCall
                                                                .taxSlip(
                                                                columnFetchPayGroupConfigurationByPuidResponse
                                                                    .jsonBody,
                                                              )
                                                            : '',
                                                  ),
                                                  options: ['Tax Slip'],
                                                  onChanged: (val) =>
                                                      safeSetState(() => _model
                                                              .dropDownTaxSlipValue =
                                                          val),
                                                  width: 200.0,
                                                  height: 40.0,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF14181B),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  hintText: 'Select...',
                                                  icon: Icon(
                                                    Icons
                                                        .keyboard_arrow_down_rounded,
                                                    color: Color(0xFF57636C),
                                                    size: 24.0,
                                                  ),
                                                  fillColor: Colors.white,
                                                  elevation: 2.0,
                                                  borderColor:
                                                      Colors.transparent,
                                                  borderWidth: 0.0,
                                                  borderRadius: 8.0,
                                                  margin: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          12.0, 0.0, 12.0, 0.0),
                                                  hidesUnderline: true,
                                                  isOverButton: false,
                                                  isSearchable: false,
                                                  isMultiSelect: false,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 4.0),
                                                child: Text(
                                                  'Appointment Letter',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF14181B),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                              Container(
                                                width: double.infinity,
                                                height: 50.0,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                  border: Border.all(
                                                    color: Color(0xFFE0E3E7),
                                                    width: 1.0,
                                                  ),
                                                ),
                                                child:
                                                    FlutterFlowDropDown<String>(
                                                  controller: _model
                                                          .dropDownAppointmentLetterValueController ??=
                                                      FormFieldController<
                                                          String>(
                                                    _model.dropDownAppointmentLetterValue ??=
                                                        (FFAppState().isUpdateYN ==
                                                                    1) &&
                                                                (VistoraApiGroup
                                                                        .fetchPayGroupConfigurationByPuidCall
                                                                        .status(
                                                                      columnFetchPayGroupConfigurationByPuidResponse
                                                                          .jsonBody,
                                                                    ) ==
                                                                    true)
                                                            ? VistoraApiGroup
                                                                .fetchPayGroupConfigurationByPuidCall
                                                                .appointmentLetter(
                                                                columnFetchPayGroupConfigurationByPuidResponse
                                                                    .jsonBody,
                                                              )
                                                            : '',
                                                  ),
                                                  options: [
                                                    'Demo',
                                                    'RIG Appointment',
                                                    'Bhilai Desment  AL',
                                                    'Bokaro Desment AL'
                                                  ],
                                                  onChanged: (val) =>
                                                      safeSetState(() => _model
                                                              .dropDownAppointmentLetterValue =
                                                          val),
                                                  width: 200.0,
                                                  height: 40.0,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF14181B),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  hintText: 'Select...',
                                                  icon: Icon(
                                                    Icons
                                                        .keyboard_arrow_down_rounded,
                                                    color: Color(0xFF57636C),
                                                    size: 24.0,
                                                  ),
                                                  fillColor: Colors.white,
                                                  elevation: 2.0,
                                                  borderColor:
                                                      Colors.transparent,
                                                  borderWidth: 0.0,
                                                  borderRadius: 8.0,
                                                  margin: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          12.0, 0.0, 12.0, 0.0),
                                                  hidesUnderline: true,
                                                  isOverButton: false,
                                                  isSearchable: false,
                                                  isMultiSelect: false,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ].divide(SizedBox(width: 12.0)),
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 4.0),
                                                child: Text(
                                                  'Salary Revision Letter',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF14181B),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                              Container(
                                                width: double.infinity,
                                                height: 50.0,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                  border: Border.all(
                                                    color: Color(0xFFE0E3E7),
                                                    width: 1.0,
                                                  ),
                                                ),
                                                child:
                                                    FlutterFlowDropDown<String>(
                                                  controller: _model
                                                          .dropDownSalaryRevisionLetterValueController ??=
                                                      FormFieldController<
                                                          String>(
                                                    _model
                                                        .dropDownSalaryRevisionLetterValue ??= (FFAppState()
                                                                    .isUpdateYN ==
                                                                1) &&
                                                            (VistoraApiGroup
                                                                    .fetchPayGroupConfigurationByPuidCall
                                                                    .status(
                                                                  columnFetchPayGroupConfigurationByPuidResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                true)
                                                        ? VistoraApiGroup
                                                            .fetchPayGroupConfigurationByPuidCall
                                                            .salaryRevisionLetter(
                                                            columnFetchPayGroupConfigurationByPuidResponse
                                                                .jsonBody,
                                                          )
                                                        : '',
                                                  ),
                                                  options: [
                                                    'Increment Letter',
                                                    'Salary Revision'
                                                  ],
                                                  onChanged: (val) =>
                                                      safeSetState(() => _model
                                                              .dropDownSalaryRevisionLetterValue =
                                                          val),
                                                  width: 200.0,
                                                  height: 40.0,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF14181B),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  hintText: 'Select...',
                                                  icon: Icon(
                                                    Icons
                                                        .keyboard_arrow_down_rounded,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryText,
                                                    size: 24.0,
                                                  ),
                                                  fillColor: Colors.white,
                                                  elevation: 2.0,
                                                  borderColor:
                                                      Colors.transparent,
                                                  borderWidth: 0.0,
                                                  borderRadius: 8.0,
                                                  margin: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          12.0, 0.0, 12.0, 0.0),
                                                  hidesUnderline: true,
                                                  isOverButton: false,
                                                  isSearchable: false,
                                                  isMultiSelect: false,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 4.0),
                                                child: Text(
                                                  'Contract Letter',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF14181B),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                              Container(
                                                width: double.infinity,
                                                height: 50.0,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                  border: Border.all(
                                                    color: Color(0xFFE0E3E7),
                                                    width: 1.0,
                                                  ),
                                                ),
                                                child:
                                                    FlutterFlowDropDown<String>(
                                                  controller: _model
                                                          .dropDownContractLetterValueController ??=
                                                      FormFieldController<
                                                          String>(
                                                    _model.dropDownContractLetterValue ??=
                                                        (FFAppState().isUpdateYN ==
                                                                    1) &&
                                                                (VistoraApiGroup
                                                                        .fetchPayGroupConfigurationByPuidCall
                                                                        .status(
                                                                      columnFetchPayGroupConfigurationByPuidResponse
                                                                          .jsonBody,
                                                                    ) ==
                                                                    true)
                                                            ? VistoraApiGroup
                                                                .fetchPayGroupConfigurationByPuidCall
                                                                .contractLetter(
                                                                columnFetchPayGroupConfigurationByPuidResponse
                                                                    .jsonBody,
                                                              )
                                                            : '',
                                                  ),
                                                  options: [
                                                    'Contract Letter',
                                                    'Option 2',
                                                    'Option 3'
                                                  ],
                                                  onChanged: (val) =>
                                                      safeSetState(() => _model
                                                              .dropDownContractLetterValue =
                                                          val),
                                                  width: 200.0,
                                                  height: 40.0,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF14181B),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  hintText: 'Select...',
                                                  icon: Icon(
                                                    Icons
                                                        .keyboard_arrow_down_rounded,
                                                    color: Color(0xFF57636C),
                                                    size: 24.0,
                                                  ),
                                                  fillColor: Colors.white,
                                                  elevation: 2.0,
                                                  borderColor:
                                                      Colors.transparent,
                                                  borderWidth: 0.0,
                                                  borderRadius: 8.0,
                                                  margin: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          12.0, 0.0, 12.0, 0.0),
                                                  hidesUnderline: true,
                                                  isOverButton: false,
                                                  isSearchable: false,
                                                  isMultiSelect: false,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ].divide(SizedBox(width: 12.0)),
                                    ),
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 4.0),
                                          child: Text(
                                            'Select Components to Include in this Group',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  color: Color(0xFF14181B),
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                        ),
                                        if (FFAppState().isUpdateYN == 1)
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Flexible(
                                                child: TextFormField(
                                                  controller: _model
                                                          .textFieldPayGroupComponentTextController ??=
                                                      TextEditingController(
                                                    text: (FFAppState()
                                                                    .isUpdateYN ==
                                                                1) &&
                                                            (VistoraApiGroup
                                                                    .fetchPayGroupConfigurationByPuidCall
                                                                    .status(
                                                                  columnFetchPayGroupConfigurationByPuidResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                true)
                                                        ? VistoraApiGroup
                                                            .fetchPayGroupConfigurationByPuidCall
                                                            .includedComponents(
                                                            columnFetchPayGroupConfigurationByPuidResponse
                                                                .jsonBody,
                                                          )
                                                        : '',
                                                  ),
                                                  focusNode: _model
                                                      .textFieldPayGroupComponentFocusNode,
                                                  autofocus: false,
                                                  readOnly: true,
                                                  obscureText: false,
                                                  decoration: InputDecoration(
                                                    isDense: true,
                                                    labelStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          color:
                                                              Color(0xFF57636C),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                    hintText: 'TextField',
                                                    hintStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          color:
                                                              Color(0xFFF2F5F7),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            Color(0x00000000),
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            Color(0x00000000),
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    errorBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    focusedErrorBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    filled: true,
                                                    fillColor:
                                                        Color(0xFFF2A665),
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFFF7F8F9),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  cursorColor:
                                                      Color(0xFF14181B),
                                                  validator: _model
                                                      .textFieldPayGroupComponentTextControllerValidator
                                                      .asValidator(context),
                                                ),
                                              ),
                                              FFButtonWidget(
                                                onPressed: () async {
                                                  FFAppState()
                                                      .isPayGroupComponentEditBtnYn = 1;
                                                  safeSetState(() {});
                                                  _model
                                                      .clearQueryCachePayComponentNameCache();
                                                },
                                                text: 'Edit',
                                                icon: Icon(
                                                  Icons.edit,
                                                  size: 16.0,
                                                ),
                                                options: FFButtonOptions(
                                                  width: 80.0,
                                                  height: 36.0,
                                                  padding: EdgeInsets.all(8.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  iconColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .info,
                                                  color: Color(0xFF39D7EF),
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  elevation: 0.0,
                                                  borderSide: BorderSide(
                                                    color: Colors.transparent,
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          18.0),
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 20.0)),
                                          ),
                                        if ((FFAppState().isUpdateYN == 0) ||
                                            (FFAppState()
                                                    .isPayGroupComponentEditBtnYn ==
                                                1))
                                          Container(
                                            width: double.infinity,
                                            height: 50.0,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              border: Border.all(
                                                color: Color(0xFFE0E3E7),
                                                width: 1.0,
                                              ),
                                            ),
                                            child:
                                                FutureBuilder<ApiCallResponse>(
                                              future: _model
                                                  .queryCachePayComponentName(
                                                requestFn: () => VistoraApiGroup
                                                    .fetchPayComponentCall
                                                    .call(
                                                  corpId: FFAppState().CorpId,
                                                ),
                                              ),
                                              builder: (context, snapshot) {
                                                // Customize what your widget looks like when it's loading.
                                                if (!snapshot.hasData) {
                                                  return Center(
                                                    child: SizedBox(
                                                      width: 50.0,
                                                      height: 50.0,
                                                      child:
                                                          CircularProgressIndicator(
                                                        valueColor:
                                                            AlwaysStoppedAnimation<
                                                                Color>(
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primary,
                                                        ),
                                                      ),
                                                    ),
                                                  );
                                                }
                                                final dropDownIncludedComponentsFetchPayComponentResponse =
                                                    snapshot.data!;

                                                return FlutterFlowDropDown<
                                                    String>(
                                                  multiSelectController: _model
                                                          .dropDownIncludedComponentsValueController ??=
                                                      FormListFieldController<
                                                          String>(null),
                                                  options: (VistoraApiGroup
                                                                      .fetchPayComponentCall
                                                                      .data(
                                                                    dropDownIncludedComponentsFetchPayComponentResponse
                                                                        .jsonBody,
                                                                  ) !=
                                                                  null &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentCall
                                                                      .data(
                                                                dropDownIncludedComponentsFetchPayComponentResponse
                                                                    .jsonBody,
                                                              ))!
                                                                  .isNotEmpty) ==
                                                          true
                                                      ? VistoraApiGroup
                                                          .fetchPayComponentCall
                                                          .componentName(
                                                          dropDownIncludedComponentsFetchPayComponentResponse
                                                              .jsonBody,
                                                        )!
                                                      : ['No Data'],
                                                  width: 200.0,
                                                  height: 40.0,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF14181B),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  hintText: 'Select...',
                                                  icon: Icon(
                                                    Icons
                                                        .keyboard_arrow_down_rounded,
                                                    color: Color(0xFF57636C),
                                                    size: 24.0,
                                                  ),
                                                  fillColor: Color(0x5EFAA041),
                                                  elevation: 2.0,
                                                  borderColor:
                                                      Colors.transparent,
                                                  borderWidth: 0.0,
                                                  borderRadius: 8.0,
                                                  margin: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          12.0, 0.0, 12.0, 0.0),
                                                  hidesUnderline: true,
                                                  isOverButton: false,
                                                  isSearchable: false,
                                                  isMultiSelect: true,
                                                  onMultiSelectChanged:
                                                      (val) async {
                                                    safeSetState(() => _model
                                                            .dropDownIncludedComponentsValue =
                                                        val);
                                                    FFAppState()
                                                            .DropdownMultiSelectPayGroupConfigPayComponent =
                                                        functions.getNamesBySelectionFromDropDown(
                                                            _model
                                                                .dropDownIncludedComponentsValue
                                                                ?.toList())!;
                                                    safeSetState(() {});
                                                    safeSetState(() {
                                                      _model
                                                          .textFieldPayGroupComponentTextController
                                                          ?.text = (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchPayGroupConfigurationByPuidCall
                                                                      .status(
                                                                    columnFetchPayGroupConfigurationByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  true)
                                                          ? VistoraApiGroup
                                                              .fetchPayGroupConfigurationByPuidCall
                                                              .includedComponents(
                                                              columnFetchPayGroupConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            )!
                                                          : '';
                                                    });
                                                    safeSetState(() {
                                                      _model.textFieldPayGroupComponentTextController
                                                              ?.text =
                                                          FFAppState()
                                                              .DropdownMultiSelectPayGroupConfigPayComponent;
                                                    });
                                                  },
                                                );
                                              },
                                            ),
                                          ),
                                      ].divide(SizedBox(height: 10.0)),
                                    ),
                                  ].divide(SizedBox(height: 12.0)),
                                ),
                              ].divide(SizedBox(height: 16.0)),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            20.0, 0.0, 20.0, 0.0),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0xFFEF8E39), Color(0xCAE1C936)],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(0.0, -1.0),
                              end: AlignmentDirectional(0, 1.0),
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                            border: Border.all(
                              color: FlutterFlowTheme.of(context).secondary,
                              width: 2.0,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(20.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Advanced Settings',
                                  style: FlutterFlowTheme.of(context)
                                      .titleLarge
                                      .override(
                                        font: GoogleFonts.interTight(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleLarge
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleLarge
                                                  .fontStyle,
                                        ),
                                        color: Colors.white,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleLarge
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleLarge
                                            .fontStyle,
                                      ),
                                ),
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Enable FBP for this Pay Group?',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color: Colors.white,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                        FlutterFlowChoiceChips(
                                          options: [
                                            ChipData('Yes'),
                                            ChipData('No')
                                          ],
                                          onChanged: (val) => safeSetState(() =>
                                              _model.choiceChipsIsFBPEnabledValue =
                                                  val?.firstOrNull),
                                          selectedChipStyle: ChipStyle(
                                            backgroundColor: Color(0xFF249689),
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      color: Colors.white,
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                            iconColor: Color(0xFF14181B),
                                            iconSize: 18.0,
                                            elevation: 4.0,
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                          ),
                                          unselectedChipStyle: ChipStyle(
                                            backgroundColor: Colors.white,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodySmall
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFF57636C),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodySmall
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodySmall
                                                              .fontStyle,
                                                    ),
                                            iconColor: Color(0xFF14181B),
                                            iconSize: 18.0,
                                            elevation: 4.0,
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                          ),
                                          chipSpacing: 12.0,
                                          multiselect: false,
                                          initialized: _model
                                                  .choiceChipsIsFBPEnabledValue !=
                                              null,
                                          alignment: WrapAlignment.start,
                                          controller: _model
                                                  .choiceChipsIsFBPEnabledValueController ??=
                                              FormFieldController<List<String>>(
                                            [
                                              (FFAppState().isUpdateYN == 1) &&
                                                      (VistoraApiGroup
                                                              .fetchPayGroupConfigurationByPuidCall
                                                              .status(
                                                            columnFetchPayGroupConfigurationByPuidResponse
                                                                .jsonBody,
                                                          ) ==
                                                          true)
                                                  ? VistoraApiGroup
                                                      .fetchPayGroupConfigurationByPuidCall
                                                      .isFBPEnabled(
                                                      columnFetchPayGroupConfigurationByPuidResponse
                                                          .jsonBody,
                                                    )!
                                                  : 'No'
                                            ],
                                          ),
                                          wrapped: false,
                                        ),
                                      ].divide(SizedBox(height: 8.0)),
                                    ),
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'If the effective PF Gross is less than ₹15,000 for a month, which components should be considered as part of PF wages?',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color: Colors.white,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                        FlutterFlowChoiceChips(
                                          options: [
                                            ChipData('Yes'),
                                            ChipData('No')
                                          ],
                                          onChanged: (val) => safeSetState(() =>
                                              _model.choiceChipsPfWageComponentsUnderThresholdValue =
                                                  val?.firstOrNull),
                                          selectedChipStyle: ChipStyle(
                                            backgroundColor: Color(0xFFF9CF58),
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                            iconColor: Color(0xFF14181B),
                                            iconSize: 18.0,
                                            elevation: 4.0,
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                          ),
                                          unselectedChipStyle: ChipStyle(
                                            backgroundColor: Colors.white,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodySmall
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFF57636C),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodySmall
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodySmall
                                                              .fontStyle,
                                                    ),
                                            iconColor: Color(0xFF14181B),
                                            iconSize: 18.0,
                                            elevation: 4.0,
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                          ),
                                          chipSpacing: 12.0,
                                          multiselect: false,
                                          initialized: _model
                                                  .choiceChipsPfWageComponentsUnderThresholdValue !=
                                              null,
                                          alignment: WrapAlignment.start,
                                          controller: _model
                                                  .choiceChipsPfWageComponentsUnderThresholdValueController ??=
                                              FormFieldController<List<String>>(
                                            [
                                              (FFAppState().isUpdateYN == 1) &&
                                                      (VistoraApiGroup
                                                              .fetchPayGroupConfigurationByPuidCall
                                                              .status(
                                                            columnFetchPayGroupConfigurationByPuidResponse
                                                                .jsonBody,
                                                          ) ==
                                                          true)
                                                  ? VistoraApiGroup
                                                      .fetchPayGroupConfigurationByPuidCall
                                                      .pfWageComponentsUnderThreshold(
                                                      columnFetchPayGroupConfigurationByPuidResponse
                                                          .jsonBody,
                                                    )!
                                                  : 'No'
                                            ],
                                          ),
                                          wrapped: false,
                                        ),
                                      ].divide(SizedBox(height: 8.0)),
                                    ),
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Select Formula Tags for Auto-Computing CTC',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color: Colors.white,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Theme(
                                                  data: ThemeData(
                                                    checkboxTheme:
                                                        CheckboxThemeData(
                                                      visualDensity:
                                                          VisualDensity.compact,
                                                      materialTapTargetSize:
                                                          MaterialTapTargetSize
                                                              .shrinkWrap,
                                                      shape:
                                                          RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(4.0),
                                                      ),
                                                    ),
                                                    unselectedWidgetColor:
                                                        Color(0xFFE0E3E7),
                                                  ),
                                                  child: Checkbox(
                                                    value: _model
                                                        .checkboxCtcYearlyYnValue ??= (FFAppState()
                                                                .isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchPayGroupConfigurationByPuidCall
                                                                .status(
                                                              columnFetchPayGroupConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            true) &&
                                                        (VistoraApiGroup
                                                                .fetchPayGroupConfigurationByPuidCall
                                                                .ctcYearlyYn(
                                                              columnFetchPayGroupConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            1),
                                                    onChanged:
                                                        (newValue) async {
                                                      safeSetState(() => _model
                                                              .checkboxCtcYearlyYnValue =
                                                          newValue!);
                                                    },
                                                    side: (Color(0xFFE0E3E7) !=
                                                            null)
                                                        ? BorderSide(
                                                            width: 2,
                                                            color: Color(
                                                                0xFFE0E3E7)!,
                                                          )
                                                        : null,
                                                    activeColor:
                                                        Color(0xFF4B39EF),
                                                    checkColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .info,
                                                  ),
                                                ),
                                                Text(
                                                  'CTC Yearly',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Theme(
                                                  data: ThemeData(
                                                    checkboxTheme:
                                                        CheckboxThemeData(
                                                      visualDensity:
                                                          VisualDensity.compact,
                                                      materialTapTargetSize:
                                                          MaterialTapTargetSize
                                                              .shrinkWrap,
                                                      shape:
                                                          RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(4.0),
                                                      ),
                                                    ),
                                                    unselectedWidgetColor:
                                                        Color(0xFFE0E3E7),
                                                  ),
                                                  child: Checkbox(
                                                    value: _model
                                                        .checkboxMonthlyBasicYnValue ??= (FFAppState()
                                                                .isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchPayGroupConfigurationByPuidCall
                                                                .status(
                                                              columnFetchPayGroupConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            true) &&
                                                        (VistoraApiGroup
                                                                .fetchPayGroupConfigurationByPuidCall
                                                                .monthlyBasicYn(
                                                              columnFetchPayGroupConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            1),
                                                    onChanged:
                                                        (newValue) async {
                                                      safeSetState(() => _model
                                                              .checkboxMonthlyBasicYnValue =
                                                          newValue!);
                                                    },
                                                    side: (Color(0xFFE0E3E7) !=
                                                            null)
                                                        ? BorderSide(
                                                            width: 2,
                                                            color: Color(
                                                                0xFFE0E3E7)!,
                                                          )
                                                        : null,
                                                    activeColor:
                                                        Color(0xFF4B39EF),
                                                    checkColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .info,
                                                  ),
                                                ),
                                                Text(
                                                  'Monthly Basic',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Theme(
                                                  data: ThemeData(
                                                    checkboxTheme:
                                                        CheckboxThemeData(
                                                      visualDensity:
                                                          VisualDensity.compact,
                                                      materialTapTargetSize:
                                                          MaterialTapTargetSize
                                                              .shrinkWrap,
                                                      shape:
                                                          RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(4.0),
                                                      ),
                                                    ),
                                                    unselectedWidgetColor:
                                                        Color(0xFFE0E3E7),
                                                  ),
                                                  child: Checkbox(
                                                    value: _model
                                                        .checkboxLeaveEncashedOnGrosYnValue ??= (FFAppState()
                                                                .isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchPayGroupConfigurationByPuidCall
                                                                .status(
                                                              columnFetchPayGroupConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            true) &&
                                                        (VistoraApiGroup
                                                                .fetchPayGroupConfigurationByPuidCall
                                                                .leaveEncashedOnGrosYn(
                                                              columnFetchPayGroupConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            1),
                                                    onChanged:
                                                        (newValue) async {
                                                      safeSetState(() => _model
                                                              .checkboxLeaveEncashedOnGrosYnValue =
                                                          newValue!);
                                                    },
                                                    side: (Color(0xFFE0E3E7) !=
                                                            null)
                                                        ? BorderSide(
                                                            width: 2,
                                                            color: Color(
                                                                0xFFE0E3E7)!,
                                                          )
                                                        : null,
                                                    activeColor:
                                                        Color(0xFF4B39EF),
                                                    checkColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .info,
                                                  ),
                                                ),
                                                Text(
                                                  'Leave Encashed on Gross',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Theme(
                                                  data: ThemeData(
                                                    checkboxTheme:
                                                        CheckboxThemeData(
                                                      visualDensity:
                                                          VisualDensity.compact,
                                                      materialTapTargetSize:
                                                          MaterialTapTargetSize
                                                              .shrinkWrap,
                                                      shape:
                                                          RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(4.0),
                                                      ),
                                                    ),
                                                    unselectedWidgetColor:
                                                        Color(0xFFE0E3E7),
                                                  ),
                                                  child: Checkbox(
                                                    value: _model
                                                        .checkboxCostToCompanyYnValue ??= (FFAppState()
                                                                .isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchPayGroupConfigurationByPuidCall
                                                                .status(
                                                              columnFetchPayGroupConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            true) &&
                                                        (VistoraApiGroup
                                                                .fetchPayGroupConfigurationByPuidCall
                                                                .costToCompanyYn(
                                                              columnFetchPayGroupConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            1),
                                                    onChanged:
                                                        (newValue) async {
                                                      safeSetState(() => _model
                                                              .checkboxCostToCompanyYnValue =
                                                          newValue!);
                                                    },
                                                    side: (Color(0xFFE0E3E7) !=
                                                            null)
                                                        ? BorderSide(
                                                            width: 2,
                                                            color: Color(
                                                                0xFFE0E3E7)!,
                                                          )
                                                        : null,
                                                    activeColor:
                                                        Color(0xFF4B39EF),
                                                    checkColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .info,
                                                  ),
                                                ),
                                                Text(
                                                  'Cost to Company',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Theme(
                                                  data: ThemeData(
                                                    checkboxTheme:
                                                        CheckboxThemeData(
                                                      visualDensity:
                                                          VisualDensity.compact,
                                                      materialTapTargetSize:
                                                          MaterialTapTargetSize
                                                              .shrinkWrap,
                                                      shape:
                                                          RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(4.0),
                                                      ),
                                                    ),
                                                    unselectedWidgetColor:
                                                        Color(0xFFE0E3E7),
                                                  ),
                                                  child: Checkbox(
                                                    value: _model
                                                        .checkboxPBYnValue ??= (FFAppState()
                                                                .isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchPayGroupConfigurationByPuidCall
                                                                .status(
                                                              columnFetchPayGroupConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            true) &&
                                                        (VistoraApiGroup
                                                                .fetchPayGroupConfigurationByPuidCall
                                                                .pBYn(
                                                              columnFetchPayGroupConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            1),
                                                    onChanged:
                                                        (newValue) async {
                                                      safeSetState(() => _model
                                                              .checkboxPBYnValue =
                                                          newValue!);
                                                    },
                                                    side: (Color(0xFFE0E3E7) !=
                                                            null)
                                                        ? BorderSide(
                                                            width: 2,
                                                            color: Color(
                                                                0xFFE0E3E7)!,
                                                          )
                                                        : null,
                                                    activeColor:
                                                        Color(0xFF4B39EF),
                                                    checkColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .info,
                                                  ),
                                                ),
                                                Text(
                                                  'PB',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ],
                                            ),
                                          ].divide(SizedBox(width: 15.0)),
                                        ),
                                      ].divide(SizedBox(height: 12.0)),
                                    ),
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 4.0),
                                          child: Text(
                                            'Select CTC Allowances to Enable for this Pay Group',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  color: Colors.white,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                        ),
                                        if (FFAppState().isUpdateYN == 1)
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Flexible(
                                                child: TextFormField(
                                                  controller: _model
                                                          .textFieldPayGroupCTCAllowancesTextController ??=
                                                      TextEditingController(
                                                    text: FFAppState()
                                                                .isUpdateYN ==
                                                            1
                                                        ? VistoraApiGroup
                                                            .fetchPayGroupConfigurationByPuidCall
                                                            .cTCAllowances(
                                                            columnFetchPayGroupConfigurationByPuidResponse
                                                                .jsonBody,
                                                          )
                                                        : '',
                                                  ),
                                                  focusNode: _model
                                                      .textFieldPayGroupCTCAllowancesFocusNode,
                                                  autofocus: false,
                                                  readOnly: true,
                                                  obscureText: false,
                                                  decoration: InputDecoration(
                                                    isDense: true,
                                                    labelStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          color:
                                                              Color(0xFF57636C),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                    hintText:
                                                        'Select Allowances form dropdown',
                                                    hintStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          color:
                                                              Color(0xFFF2F5F7),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            Color(0x00000000),
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            Color(0x00000000),
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    errorBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    focusedErrorBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    filled: true,
                                                    fillColor:
                                                        Color(0xFFF2A665),
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFFF7F8F9),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  cursorColor:
                                                      Color(0xFF14181B),
                                                  validator: _model
                                                      .textFieldPayGroupCTCAllowancesTextControllerValidator
                                                      .asValidator(context),
                                                ),
                                              ),
                                              FFButtonWidget(
                                                onPressed: () async {
                                                  FFAppState()
                                                      .isPayGroupCtcAllowancesEditBtnYn = 1;
                                                  safeSetState(() {});
                                                },
                                                text: 'Edit',
                                                icon: Icon(
                                                  Icons.edit,
                                                  size: 16.0,
                                                ),
                                                options: FFButtonOptions(
                                                  width: 80.0,
                                                  height: 36.0,
                                                  padding: EdgeInsets.all(8.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  iconColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .info,
                                                  color: Color(0xFF39D7EF),
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  elevation: 0.0,
                                                  borderSide: BorderSide(
                                                    color: Colors.transparent,
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          18.0),
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 20.0)),
                                          ),
                                        if ((FFAppState().isUpdateYN == 0) ||
                                            (FFAppState()
                                                    .isPayGroupCtcAllowancesEditBtnYn ==
                                                1))
                                          Container(
                                            width: double.infinity,
                                            height: 50.0,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              border: Border.all(
                                                color: Color(0xFFE0E3E7),
                                                width: 1.0,
                                              ),
                                            ),
                                            child: FlutterFlowDropDown<String>(
                                              multiSelectController: _model
                                                      .dropDownCTCAllowancesValueController ??=
                                                  FormListFieldController<
                                                      String>(null),
                                              options: [
                                                'Term Insurance',
                                                'APLB',
                                                'Performance Bonus',
                                                'APLB Payable',
                                                'Allowance 5',
                                                'Allowance 6',
                                                'Allowance 7',
                                                'Allowance 8',
                                                'Allowance 9',
                                                'Allowance 10',
                                                'Allowance 11',
                                                'Allowance 12',
                                                'Allowance 13',
                                                'Allowance 14',
                                                'Allowance 15',
                                                'Allowance 16',
                                                'Allowance 17',
                                                'Allowance 18'
                                              ],
                                              width: 200.0,
                                              height: 40.0,
                                              searchHintTextStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF57636C),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                              searchTextStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF14181B),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                              hintText: 'Select...',
                                              searchHintText: 'Search...',
                                              icon: Icon(
                                                Icons
                                                    .keyboard_arrow_down_rounded,
                                                color: Color(0xFF57636C),
                                                size: 24.0,
                                              ),
                                              fillColor: Color(0xC3FAF4CA),
                                              elevation: 2.0,
                                              borderColor: Colors.transparent,
                                              borderWidth: 0.0,
                                              borderRadius: 8.0,
                                              margin: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      12.0, 0.0, 12.0, 0.0),
                                              hidesUnderline: true,
                                              isOverButton: false,
                                              isSearchable: true,
                                              isMultiSelect: true,
                                              onMultiSelectChanged:
                                                  (val) async {
                                                safeSetState(() => _model
                                                        .dropDownCTCAllowancesValue =
                                                    val);
                                                FFAppState()
                                                        .DropdownMultiSelectPayGroupConfigCtcAllowances =
                                                    functions
                                                        .getNamesBySelectionFromDropDown(
                                                            _model
                                                                .dropDownCTCAllowancesValue
                                                                ?.toList())!;
                                                safeSetState(() {});
                                                safeSetState(() {
                                                  _model.textFieldPayGroupCTCAllowancesTextController
                                                          ?.text =
                                                      functions
                                                          .getNamesBySelectionFromDropDown(
                                                              _model
                                                                  .dropDownCTCAllowancesValue
                                                                  ?.toList())!;
                                                });
                                              },
                                            ),
                                          ),
                                      ].divide(SizedBox(height: 10.0)),
                                    ),
                                  ].divide(SizedBox(height: 16.0)),
                                ),
                              ].divide(SizedBox(height: 16.0)),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            20.0, 0.0, 20.0, 0.0),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0xA4EF399C), Color(0xFFD1D1D1)],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(0.0, -1.0),
                              end: AlignmentDirectional(0, 1.0),
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                            border: Border.all(
                              color: Color(0xFFF608BD),
                              width: 1.0,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(15.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Applicability',
                                  style: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .override(
                                        font: GoogleFonts.interTight(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleMedium
                                                  .fontStyle,
                                        ),
                                        color: Color(0xFFF5F5F6),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .fontStyle,
                                      ),
                                ),
                                if (FFAppState().isUpdateYN == 1)
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12.0),
                                      border: Border.all(
                                        color: Color(0xFFE0E3E7),
                                        width: 1.0,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          16.0, 16.0, 16.0, 16.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Applicability',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .labelMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF57636C),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                                Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  8.0,
                                                                  0.0,
                                                                  8.0,
                                                                  0.0),
                                                      child: Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          gradient:
                                                              LinearGradient(
                                                            colors: [
                                                              Color(0xFFF2C485),
                                                              Color(0xFFD25939)
                                                            ],
                                                            stops: [0.0, 1.0],
                                                            begin:
                                                                AlignmentDirectional(
                                                                    0.0, -1.0),
                                                            end:
                                                                AlignmentDirectional(
                                                                    0, 1.0),
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      20.0),
                                                        ),
                                                        child: TextFormField(
                                                          controller: _model
                                                                  .textFieldUpdateApplicabilityTextController ??=
                                                              TextEditingController(
                                                            text: (FFAppState()
                                                                            .isUpdateYN ==
                                                                        1) &&
                                                                    (VistoraApiGroup
                                                                            .fetchPayGroupConfigurationByPuidCall
                                                                            .status(
                                                                          columnFetchPayGroupConfigurationByPuidResponse
                                                                              .jsonBody,
                                                                        ) ==
                                                                        true)
                                                                ? VistoraApiGroup
                                                                    .fetchPayGroupConfigurationByPuidCall
                                                                    .applicableOn(
                                                                    columnFetchPayGroupConfigurationByPuidResponse
                                                                        .jsonBody,
                                                                  )
                                                                : '',
                                                          ),
                                                          focusNode: _model
                                                              .textFieldUpdateApplicabilityFocusNode,
                                                          autofocus: false,
                                                          readOnly: true,
                                                          obscureText: false,
                                                          decoration:
                                                              InputDecoration(
                                                            isDense: true,
                                                            labelStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      color: Color(
                                                                          0xFF57636C),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontStyle,
                                                                    ),
                                                            hintText:
                                                                'TextField',
                                                            hintStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      color: Color(
                                                                          0xFFF2F5F7),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontStyle,
                                                                    ),
                                                            enabledBorder:
                                                                OutlineInputBorder(
                                                              borderSide:
                                                                  BorderSide(
                                                                color: Color(
                                                                    0x00000000),
                                                                width: 1.0,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                            focusedBorder:
                                                                OutlineInputBorder(
                                                              borderSide:
                                                                  BorderSide(
                                                                color: Color(
                                                                    0x00000000),
                                                                width: 1.0,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                            errorBorder:
                                                                OutlineInputBorder(
                                                              borderSide:
                                                                  BorderSide(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .error,
                                                                width: 1.0,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                            focusedErrorBorder:
                                                                OutlineInputBorder(
                                                              borderSide:
                                                                  BorderSide(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .error,
                                                                width: 1.0,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                            filled: true,
                                                            fillColor: Color(
                                                                0xFFF2A665),
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: Color(
                                                                    0xFFF7F8F9),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                          cursorColor:
                                                              Color(0xFF14181B),
                                                          validator: _model
                                                              .textFieldUpdateApplicabilityTextControllerValidator
                                                              .asValidator(
                                                                  context),
                                                        ),
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(height: 6.0)),
                                                ),
                                              ].divide(SizedBox(height: 8.0)),
                                            ),
                                          ),
                                          FFButtonWidget(
                                            onPressed: () async {
                                              FFAppState()
                                                  .isAutomationWorkFlowEditBtnApplicabilityYN = 1;
                                              safeSetState(() {});
                                            },
                                            text: 'Edit',
                                            icon: Icon(
                                              Icons.edit,
                                              size: 16.0,
                                            ),
                                            options: FFButtonOptions(
                                              width: 80.0,
                                              height: 36.0,
                                              padding: EdgeInsets.all(8.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              iconColor:
                                                  FlutterFlowTheme.of(context)
                                                      .info,
                                              color: Color(0xFF39D7EF),
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                              elevation: 0.0,
                                              borderSide: BorderSide(
                                                color: Colors.transparent,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(18.0),
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 12.0)),
                                      ),
                                    ),
                                  ),
                                if ((FFAppState().isUpdateYN == 0) ||
                                    (FFAppState()
                                            .isAutomationWorkFlowEditBtnApplicabilityYN ==
                                        1))
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        width: double.infinity,
                                        height: 50.0,
                                        decoration: BoxDecoration(
                                          color: Color(0xFFF1F4F8),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                          border: Border.all(
                                            color: Color(0xFFE0E3E7),
                                            width: 1.0,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        5.0, 0.0, 5.0, 0.0),
                                                child:
                                                    FlutterFlowDropDown<String>(
                                                  controller: _model
                                                          .dropDownApplicabilityValueController ??=
                                                      FormFieldController<
                                                          String>(
                                                    _model.dropDownApplicabilityValue ??=
                                                        (FFAppState().isUpdateYN ==
                                                                    1) &&
                                                                (VistoraApiGroup
                                                                        .fetchPayGroupConfigurationByPuidCall
                                                                        .status(
                                                                      columnFetchPayGroupConfigurationByPuidResponse
                                                                          .jsonBody,
                                                                    ) ==
                                                                    true)
                                                            ? VistoraApiGroup
                                                                .fetchPayGroupConfigurationByPuidCall
                                                                .applicabilityType(
                                                                columnFetchPayGroupConfigurationByPuidResponse
                                                                    .jsonBody,
                                                              )
                                                            : '',
                                                  ),
                                                  options: [
                                                    'Company',
                                                    'Business Unit',
                                                    'Grade',
                                                    'Level',
                                                    'Designation',
                                                    'Department',
                                                    'Sub Department',
                                                    'Employee'
                                                  ],
                                                  onChanged: (val) async {
                                                    safeSetState(() => _model
                                                            .dropDownApplicabilityValue =
                                                        val);
                                                    safeSetState(() {
                                                      _model
                                                          .dropDownApplicabilityTypesValueController
                                                          ?.reset();
                                                      _model.dropDownApplicabilityTypesValue =
                                                          null;
                                                    });
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                          _model
                                                              .dropDownApplicabilityValue!,
                                                          style: TextStyle(
                                                            color: Color(
                                                                0xFF14181B),
                                                          ),
                                                        ),
                                                        duration: Duration(
                                                            milliseconds: 4000),
                                                        backgroundColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondary,
                                                      ),
                                                    );
                                                    if (_model
                                                            .dropDownApplicabilityValue ==
                                                        'Business Unit') {
                                                      _model.apiResultBusinessUnit =
                                                          await VistoraApiGroup
                                                              .fetchBusinessUnitCall
                                                              .call(
                                                        corpId:
                                                            FFAppState().CorpId,
                                                      );

                                                      if ((_model
                                                              .apiResultBusinessUnit
                                                              ?.succeeded ??
                                                          true)) {
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                              _model
                                                                  .dropDownApplicabilityValue!,
                                                              style: TextStyle(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryText,
                                                              ),
                                                            ),
                                                            duration: Duration(
                                                                milliseconds:
                                                                    4000),
                                                            backgroundColor:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondary,
                                                          ),
                                                        );
                                                      }
                                                    }
                                                    if (_model
                                                            .dropDownApplicabilityValue ==
                                                        'Company') {
                                                      _model.apiResultCompanyName =
                                                          await VistoraApiGroup
                                                              .fetchCompanyDetailsByCorpIdCall
                                                              .call(
                                                        corpId:
                                                            FFAppState().CorpId,
                                                      );

                                                      if ((_model
                                                              .apiResultCompanyName
                                                              ?.succeeded ??
                                                          true)) {
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                              _model
                                                                  .dropDownApplicabilityValue!,
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xFF14181B),
                                                              ),
                                                            ),
                                                            duration: Duration(
                                                                milliseconds:
                                                                    4000),
                                                            backgroundColor:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondary,
                                                          ),
                                                        );
                                                      }
                                                    }
                                                    if (_model
                                                            .dropDownApplicabilityValue ==
                                                        'Grade') {
                                                      _model.apiResultGrade =
                                                          await VistoraApiGroup
                                                              .fetchGradeByCorpIdCall
                                                              .call(
                                                        corpId:
                                                            FFAppState().CorpId,
                                                      );

                                                      if ((_model.apiResultGrade
                                                              ?.succeeded ??
                                                          true)) {
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                              _model
                                                                  .dropDownApplicabilityValue!,
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xFF14181B),
                                                              ),
                                                            ),
                                                            duration: Duration(
                                                                milliseconds:
                                                                    4000),
                                                            backgroundColor:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondary,
                                                          ),
                                                        );
                                                      }
                                                    }
                                                    if (_model
                                                            .dropDownApplicabilityValue ==
                                                        'Level') {
                                                      _model.apiResultLevel =
                                                          await VistoraApiGroup
                                                              .fetchAllLevelsByCorpIdCall
                                                              .call(
                                                        corpId:
                                                            FFAppState().CorpId,
                                                      );

                                                      if ((_model.apiResultLevel
                                                              ?.succeeded ??
                                                          true)) {
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                              _model
                                                                  .dropDownApplicabilityValue!,
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xFF14181B),
                                                              ),
                                                            ),
                                                            duration: Duration(
                                                                milliseconds:
                                                                    4000),
                                                            backgroundColor:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondary,
                                                          ),
                                                        );
                                                      }
                                                    }
                                                    if (_model
                                                            .dropDownApplicabilityValue ==
                                                        'Designation') {
                                                      _model.apiResultDesignation =
                                                          await VistoraApiGroup
                                                              .fetchAllDesignationByCorpIdCall
                                                              .call(
                                                        corpId:
                                                            FFAppState().CorpId,
                                                      );

                                                      if ((_model
                                                              .apiResultDesignation
                                                              ?.succeeded ??
                                                          true)) {
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                              _model
                                                                  .dropDownApplicabilityValue!,
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xFF14181B),
                                                              ),
                                                            ),
                                                            duration: Duration(
                                                                milliseconds:
                                                                    4000),
                                                            backgroundColor:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondary,
                                                          ),
                                                        );
                                                      }
                                                    }
                                                    if (_model
                                                            .dropDownApplicabilityValue ==
                                                        'Department') {
                                                      _model.apiResultDepartment =
                                                          await VistoraApiGroup
                                                              .fetchDepartmentByCoprIdCall
                                                              .call(
                                                        corpId:
                                                            FFAppState().CorpId,
                                                      );

                                                      if ((_model
                                                              .apiResultDepartment
                                                              ?.succeeded ??
                                                          true)) {
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                              _model
                                                                  .dropDownApplicabilityValue!,
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xFF14181B),
                                                              ),
                                                            ),
                                                            duration: Duration(
                                                                milliseconds:
                                                                    4000),
                                                            backgroundColor:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondary,
                                                          ),
                                                        );
                                                      }
                                                    }
                                                    if (_model
                                                            .dropDownApplicabilityValue ==
                                                        'Sub Department') {
                                                      _model.apiResultSubDepartment =
                                                          await VistoraApiGroup
                                                              .fetchSubDepartmentByCorpIdCall
                                                              .call(
                                                        corpId:
                                                            FFAppState().CorpId,
                                                      );

                                                      if ((_model
                                                              .apiResultSubDepartment
                                                              ?.succeeded ??
                                                          true)) {
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                              _model
                                                                  .dropDownApplicabilityValue!,
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xFF14181B),
                                                              ),
                                                            ),
                                                            duration: Duration(
                                                                milliseconds:
                                                                    4000),
                                                            backgroundColor:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondary,
                                                          ),
                                                        );
                                                      }
                                                    }
                                                    if (_model
                                                            .dropDownApplicabilityValue ==
                                                        'Employee') {
                                                      _model.apiResultEmployee =
                                                          await VistoraApiGroup
                                                              .fetchEmployeeDetailsWithEmpCodeByCorpIdCall
                                                              .call(
                                                        corpId:
                                                            FFAppState().CorpId,
                                                      );

                                                      if ((_model
                                                              .apiResultEmployee
                                                              ?.succeeded ??
                                                          true)) {
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                              _model
                                                                  .dropDownApplicabilityValue!,
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xFF14181B),
                                                              ),
                                                            ),
                                                            duration: Duration(
                                                                milliseconds:
                                                                    4000),
                                                            backgroundColor:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondary,
                                                          ),
                                                        );
                                                      }
                                                    }

                                                    safeSetState(() {});
                                                  },
                                                  width: 200.0,
                                                  height: 40.0,
                                                  searchHintTextStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
                                                              fontWeight:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                            ),
                                                            color: Color(
                                                                0xFF57636C),
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                  searchTextStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
                                                              fontWeight:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF14181B),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  hintText: 'Select AnyOne',
                                                  searchHintText: 'Search...',
                                                  icon: Icon(
                                                    Icons
                                                        .keyboard_arrow_down_rounded,
                                                    color: Color(0xFF57636C),
                                                    size: 24.0,
                                                  ),
                                                  fillColor: Colors.white,
                                                  elevation: 2.0,
                                                  borderColor:
                                                      Color(0x00ADABAB),
                                                  borderWidth: 0.0,
                                                  borderRadius: 8.0,
                                                  margin: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          12.0, 0.0, 12.0, 0.0),
                                                  hidesUnderline: true,
                                                  isOverButton: false,
                                                  isSearchable: true,
                                                  isMultiSelect: false,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        width: double.infinity,
                                        height: 50.0,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child:
                                                  FlutterFlowDropDown<String>(
                                                multiSelectController: _model
                                                        .dropDownApplicabilityTypesValueController ??=
                                                    FormListFieldController<
                                                        String>(null),
                                                options: () {
                                                  if ((_model.dropDownApplicabilityValue ==
                                                          'Company') &&
                                                      (VistoraApiGroup
                                                                  .fetchCompanyDetailsByCorpIdCall
                                                                  .data(
                                                                (_model.apiResultCompanyName
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              ) !=
                                                              null &&
                                                          (VistoraApiGroup
                                                                  .fetchCompanyDetailsByCorpIdCall
                                                                  .data(
                                                            (_model.apiResultCompanyName
                                                                    ?.jsonBody ??
                                                                ''),
                                                          ))!
                                                              .isNotEmpty)) {
                                                    return VistoraApiGroup
                                                        .fetchCompanyDetailsByCorpIdCall
                                                        .companyname(
                                                      (_model.apiResultCompanyName
                                                              ?.jsonBody ??
                                                          ''),
                                                    )!;
                                                  } else if ((_model
                                                              .dropDownApplicabilityValue ==
                                                          'Business Unit') &&
                                                      (VistoraApiGroup
                                                                  .fetchBusinessUnitCall
                                                                  .data(
                                                                (_model.apiResultBusinessUnit
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              ) !=
                                                              null &&
                                                          (VistoraApiGroup
                                                                  .fetchBusinessUnitCall
                                                                  .data(
                                                            (_model.apiResultBusinessUnit
                                                                    ?.jsonBody ??
                                                                ''),
                                                          ))!
                                                              .isNotEmpty)) {
                                                    return VistoraApiGroup
                                                        .fetchBusinessUnitCall
                                                        .businessunitname(
                                                      (_model.apiResultBusinessUnit
                                                              ?.jsonBody ??
                                                          ''),
                                                    )!;
                                                  } else if ((_model
                                                              .dropDownApplicabilityValue ==
                                                          'Designation') &&
                                                      (VistoraApiGroup
                                                                  .fetchAllDesignationByCorpIdCall
                                                                  .data(
                                                                (_model.apiResultDesignation
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              ) !=
                                                              null &&
                                                          (VistoraApiGroup
                                                                  .fetchAllDesignationByCorpIdCall
                                                                  .data(
                                                            (_model.apiResultDesignation
                                                                    ?.jsonBody ??
                                                                ''),
                                                          ))!
                                                              .isNotEmpty)) {
                                                    return VistoraApiGroup
                                                        .fetchAllDesignationByCorpIdCall
                                                        .designationname(
                                                      (_model.apiResultDesignation
                                                              ?.jsonBody ??
                                                          ''),
                                                    )!;
                                                  } else if ((_model
                                                              .dropDownApplicabilityValue ==
                                                          'Department') &&
                                                      (VistoraApiGroup
                                                                  .fetchDepartmentByCoprIdCall
                                                                  .data(
                                                                (_model.apiResultDepartment
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              ) !=
                                                              null &&
                                                          (VistoraApiGroup
                                                                  .fetchDepartmentByCoprIdCall
                                                                  .data(
                                                            (_model.apiResultDepartment
                                                                    ?.jsonBody ??
                                                                ''),
                                                          ))!
                                                              .isNotEmpty)) {
                                                    return VistoraApiGroup
                                                        .fetchDepartmentByCoprIdCall
                                                        .departmentname(
                                                      (_model.apiResultDepartment
                                                              ?.jsonBody ??
                                                          ''),
                                                    )!;
                                                  } else if ((_model
                                                              .dropDownApplicabilityValue ==
                                                          'Sub Department') &&
                                                      (VistoraApiGroup
                                                                  .fetchSubDepartmentByCorpIdCall
                                                                  .data(
                                                                (_model.apiResultSubDepartment
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              ) !=
                                                              null &&
                                                          (VistoraApiGroup
                                                                  .fetchSubDepartmentByCorpIdCall
                                                                  .data(
                                                            (_model.apiResultSubDepartment
                                                                    ?.jsonBody ??
                                                                ''),
                                                          ))!
                                                              .isNotEmpty)) {
                                                    return VistoraApiGroup
                                                        .fetchSubDepartmentByCorpIdCall
                                                        .subdepartmentname(
                                                      (_model.apiResultSubDepartment
                                                              ?.jsonBody ??
                                                          ''),
                                                    )!;
                                                  } else if ((_model
                                                              .dropDownApplicabilityValue ==
                                                          'Employee') &&
                                                      (VistoraApiGroup
                                                                  .fetchEmployeeDetailsWithEmpCodeByCorpIdCall
                                                                  .data(
                                                                (_model.apiResultEmployee
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              ) !=
                                                              null &&
                                                          (VistoraApiGroup
                                                                  .fetchEmployeeDetailsWithEmpCodeByCorpIdCall
                                                                  .data(
                                                            (_model.apiResultEmployee
                                                                    ?.jsonBody ??
                                                                ''),
                                                          ))!
                                                              .isNotEmpty)) {
                                                    return VistoraApiGroup
                                                        .fetchEmployeeDetailsWithEmpCodeByCorpIdCall
                                                        .fullname(
                                                      (_model.apiResultEmployee
                                                              ?.jsonBody ??
                                                          ''),
                                                    )!;
                                                  } else {
                                                    return ['No Data'];
                                                  }
                                                }(),
                                                width: 200.0,
                                                height: 40.0,
                                                textStyle: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFF14181B),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                                hintText: 'Select one or more',
                                                icon: Icon(
                                                  Icons
                                                      .keyboard_arrow_down_rounded,
                                                  color: Color(0xFF57636C),
                                                  size: 24.0,
                                                ),
                                                fillColor: Color(0xC4FBBCBC),
                                                elevation: 2.0,
                                                borderColor: Color(0x00919090),
                                                borderWidth: 0.0,
                                                borderRadius: 8.0,
                                                margin: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 0.0, 12.0, 0.0),
                                                hidesUnderline: true,
                                                isOverButton: false,
                                                isSearchable: false,
                                                isMultiSelect: true,
                                                onMultiSelectChanged:
                                                    (val) async {
                                                  safeSetState(() => _model
                                                          .dropDownApplicabilityTypesValue =
                                                      val);
                                                  FFAppState()
                                                          .AutomationWorkflowApplicabilityDropdownMultiSelect =
                                                      functions
                                                          .getNamesBySelectionFromDropDown(
                                                              _model
                                                                  .dropDownApplicabilityTypesValue
                                                                  ?.toList())!;
                                                  safeSetState(() {});
                                                  safeSetState(() {
                                                    _model
                                                        .textFieldUpdateApplicabilityTextController
                                                        ?.text = (FFAppState()
                                                                    .isUpdateYN ==
                                                                1) &&
                                                            (VistoraApiGroup
                                                                    .fetchPayGroupConfigurationByPuidCall
                                                                    .status(
                                                                  columnFetchPayGroupConfigurationByPuidResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                true)
                                                        ? VistoraApiGroup
                                                            .fetchPayGroupConfigurationByPuidCall
                                                            .applicableOn(
                                                            columnFetchPayGroupConfigurationByPuidResponse
                                                                .jsonBody,
                                                          )!
                                                        : '';
                                                  });
                                                  safeSetState(() {
                                                    _model.textFieldUpdateApplicabilityTextController
                                                            ?.text =
                                                        FFAppState()
                                                            .AutomationWorkflowApplicabilityDropdownMultiSelect;
                                                  });
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ].divide(SizedBox(height: 12.0)),
                                  ),
                              ].divide(SizedBox(height: 16.0)),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            20.0, 0.0, 20.0, 0.0),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0xFFE0FFFF), Color(0xFF7EFFE7)],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(0.0, -1.0),
                              end: AlignmentDirectional(0, 1.0),
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                            border: Border.all(
                              color: Color(0xFF00FFD8),
                              width: 1.0,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(20.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Advance Applicability (Optional)',
                                  style: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .override(
                                        font: GoogleFonts.interTight(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleMedium
                                                  .fontStyle,
                                        ),
                                        color: Color(0xFFF2A787),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .fontStyle,
                                      ),
                                ),
                                if (FFAppState().isUpdateYN == 1)
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12.0),
                                      border: Border.all(
                                        color: Color(0xFFE0E3E7),
                                        width: 1.0,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          16.0, 16.0, 16.0, 16.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Advance Applicability',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .labelMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF57636C),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                                Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  8.0,
                                                                  0.0,
                                                                  8.0,
                                                                  0.0),
                                                      child: Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          gradient:
                                                              LinearGradient(
                                                            colors: [
                                                              Color(0xFFF2C485),
                                                              Color(0xFFD25939)
                                                            ],
                                                            stops: [0.0, 1.0],
                                                            begin:
                                                                AlignmentDirectional(
                                                                    0.0, -1.0),
                                                            end:
                                                                AlignmentDirectional(
                                                                    0, 1.0),
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      20.0),
                                                        ),
                                                        child: TextFormField(
                                                          controller: _model
                                                                  .textFieldUpdateAdvanceApplicabilityTextController ??=
                                                              TextEditingController(
                                                            text: (FFAppState()
                                                                            .isUpdateYN ==
                                                                        1) &&
                                                                    (VistoraApiGroup
                                                                            .fetchPayGroupConfigurationByPuidCall
                                                                            .status(
                                                                          columnFetchPayGroupConfigurationByPuidResponse
                                                                              .jsonBody,
                                                                        ) ==
                                                                        true)
                                                                ? VistoraApiGroup
                                                                    .fetchPayGroupConfigurationByPuidCall
                                                                    .advanceApplicableOn(
                                                                    columnFetchPayGroupConfigurationByPuidResponse
                                                                        .jsonBody,
                                                                  )
                                                                : '',
                                                          ),
                                                          focusNode: _model
                                                              .textFieldUpdateAdvanceApplicabilityFocusNode,
                                                          autofocus: false,
                                                          readOnly: true,
                                                          obscureText: false,
                                                          decoration:
                                                              InputDecoration(
                                                            isDense: true,
                                                            labelStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      color: Color(
                                                                          0xFF57636C),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontStyle,
                                                                    ),
                                                            hintText:
                                                                'TextField',
                                                            hintStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      color: Color(
                                                                          0xFFF2F5F7),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontStyle,
                                                                    ),
                                                            enabledBorder:
                                                                OutlineInputBorder(
                                                              borderSide:
                                                                  BorderSide(
                                                                color: Color(
                                                                    0x00000000),
                                                                width: 1.0,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                            focusedBorder:
                                                                OutlineInputBorder(
                                                              borderSide:
                                                                  BorderSide(
                                                                color: Color(
                                                                    0x00000000),
                                                                width: 1.0,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                            errorBorder:
                                                                OutlineInputBorder(
                                                              borderSide:
                                                                  BorderSide(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .error,
                                                                width: 1.0,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                            focusedErrorBorder:
                                                                OutlineInputBorder(
                                                              borderSide:
                                                                  BorderSide(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .error,
                                                                width: 1.0,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                            filled: true,
                                                            fillColor: Color(
                                                                0xFFF2A665),
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: Color(
                                                                    0xFFF7F8F9),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                          cursorColor:
                                                              Color(0xFF14181B),
                                                          validator: _model
                                                              .textFieldUpdateAdvanceApplicabilityTextControllerValidator
                                                              .asValidator(
                                                                  context),
                                                        ),
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(height: 6.0)),
                                                ),
                                              ].divide(SizedBox(height: 8.0)),
                                            ),
                                          ),
                                          FFButtonWidget(
                                            onPressed: () async {
                                              FFAppState()
                                                  .isAutomationWorkFlowEditBtnAdvanceApplicabilityYN = 1;
                                              safeSetState(() {});
                                            },
                                            text: 'Edit',
                                            icon: Icon(
                                              Icons.edit,
                                              size: 16.0,
                                            ),
                                            options: FFButtonOptions(
                                              width: 80.0,
                                              height: 36.0,
                                              padding: EdgeInsets.all(8.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              iconColor:
                                                  FlutterFlowTheme.of(context)
                                                      .info,
                                              color: Color(0xFF39D7EF),
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                              elevation: 0.0,
                                              borderSide: BorderSide(
                                                color: Colors.transparent,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(18.0),
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 12.0)),
                                      ),
                                    ),
                                  ),
                                if ((FFAppState().isUpdateYN == 0) ||
                                    (FFAppState()
                                            .isAutomationWorkFlowEditBtnAdvanceApplicabilityYN ==
                                        1))
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'What would you like to set your advance applicability on?',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF14181B),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                      Container(
                                        width: double.infinity,
                                        height: 50.0,
                                        decoration: BoxDecoration(
                                          color: Color(0xFFF1F4F8),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                          border: Border.all(
                                            color: Color(0xFFE0E3E7),
                                            width: 1.0,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        5.0, 0.0, 5.0, 0.0),
                                                child:
                                                    FlutterFlowDropDown<String>(
                                                  controller: _model
                                                          .dropDownAdvanceApplicabilityValueController ??=
                                                      FormFieldController<
                                                          String>(
                                                    _model
                                                        .dropDownAdvanceApplicabilityValue ??= (FFAppState()
                                                                    .isUpdateYN ==
                                                                1) &&
                                                            (VistoraApiGroup
                                                                    .fetchPayGroupConfigurationByPuidCall
                                                                    .status(
                                                                  columnFetchPayGroupConfigurationByPuidResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                true)
                                                        ? VistoraApiGroup
                                                            .fetchPayGroupConfigurationByPuidCall
                                                            .advanceApplicabilityType(
                                                            columnFetchPayGroupConfigurationByPuidResponse
                                                                .jsonBody,
                                                          )
                                                        : '',
                                                  ),
                                                  options: [
                                                    'None',
                                                    'Employment Type',
                                                    'Employee Other Status ID',
                                                    'Employment Status',
                                                    'Tenure',
                                                    'Sub Branch',
                                                    'Branch',
                                                    'Region'
                                                  ],
                                                  onChanged: (val) async {
                                                    safeSetState(() => _model
                                                            .dropDownAdvanceApplicabilityValue =
                                                        val);
                                                    safeSetState(() {
                                                      _model
                                                          .dropDownAdvanceApplicabilityOptionValueController
                                                          ?.reset();
                                                      _model.dropDownAdvanceApplicabilityOptionValue =
                                                          null;
                                                    });
                                                    if (_model
                                                            .dropDownAdvanceApplicabilityValue ==
                                                        'Employment Type') {
                                                      _model.apiResultEmploymentType =
                                                          await VistoraApiGroup
                                                              .allEmploymentTypeCall
                                                              .call(
                                                        corpId:
                                                            FFAppState().CorpId,
                                                      );

                                                      if ((_model
                                                              .apiResultEmploymentType
                                                              ?.succeeded ??
                                                          true)) {
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                              _model
                                                                  .dropDownAdvanceApplicabilityValue!,
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xFF14181B),
                                                              ),
                                                            ),
                                                            duration: Duration(
                                                                milliseconds:
                                                                    4000),
                                                            backgroundColor:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondary,
                                                          ),
                                                        );
                                                      }
                                                    }
                                                    if (_model
                                                            .dropDownAdvanceApplicabilityValue ==
                                                        'Employment Status') {
                                                      _model.apiResultEmploymentStatus =
                                                          await VistoraApiGroup
                                                              .allEmploymentStatusCall
                                                              .call(
                                                        corpId:
                                                            FFAppState().CorpId,
                                                      );

                                                      if ((_model
                                                              .apiResultEmploymentStatus
                                                              ?.succeeded ??
                                                          true)) {
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                              _model
                                                                  .dropDownAdvanceApplicabilityValue!,
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xFF14181B),
                                                              ),
                                                            ),
                                                            duration: Duration(
                                                                milliseconds:
                                                                    4000),
                                                            backgroundColor:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondary,
                                                          ),
                                                        );
                                                      }
                                                    }
                                                    if (_model
                                                            .dropDownAdvanceApplicabilityValue ==
                                                        'Sub Branch') {
                                                      _model.apiResultSubBranch =
                                                          await VistoraApiGroup
                                                              .allSubBranchCall
                                                              .call(
                                                        corpId:
                                                            FFAppState().CorpId,
                                                      );

                                                      if ((_model
                                                              .apiResultSubBranch
                                                              ?.succeeded ??
                                                          true)) {
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                              _model
                                                                  .dropDownAdvanceApplicabilityValue!,
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xFF14181B),
                                                              ),
                                                            ),
                                                            duration: Duration(
                                                                milliseconds:
                                                                    4000),
                                                            backgroundColor:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondary,
                                                          ),
                                                        );
                                                      }
                                                    }
                                                    if (_model
                                                            .dropDownAdvanceApplicabilityValue ==
                                                        'Branch') {
                                                      _model.apiResultBranch =
                                                          await VistoraApiGroup
                                                              .allBranchCall
                                                              .call(
                                                        corpId:
                                                            FFAppState().CorpId,
                                                      );

                                                      if ((_model
                                                              .apiResultBranch
                                                              ?.succeeded ??
                                                          true)) {
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                              _model
                                                                  .dropDownAdvanceApplicabilityValue!,
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xFF14181B),
                                                              ),
                                                            ),
                                                            duration: Duration(
                                                                milliseconds:
                                                                    4000),
                                                            backgroundColor:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondary,
                                                          ),
                                                        );
                                                      }
                                                    }
                                                    if (_model
                                                            .dropDownAdvanceApplicabilityValue ==
                                                        'Region') {
                                                      _model.apiResultRegion =
                                                          await VistoraApiGroup
                                                              .allRegionCall
                                                              .call(
                                                        corpId:
                                                            FFAppState().CorpId,
                                                      );

                                                      if ((_model
                                                              .apiResultRegion
                                                              ?.succeeded ??
                                                          true)) {
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                              _model
                                                                  .dropDownAdvanceApplicabilityValue!,
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xFF14181B),
                                                              ),
                                                            ),
                                                            duration: Duration(
                                                                milliseconds:
                                                                    4000),
                                                            backgroundColor:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondary,
                                                          ),
                                                        );
                                                      }
                                                    }

                                                    safeSetState(() {});
                                                  },
                                                  width: 200.0,
                                                  height: 40.0,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF14181B),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  hintText: 'Select...',
                                                  icon: Icon(
                                                    Icons
                                                        .keyboard_arrow_down_rounded,
                                                    color: Color(0xFF57636C),
                                                    size: 24.0,
                                                  ),
                                                  fillColor: Colors.white,
                                                  elevation: 2.0,
                                                  borderColor:
                                                      Colors.transparent,
                                                  borderWidth: 0.0,
                                                  borderRadius: 8.0,
                                                  margin: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          12.0, 0.0, 12.0, 0.0),
                                                  hidesUnderline: true,
                                                  isOverButton: false,
                                                  isSearchable: false,
                                                  isMultiSelect: false,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        width: double.infinity,
                                        height: 50.0,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child:
                                                  FlutterFlowDropDown<String>(
                                                multiSelectController: _model
                                                        .dropDownAdvanceApplicabilityOptionValueController ??=
                                                    FormListFieldController<
                                                        String>(null),
                                                options: () {
                                                  if ((_model.dropDownAdvanceApplicabilityValue ==
                                                          'Employment Type') &&
                                                      (VistoraApiGroup
                                                                  .allEmploymentTypeCall
                                                                  .data(
                                                                (_model.apiResultEmploymentType
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              ) !=
                                                              null &&
                                                          (VistoraApiGroup
                                                                  .allEmploymentTypeCall
                                                                  .data(
                                                            (_model.apiResultEmploymentType
                                                                    ?.jsonBody ??
                                                                ''),
                                                          ))!
                                                              .isNotEmpty)) {
                                                    return VistoraApiGroup
                                                        .allEmploymentTypeCall
                                                        .emptype(
                                                      (_model.apiResultEmploymentType
                                                              ?.jsonBody ??
                                                          ''),
                                                    )!;
                                                  } else if ((_model
                                                              .dropDownAdvanceApplicabilityValue ==
                                                          'Employment Status') &&
                                                      (VistoraApiGroup
                                                                  .allEmploymentStatusCall
                                                                  .empstatus(
                                                                (_model.apiResultEmploymentStatus
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              ) !=
                                                              null &&
                                                          (VistoraApiGroup
                                                                  .allEmploymentStatusCall
                                                                  .empstatus(
                                                            (_model.apiResultEmploymentStatus
                                                                    ?.jsonBody ??
                                                                ''),
                                                          ))!
                                                              .isNotEmpty)) {
                                                    return VistoraApiGroup
                                                        .allEmploymentStatusCall
                                                        .empstatus(
                                                      (_model.apiResultEmploymentStatus
                                                              ?.jsonBody ??
                                                          ''),
                                                    )!;
                                                  } else if ((_model
                                                              .dropDownAdvanceApplicabilityValue ==
                                                          'Sub Branch') &&
                                                      (VistoraApiGroup
                                                                  .allSubBranchCall
                                                                  .data(
                                                                (_model.apiResultSubBranch
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              ) !=
                                                              null &&
                                                          (VistoraApiGroup
                                                                  .allSubBranchCall
                                                                  .data(
                                                            (_model.apiResultSubBranch
                                                                    ?.jsonBody ??
                                                                ''),
                                                          ))!
                                                              .isNotEmpty)) {
                                                    return VistoraApiGroup
                                                        .allSubBranchCall
                                                        .subbranch(
                                                      (_model.apiResultSubBranch
                                                              ?.jsonBody ??
                                                          ''),
                                                    )!;
                                                  } else if ((_model
                                                              .dropDownAdvanceApplicabilityValue ==
                                                          'Branch') &&
                                                      (VistoraApiGroup
                                                                  .allBranchCall
                                                                  .data(
                                                                (_model.apiResultBranch
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              ) !=
                                                              null &&
                                                          (VistoraApiGroup
                                                                  .allBranchCall
                                                                  .data(
                                                            (_model.apiResultBranch
                                                                    ?.jsonBody ??
                                                                ''),
                                                          ))!
                                                              .isNotEmpty)) {
                                                    return VistoraApiGroup
                                                        .allBranchCall
                                                        .branch(
                                                      (_model.apiResultBranch
                                                              ?.jsonBody ??
                                                          ''),
                                                    )!;
                                                  } else if ((_model
                                                              .dropDownAdvanceApplicabilityValue ==
                                                          'Region') &&
                                                      (VistoraApiGroup
                                                                  .allRegionCall
                                                                  .data(
                                                                (_model.apiResultRegion
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              ) !=
                                                              null &&
                                                          (VistoraApiGroup
                                                                  .allRegionCall
                                                                  .data(
                                                            (_model.apiResultRegion
                                                                    ?.jsonBody ??
                                                                ''),
                                                          ))!
                                                              .isNotEmpty)) {
                                                    return VistoraApiGroup
                                                        .allRegionCall
                                                        .region(
                                                      (_model.apiResultRegion
                                                              ?.jsonBody ??
                                                          ''),
                                                    )!;
                                                  } else {
                                                    return ['No Data'];
                                                  }
                                                }(),
                                                width: 200.0,
                                                height: 40.0,
                                                textStyle: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFF14181B),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                                hintText: 'Select one or more',
                                                icon: Icon(
                                                  Icons
                                                      .keyboard_arrow_down_rounded,
                                                  color: Color(0xFF57636C),
                                                  size: 24.0,
                                                ),
                                                fillColor: Color(0x85F0C7F2),
                                                elevation: 2.0,
                                                borderColor: Colors.transparent,
                                                borderWidth: 0.0,
                                                borderRadius: 8.0,
                                                margin: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 0.0, 12.0, 0.0),
                                                hidesUnderline: true,
                                                isOverButton: false,
                                                isSearchable: false,
                                                isMultiSelect: true,
                                                onMultiSelectChanged:
                                                    (val) async {
                                                  safeSetState(() => _model
                                                          .dropDownAdvanceApplicabilityOptionValue =
                                                      val);
                                                  FFAppState()
                                                          .AutomationWorkflowAdvanceApplicabilityDropdownMultiselect =
                                                      functions
                                                          .getNamesBySelectionFromDropDown(
                                                              _model
                                                                  .dropDownAdvanceApplicabilityOptionValue
                                                                  ?.toList())!;
                                                  safeSetState(() {});
                                                  safeSetState(() {
                                                    _model.textFieldUpdateAdvanceApplicabilityTextController
                                                            ?.text =
                                                        FFAppState()
                                                            .AutomationWorkflowAdvanceApplicabilityDropdownMultiselect;
                                                  });
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      if (_model
                                              .dropDownAdvanceApplicabilityValue ==
                                          'Tenure')
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  10.0, 0.0, 10.0, 0.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Text(
                                                'From Days : ',
                                                textAlign: TextAlign.start,
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFF14181B),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                              ),
                                              Expanded(
                                                child: TextFormField(
                                                  controller: _model
                                                          .textFieldFromDaysTextController ??=
                                                      TextEditingController(
                                                    text: (FFAppState()
                                                                    .isUpdateYN ==
                                                                1) &&
                                                            (VistoraApiGroup
                                                                    .fetchPayGroupConfigurationByPuidCall
                                                                    .status(
                                                                  columnFetchPayGroupConfigurationByPuidResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                true)
                                                        ? VistoraApiGroup
                                                            .fetchPayGroupConfigurationByPuidCall
                                                            .fromDays(
                                                            columnFetchPayGroupConfigurationByPuidResponse
                                                                .jsonBody,
                                                          )
                                                        : '0',
                                                  ),
                                                  focusNode: _model
                                                      .textFieldFromDaysFocusNode,
                                                  autofocus: false,
                                                  obscureText: false,
                                                  decoration: InputDecoration(
                                                    isDense: true,
                                                    labelStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          color:
                                                              Color(0xFF57636C),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                    hintText: '0',
                                                    hintStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          color:
                                                              Color(0xFF57636C),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            Color(0xFFA8A7A7),
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            Color(0xFFA8A7A7),
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    errorBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    focusedErrorBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    filled: true,
                                                    fillColor: Colors.white,
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF14181B),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  keyboardType:
                                                      const TextInputType
                                                          .numberWithOptions(
                                                          decimal: true),
                                                  cursorColor:
                                                      Color(0xFF14181B),
                                                  validator: _model
                                                      .textFieldFromDaysTextControllerValidator
                                                      .asValidator(context),
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        10.0, 0.0, 0.0, 0.0),
                                                child: Text(
                                                  'To Days : ',
                                                  textAlign: TextAlign.start,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF14181B),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                              Expanded(
                                                child: TextFormField(
                                                  controller: _model
                                                          .textFieldToDaysTextController ??=
                                                      TextEditingController(
                                                    text: (FFAppState()
                                                                    .isUpdateYN ==
                                                                1) &&
                                                            (VistoraApiGroup
                                                                    .fetchPayGroupConfigurationByPuidCall
                                                                    .status(
                                                                  columnFetchPayGroupConfigurationByPuidResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                true)
                                                        ? VistoraApiGroup
                                                            .fetchPayGroupConfigurationByPuidCall
                                                            .toDays(
                                                            columnFetchPayGroupConfigurationByPuidResponse
                                                                .jsonBody,
                                                          )
                                                        : '0',
                                                  ),
                                                  focusNode: _model
                                                      .textFieldToDaysFocusNode,
                                                  autofocus: false,
                                                  obscureText: false,
                                                  decoration: InputDecoration(
                                                    isDense: true,
                                                    labelStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          color:
                                                              Color(0xFF57636C),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                    hintText: '0',
                                                    hintStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          color:
                                                              Color(0xFF57636C),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            Color(0xFFA8A7A7),
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            Color(0xFFA8A7A7),
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    errorBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    focusedErrorBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    filled: true,
                                                    fillColor: Colors.white,
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF14181B),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  cursorColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primaryText,
                                                  validator: _model
                                                      .textFieldToDaysTextControllerValidator
                                                      .asValidator(context),
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 5.0)),
                                          ),
                                        ),
                                    ].divide(SizedBox(height: 12.0)),
                                  ),
                              ].divide(SizedBox(height: 16.0)),
                            ),
                          ),
                        ),
                      ),
                    ].divide(SizedBox(height: 20.0)),
                  ),
                  Padding(
                    padding: EdgeInsets.all(20.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        FFButtonWidget(
                          onPressed: () async {
                            Navigator.pop(context);
                            FFAppState().isUpdateYN = 0;
                            safeSetState(() {});
                          },
                          text: 'Cancel',
                          options: FFButtonOptions(
                            width: 120.0,
                            height: 48.0,
                            padding: EdgeInsets.all(8.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: Color(0xFFFF2612),
                            textStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                                  font: GoogleFonts.interTight(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: Color(0xFFF9FAFB),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                            elevation: 0.0,
                            borderSide: BorderSide(
                              color: Color(0xFFE0E3E7),
                              width: 2.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                        ),
                        if (FFAppState().isUpdateYN == 0)
                          Builder(
                            builder: (context) => FFButtonWidget(
                              onPressed: () async {
                                _model.apiPuidResult = await VistoraApiGroup
                                    .generatePublicUidCall
                                    .call();

                                if ((_model.apiPuidResult?.succeeded ?? true)) {
                                  FFAppState().PublicUid = VistoraApiGroup
                                      .generatePublicUidCall
                                      .publicuid(
                                    (_model.apiPuidResult?.jsonBody ?? ''),
                                  )!;
                                  safeSetState(() {});
                                  _model.apiResultPayGroupConfig =
                                      await VistoraApiGroup
                                          .addUpdatePayGroupConfigurationCall
                                          .call(
                                    corpId: FFAppState().CorpId,
                                    puid: FFAppState().PublicUid,
                                    groupName: _model
                                        .textFieldGroupNameTextController.text,
                                    description: _model
                                        .textFieldDescriptionTextController
                                        .text,
                                    payslip: _model.dropDownPayslipValue,
                                    reimbursement:
                                        _model.dropDownReimbursementValue,
                                    taxSlip: _model.dropDownTaxSlipValue,
                                    appointmentLetter:
                                        _model.dropDownAppointmentLetterValue,
                                    salaryRevisionLetter: _model
                                        .dropDownSalaryRevisionLetterValue,
                                    contractLetter:
                                        _model.dropDownContractLetterValue,
                                    includedComponents: FFAppState()
                                        .DropdownMultiSelectPayGroupConfigPayComponent,
                                    isFBPEnabled:
                                        _model.choiceChipsIsFBPEnabledValue,
                                    pfWageComponentsUnderThreshold: _model
                                        .choiceChipsPfWageComponentsUnderThresholdValue,
                                    ctcYearlyYn:
                                        _model.checkboxCtcYearlyYnValue == true
                                            ? 1
                                            : 0,
                                    monthlyBasicYn:
                                        _model.checkboxMonthlyBasicYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    leaveEncashedOnGrosYn: _model
                                            .checkboxLeaveEncashedOnGrosYnValue!
                                        ? 1
                                        : 0,
                                    costToCompanyYn:
                                        _model.checkboxCostToCompanyYnValue!
                                            ? 1
                                            : 0,
                                    pBYn: _model.checkboxPBYnValue == true
                                        ? 1
                                        : 0,
                                    cTCAllowances: FFAppState()
                                        .DropdownMultiSelectPayGroupConfigCtcAllowances,
                                    applicabilityType:
                                        _model.dropDownApplicabilityValue,
                                    applicableOn: FFAppState()
                                        .AutomationWorkflowApplicabilityDropdownMultiSelect,
                                    advanceApplicabilityType: _model
                                        .dropDownAdvanceApplicabilityValue,
                                    advanceApplicableOn: FFAppState()
                                        .AutomationWorkflowAdvanceApplicabilityDropdownMultiselect,
                                    fromDays: _model
                                        .textFieldFromDaysTextController.text,
                                    toDays: _model
                                        .textFieldToDaysTextController.text,
                                    activeYn: 1,
                                  );

                                  if ((_model
                                          .apiResultPayGroupConfig?.succeeded ??
                                      true)) {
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
                                                0.35,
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
                                          backgroundColor: Colors.transparent,
                                          alignment: AlignmentDirectional(
                                                  0.0, 0.0)
                                              .resolve(
                                                  Directionality.of(context)),
                                          child: Container(
                                            width: MediaQuery.sizeOf(context)
                                                    .width *
                                                0.35,
                                            child:
                                                ErrorMessageComponentWidget(),
                                          ),
                                        );
                                      },
                                    );
                                  }
                                } else {
                                  await showDialog(
                                    context: context,
                                    builder: (dialogContext) {
                                      return Dialog(
                                        elevation: 0,
                                        insetPadding: EdgeInsets.zero,
                                        backgroundColor: Colors.transparent,
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0)
                                                .resolve(
                                                    Directionality.of(context)),
                                        child: Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.35,
                                          child: ErrorMessageComponentWidget(),
                                        ),
                                      );
                                    },
                                  );
                                }

                                Navigator.pop(context);

                                safeSetState(() {});
                              },
                              text: 'Save Pay Group',
                              options: FFButtonOptions(
                                width: 180.0,
                                height: 48.0,
                                padding: EdgeInsets.all(8.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color: Color(0xFF41C752),
                                textStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      font: GoogleFonts.interTight(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                      color: Colors.white,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                elevation: 2.0,
                                borderSide: BorderSide(
                                  color: Colors.transparent,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                            ),
                          ),
                        if (FFAppState().isUpdateYN == 1)
                          Builder(
                            builder: (context) => FFButtonWidget(
                              onPressed: () async {
                                _model.apiResult0bq = await VistoraApiGroup
                                    .addUpdatePayGroupConfigurationCall
                                    .call(
                                  corpId: FFAppState().CorpId,
                                  puid: FFAppState().PublicUid,
                                  groupName: _model
                                      .textFieldGroupNameTextController.text,
                                  description: _model
                                      .textFieldDescriptionTextController.text,
                                  payslip: _model.dropDownPayslipValue,
                                  reimbursement:
                                      _model.dropDownReimbursementValue,
                                  taxSlip: _model.dropDownTaxSlipValue,
                                  appointmentLetter:
                                      _model.dropDownAppointmentLetterValue,
                                  salaryRevisionLetter:
                                      _model.dropDownSalaryRevisionLetterValue,
                                  contractLetter:
                                      _model.dropDownContractLetterValue,
                                  includedComponents: _model
                                      .textFieldPayGroupComponentTextController
                                      .text,
                                  isFBPEnabled:
                                      _model.choiceChipsIsFBPEnabledValue,
                                  pfWageComponentsUnderThreshold: _model
                                      .choiceChipsPfWageComponentsUnderThresholdValue,
                                  ctcYearlyYn:
                                      _model.checkboxCtcYearlyYnValue == true
                                          ? 1
                                          : 0,
                                  monthlyBasicYn:
                                      _model.checkboxMonthlyBasicYnValue == true
                                          ? 1
                                          : 0,
                                  leaveEncashedOnGrosYn:
                                      _model.checkboxLeaveEncashedOnGrosYnValue ==
                                              true
                                          ? 1
                                          : 0,
                                  costToCompanyYn:
                                      _model.checkboxCostToCompanyYnValue ==
                                              true
                                          ? 1
                                          : 0,
                                  pBYn:
                                      _model.checkboxPBYnValue == true ? 1 : 0,
                                  cTCAllowances: _model
                                      .textFieldPayGroupCTCAllowancesTextController
                                      .text,
                                  applicabilityType: FFAppState()
                                              .isAutomationWorkFlowEditBtnApplicabilityYN ==
                                          0
                                      ? VistoraApiGroup
                                          .fetchPayGroupConfigurationByPuidCall
                                          .applicabilityType(
                                          columnFetchPayGroupConfigurationByPuidResponse
                                              .jsonBody,
                                        )
                                      : _model.dropDownApplicabilityValue,
                                  applicableOn: _model
                                      .textFieldUpdateApplicabilityTextController
                                      .text,
                                  advanceApplicabilityType: FFAppState()
                                              .isAutomationWorkFlowEditBtnAdvanceApplicabilityYN ==
                                          0
                                      ? VistoraApiGroup
                                          .fetchPayGroupConfigurationByPuidCall
                                          .advanceApplicabilityType(
                                          columnFetchPayGroupConfigurationByPuidResponse
                                              .jsonBody,
                                        )
                                      : _model
                                          .dropDownAdvanceApplicabilityValue,
                                  advanceApplicableOn: _model
                                      .textFieldUpdateAdvanceApplicabilityTextController
                                      .text,
                                  fromDays: _model
                                      .textFieldFromDaysTextController.text,
                                  toDays:
                                      _model.textFieldToDaysTextController.text,
                                  activeYn: 1,
                                );

                                if ((_model.apiResult0bq?.succeeded ?? true)) {
                                  await showDialog(
                                    context: context,
                                    builder: (dialogContext) {
                                      return Dialog(
                                        elevation: 0,
                                        insetPadding: EdgeInsets.zero,
                                        backgroundColor: Colors.transparent,
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0)
                                                .resolve(
                                                    Directionality.of(context)),
                                        child: Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.35,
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
                                        backgroundColor: Colors.transparent,
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0)
                                                .resolve(
                                                    Directionality.of(context)),
                                        child: Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.35,
                                          child: ErrorMessageComponentWidget(),
                                        ),
                                      );
                                    },
                                  );
                                }

                                FFAppState().isPayGroupComponentEditBtnYn = 0;
                                FFAppState().isUpdateYN = 0;
                                FFAppState().isPayGroupCtcAllowancesEditBtnYn =
                                    0;
                                FFAppState()
                                    .isAutomationWorkFlowEditBtnApplicabilityYN = 0;
                                FFAppState()
                                    .isAutomationWorkFlowEditBtnAdvanceApplicabilityYN = 0;
                                safeSetState(() {});
                                Navigator.pop(context);

                                safeSetState(() {});
                              },
                              text: 'Update',
                              icon: Icon(
                                Icons.update_sharp,
                                size: 15.0,
                              ),
                              options: FFButtonOptions(
                                height: 40.0,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 0.0, 16.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color: Color(0xFFFF6F17),
                                textStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      font: GoogleFonts.interTight(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                      color: Colors.white,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                elevation: 0.0,
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                            ),
                          ),
                      ].divide(SizedBox(width: 16.0)),
                    ),
                  ),
                ].divide(SizedBox(height: 24.0)),
              ),
            );
          },
        ),
      ),
    );
  }
}
