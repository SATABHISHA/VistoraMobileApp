import '/backend/api_requests/api_calls.dart';
import '/common_components/component_sucessful_parameterised/component_sucessful_parameterised_widget.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'component_attendance_report_dialogue_box_model.dart';
export 'component_attendance_report_dialogue_box_model.dart';

class ComponentAttendanceReportDialogueBoxWidget extends StatefulWidget {
  const ComponentAttendanceReportDialogueBoxWidget({super.key});

  @override
  State<ComponentAttendanceReportDialogueBoxWidget> createState() =>
      _ComponentAttendanceReportDialogueBoxWidgetState();
}

class _ComponentAttendanceReportDialogueBoxWidgetState
    extends State<ComponentAttendanceReportDialogueBoxWidget> {
  late ComponentAttendanceReportDialogueBoxModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model =
        createModel(context, () => ComponentAttendanceReportDialogueBoxModel());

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
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            blurRadius: 15.0,
            color: Color(0x40000000),
            offset: Offset(
              0.0,
              8.0,
            ),
          )
        ],
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(0.0),
          bottomRight: Radius.circular(0.0),
          topLeft: Radius.circular(30.0),
          topRight: Radius.circular(30.0),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 80.0,
              height: 80.0,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10.0,
                    color: Color(0x404FACFE),
                    offset: Offset(
                      0.0,
                      4.0,
                    ),
                  )
                ],
                gradient: LinearGradient(
                  colors: [Color(0xFF4FACFE), Color(0xFF00F2FE)],
                  stops: [0.0, 1.0],
                  begin: AlignmentDirectional(0.0, -1.0),
                  end: AlignmentDirectional(0, 1.0),
                ),
                shape: BoxShape.circle,
              ),
              child: Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Icon(
                  Icons.calendar_today,
                  color: Colors.white,
                  size: 40.0,
                ),
              ),
            ),
            Text(
              'Generate/View Attendance Report',
              textAlign: TextAlign.center,
              style: FlutterFlowTheme.of(context).headlineMedium.override(
                    font: GoogleFonts.interTight(
                      fontWeight: FontWeight.bold,
                      fontStyle:
                          FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                    ),
                    color: Color(0xFF2D3748),
                    fontSize: 28.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.bold,
                    fontStyle:
                        FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                  ),
            ),
            Text(
              'Select the parameters below to generate your comprehensive attendance report',
              textAlign: TextAlign.center,
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.inter(
                      fontWeight:
                          FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    color: Color(0xFF718096),
                    fontSize: 16.0,
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    lineHeight: 1.4,
                  ),
            ),
            Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Year',
                      style: FlutterFlowTheme.of(context).labelLarge.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontStyle,
                            ),
                            color: Color(0xFF4A5568),
                            fontSize: 14.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontStyle,
                          ),
                    ),
                    FutureBuilder<ApiCallResponse>(
                      future: VistoraEmployeeApiGroup.fetchYearsCall.call(),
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
                        final dropDownYearFetchYearsResponse = snapshot.data!;

                        return FlutterFlowDropDown<String>(
                          controller: _model.dropDownYearValueController ??=
                              FormFieldController<String>(
                            _model.dropDownYearValue ??= '2025',
                          ),
                          options: (getJsonField(
                            dropDownYearFetchYearsResponse.jsonBody,
                            r'''$.data[:].year''',
                            true,
                          ) as List?)!
                              .map<String>((e) => e.toString())
                              .toList()
                              .cast<String>(),
                          onChanged: (val) => safeSetState(
                              () => _model.dropDownYearValue = val),
                          width: double.infinity,
                          height: 56.0,
                          textStyle:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF14181B),
                                    fontSize: 16.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                          hintText: 'Select Year',
                          icon: Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: Color(0xFF4A5568),
                            size: 24.0,
                          ),
                          fillColor: Color(0xFFF7FAFC),
                          elevation: 2.0,
                          borderColor: Color(0xFFE2E8F0),
                          borderWidth: 2.0,
                          borderRadius: 12.0,
                          margin: EdgeInsetsDirectional.fromSTEB(
                              10.0, 0.0, 10.0, 0.0),
                          hidesUnderline: true,
                          isSearchable: false,
                          isMultiSelect: false,
                        );
                      },
                    ),
                  ].divide(SizedBox(height: 8.0)),
                ),
                Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Month',
                      style: FlutterFlowTheme.of(context).labelLarge.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontStyle,
                            ),
                            color: Color(0xFF4A5568),
                            fontSize: 14.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontStyle,
                          ),
                    ),
                    FlutterFlowDropDown<String>(
                      controller: _model.dropDownMonthValueController ??=
                          FormFieldController<String>(null),
                      options: [
                        'January',
                        'February',
                        'March',
                        'April',
                        'May',
                        'June',
                        'July',
                        'August',
                        'September',
                        'October',
                        'November',
                        'December'
                      ],
                      onChanged: (val) =>
                          safeSetState(() => _model.dropDownMonthValue = val),
                      width: double.infinity,
                      height: 56.0,
                      textStyle:
                          FlutterFlowTheme.of(context).bodyMedium.override(
                                font: GoogleFonts.inter(
                                  fontWeight: FontWeight.w500,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                                color: Color(0xFF14181B),
                                fontSize: 16.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w500,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                      hintText: 'Select Month',
                      icon: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: Color(0xFF4A5568),
                        size: 24.0,
                      ),
                      fillColor: Color(0xFFF7FAFC),
                      elevation: 2.0,
                      borderColor: Color(0xFFE2E8F0),
                      borderWidth: 2.0,
                      borderRadius: 12.0,
                      margin:
                          EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 0.0),
                      hidesUnderline: true,
                      isSearchable: false,
                      isMultiSelect: false,
                    ),
                  ].divide(SizedBox(height: 8.0)),
                ),
                Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Company',
                      style: FlutterFlowTheme.of(context).labelLarge.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontStyle,
                            ),
                            color: Color(0xFF4A5568),
                            fontSize: 14.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontStyle,
                          ),
                    ),
                    FutureBuilder<ApiCallResponse>(
                      future:
                          VistoraApiGroup.fetchCompanyDetailsByCorpIdCall.call(
                        corpId: FFAppState().CorpId,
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
                        final dropDownCompanyFetchCompanyDetailsByCorpIdResponse =
                            snapshot.data!;

                        return FlutterFlowDropDown<String>(
                          controller: _model.dropDownCompanyValueController ??=
                              FormFieldController<String>(null),
                          options: VistoraApiGroup
                              .fetchCompanyDetailsByCorpIdCall
                              .companyname(
                            dropDownCompanyFetchCompanyDetailsByCorpIdResponse
                                .jsonBody,
                          )!,
                          onChanged: (val) => safeSetState(
                              () => _model.dropDownCompanyValue = val),
                          width: double.infinity,
                          height: 56.0,
                          searchHintTextStyle:
                              FlutterFlowTheme.of(context).labelMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                          searchTextStyle:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                          textStyle:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF14181B),
                                    fontSize: 16.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                          hintText: 'Select Company',
                          searchHintText: 'Search company...',
                          icon: Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: Color(0xFF4A5568),
                            size: 24.0,
                          ),
                          fillColor: Color(0xFFF7FAFC),
                          elevation: 2.0,
                          borderColor: Color(0xFFE2E8F0),
                          borderWidth: 2.0,
                          borderRadius: 12.0,
                          margin: EdgeInsetsDirectional.fromSTEB(
                              10.0, 0.0, 10.0, 0.0),
                          hidesUnderline: true,
                          isSearchable: true,
                          isMultiSelect: false,
                        );
                      },
                    ),
                  ].divide(SizedBox(height: 8.0)),
                ),
              ].divide(SizedBox(height: 20.0)),
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: FFButtonWidget(
                    onPressed: () async {
                      Navigator.pop(context);
                    },
                    text: 'Cancel',
                    options: FFButtonOptions(
                      height: 50.0,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: Color(0xFFFF4040),
                      textStyle:
                          FlutterFlowTheme.of(context).titleMedium.override(
                                font: GoogleFonts.interTight(
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .fontStyle,
                                ),
                                color: Color(0xFFF8F9FB),
                                fontSize: 16.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w600,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleMedium
                                    .fontStyle,
                              ),
                      elevation: 5.0,
                      borderSide: BorderSide(
                        color: Color(0xFFE2E8F0),
                        width: 2.0,
                      ),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                  ),
                ),
                Expanded(
                  child: Builder(
                    builder: (context) => FFButtonWidget(
                      onPressed: () async {
                        _model.apiResultbk4 = await VistoraApiGroup
                            .attendanceSummaryBulkInsertCall
                            .call(
                          corpId: FFAppState().CorpId,
                          month: _model.dropDownMonthValue,
                          year: _model.dropDownYearValue,
                          companyName: _model.dropDownCompanyValue,
                        );

                        if ((_model.apiResultbk4?.succeeded ?? true)) {
                          await showDialog(
                            context: context,
                            builder: (dialogContext) {
                              return Dialog(
                                elevation: 0,
                                insetPadding: EdgeInsets.zero,
                                backgroundColor: Colors.transparent,
                                alignment: AlignmentDirectional(0.0, 0.0)
                                    .resolve(Directionality.of(context)),
                                child: ComponentSucessfulParameterisedWidget(
                                  message: VistoraApiGroup
                                      .attendanceSummaryBulkInsertCall
                                      .message(
                                    (_model.apiResultbk4?.jsonBody ?? ''),
                                  )!,
                                ),
                              );
                            },
                          );

                          FFAppState().attendanceReportMonth =
                              _model.dropDownMonthValue!;
                          FFAppState().attendanceReportYear =
                              _model.dropDownYearValue!;
                          FFAppState().attendanceReportCompany =
                              _model.dropDownCompanyValue!;
                          FFAppState().isShowAttendanceReport = true;
                          safeSetState(() {});
                          Navigator.pop(context);
                        } else {
                          _model.checkAttendanceSummaryExistenceResponseData =
                              await VistoraApiGroup
                                  .checkAttendanceSummaryExistanceCall
                                  .call(
                            corpId: FFAppState().CorpId,
                            companyName: _model.dropDownCompanyValue,
                            month: _model.dropDownMonthValue,
                            year: _model.dropDownYearValue,
                          );

                          if (VistoraApiGroup
                                  .checkAttendanceSummaryExistanceCall
                                  .status(
                                (_model.checkAttendanceSummaryExistenceResponseData
                                        ?.jsonBody ??
                                    ''),
                              ) ==
                              true) {
                            FFAppState().attendanceReportMonth =
                                _model.dropDownMonthValue!;
                            FFAppState().attendanceReportYear =
                                _model.dropDownYearValue!;
                            FFAppState().attendanceReportCompany =
                                _model.dropDownCompanyValue!;
                            FFAppState().isShowAttendanceReport = true;
                            safeSetState(() {});
                            Navigator.pop(context);
                          } else {
                            await showDialog(
                              context: context,
                              builder: (dialogContext) {
                                return Dialog(
                                  elevation: 0,
                                  insetPadding: EdgeInsets.zero,
                                  backgroundColor: Colors.transparent,
                                  alignment: AlignmentDirectional(0.0, 0.0)
                                      .resolve(Directionality.of(context)),
                                  child: Container(
                                    height:
                                        MediaQuery.sizeOf(context).height * 0.4,
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.4,
                                    child: ErrorMessageComponentWidget(
                                      errorMessage: VistoraApiGroup
                                          .attendanceSummaryBulkInsertCall
                                          .message(
                                        (_model.apiResultbk4?.jsonBody ?? ''),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          }
                        }

                        safeSetState(() {});
                      },
                      text: 'Generate/View Report',
                      icon: Icon(
                        Icons.assessment,
                        size: 20.0,
                      ),
                      options: FFButtonOptions(
                        height: 50.0,
                        padding: EdgeInsetsDirectional.fromSTEB(
                            24.0, 0.0, 24.0, 0.0),
                        iconAlignment: IconAlignment.start,
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        iconColor: Colors.white,
                        color: Color(0xFF4FACFE),
                        textStyle:
                            FlutterFlowTheme.of(context).titleMedium.override(
                                  font: GoogleFonts.interTight(
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                  ),
                                  color: Colors.white,
                                  fontSize: 16.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .fontStyle,
                                ),
                        elevation: 7.0,
                        borderSide: BorderSide(
                          color: Colors.transparent,
                          width: 0.0,
                        ),
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Builder(
                    builder: (context) => FFButtonWidget(
                      onPressed: () async {
                        _model.apiResultbk4Copy = await VistoraApiGroup
                            .attendanceSummaryBulkInsertShiftPolicyFallbackCall
                            .call(
                          corpId: FFAppState().CorpId,
                          companyName: _model.dropDownCompanyValue,
                          month: _model.dropDownMonthValue,
                          year: _model.dropDownYearValue,
                        );

                        if ((_model.apiResultbk4Copy?.succeeded ?? true)) {
                          await showDialog(
                            context: context,
                            builder: (dialogContext) {
                              return Dialog(
                                elevation: 0,
                                insetPadding: EdgeInsets.zero,
                                backgroundColor: Colors.transparent,
                                alignment: AlignmentDirectional(0.0, 0.0)
                                    .resolve(Directionality.of(context)),
                                child: ComponentSucessfulParameterisedWidget(
                                  message: VistoraApiGroup
                                      .attendanceSummaryBulkInsertShiftPolicyFallbackCall
                                      .message(
                                    (_model.apiResultbk4Copy?.jsonBody ?? ''),
                                  )!,
                                ),
                              );
                            },
                          );

                          FFAppState().attendanceReportMonth =
                              _model.dropDownMonthValue!;
                          FFAppState().attendanceReportYear =
                              _model.dropDownYearValue!;
                          FFAppState().attendanceReportCompany =
                              _model.dropDownCompanyValue!;
                          FFAppState().isShowAttendanceReport = true;
                          FFAppState().isGridView = true;
                          FFAppState().isCardView = false;
                          safeSetState(() {});
                          Navigator.pop(context);
                        } else {
                          _model.checkAttendanceSummaryWithoutShiftPolicyExistenceResponseData =
                              await VistoraApiGroup
                                  .checkAttendanceSummaryExistanceCall
                                  .call(
                            corpId: FFAppState().CorpId,
                            companyName: _model.dropDownCompanyValue,
                            month: _model.dropDownMonthValue,
                            year: _model.dropDownYearValue,
                          );

                          if (VistoraApiGroup
                                  .checkAttendanceSummaryExistanceCall
                                  .status(
                                (_model.checkAttendanceSummaryWithoutShiftPolicyExistenceResponseData
                                        ?.jsonBody ??
                                    ''),
                              ) ==
                              true) {
                            FFAppState().attendanceReportMonth =
                                _model.dropDownMonthValue!;
                            FFAppState().attendanceReportYear =
                                _model.dropDownYearValue!;
                            FFAppState().attendanceReportCompany =
                                _model.dropDownCompanyValue!;
                            FFAppState().isShowAttendanceReport = true;
                            safeSetState(() {});
                            Navigator.pop(context);
                          } else {
                            await showDialog(
                              context: context,
                              builder: (dialogContext) {
                                return Dialog(
                                  elevation: 0,
                                  insetPadding: EdgeInsets.zero,
                                  backgroundColor: Colors.transparent,
                                  alignment: AlignmentDirectional(0.0, 0.0)
                                      .resolve(Directionality.of(context)),
                                  child: Container(
                                    height:
                                        MediaQuery.sizeOf(context).height * 0.4,
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.4,
                                    child: ErrorMessageComponentWidget(
                                      errorMessage: VistoraApiGroup
                                          .attendanceSummaryBulkInsertShiftPolicyFallbackCall
                                          .message(
                                        (_model.apiResultbk4Copy?.jsonBody ??
                                            ''),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          }
                        }

                        safeSetState(() {});
                      },
                      text: 'Generate/View Report(Without Shift Policy)',
                      icon: Icon(
                        Icons.assessment,
                        size: 20.0,
                      ),
                      options: FFButtonOptions(
                        height: 50.0,
                        padding: EdgeInsetsDirectional.fromSTEB(
                            24.0, 0.0, 24.0, 0.0),
                        iconAlignment: IconAlignment.start,
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        iconColor: Colors.white,
                        color: Color(0xFFFD6A02),
                        textStyle:
                            FlutterFlowTheme.of(context).titleMedium.override(
                                  font: GoogleFonts.interTight(
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                  ),
                                  color: Colors.white,
                                  fontSize: 16.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .fontStyle,
                                ),
                        elevation: 7.0,
                        borderSide: BorderSide(
                          color: Colors.transparent,
                          width: 0.0,
                        ),
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                  ),
                ),
              ].divide(SizedBox(width: 16.0)),
            ),
          ].divide(SizedBox(height: 24.0)),
        ),
      ),
    );
  }
}
