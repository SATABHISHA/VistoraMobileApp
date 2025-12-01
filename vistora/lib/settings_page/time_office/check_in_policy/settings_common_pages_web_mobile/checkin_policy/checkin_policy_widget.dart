import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/settings_page/time_office/check_in_policy/settings_common_components_web_mobile/component_settings_time_office_checkin_policy/component_settings_time_office_checkin_policy_widget.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'checkin_policy_model.dart';
export 'checkin_policy_model.dart';

/// Create a colourful lucrative Checkin Policy page with one Add button and
/// having list view containing container having items Policy Name, Applicable
/// for: names , Advance Applicability: names
/// And one edit button for each row inside list vie
class CheckinPolicyWidget extends StatefulWidget {
  const CheckinPolicyWidget({super.key});

  static String routeName = 'CheckinPolicy';
  static String routePath = '/checkinPolicy';

  @override
  State<CheckinPolicyWidget> createState() => _CheckinPolicyWidgetState();
}

class _CheckinPolicyWidgetState extends State<CheckinPolicyWidget> {
  late CheckinPolicyModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CheckinPolicyModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFFF1F4F8),
        appBar: AppBar(
          backgroundColor: Color(0xFFF1F4F8),
          automaticallyImplyLeading: false,
          title: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Container(
                width: 48.0,
                height: 48.0,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF4FACFE), Color(0xFF00F2FE)],
                    stops: [0.0, 1.0],
                    begin: AlignmentDirectional(1.0, -1.0),
                    end: AlignmentDirectional(-1.0, 1.0),
                  ),
                  shape: BoxShape.circle,
                ),
                child: Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Icon(
                    Icons.policy_rounded,
                    color: Colors.white,
                    size: 24.0,
                  ),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Policy Management',
                    style: FlutterFlowTheme.of(context).headlineSmall.override(
                          font: GoogleFonts.interTight(
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .headlineSmall
                                .fontStyle,
                          ),
                          color: Color(0xFF14181B),
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.bold,
                          fontStyle: FlutterFlowTheme.of(context)
                              .headlineSmall
                              .fontStyle,
                        ),
                  ),
                  Text(
                    'Manage your check-in policies',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          color: Color(0xFF57636C),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                  ),
                ],
              ),
            ].divide(SizedBox(width: 12.0)),
          ),
          actions: [],
          centerTitle: false,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Check-in Policies',
                      style:
                          FlutterFlowTheme.of(context).headlineLarge.override(
                                font: GoogleFonts.interTight(
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineLarge
                                      .fontStyle,
                                ),
                                color: Color(0xFF4B39EF),
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .headlineLarge
                                    .fontStyle,
                              ),
                    ),
                    Builder(
                      builder: (context) => FFButtonWidget(
                        onPressed: () async {
                          _model.generatePuidResponseData =
                              await VistoraApiGroup.generatePublicUidCall
                                  .call();

                          if ((_model.generatePuidResponseData?.succeeded ??
                              true)) {
                            FFAppState().isUpdateYN = 0;
                            FFAppState().PublicUid =
                                VistoraApiGroup.generatePublicUidCall.publicuid(
                              (_model.generatePuidResponseData?.jsonBody ?? ''),
                            )!;
                            safeSetState(() {});
                            await showDialog(
                              barrierDismissible: false,
                              context: context,
                              builder: (dialogContext) {
                                return Dialog(
                                  elevation: 0,
                                  insetPadding: EdgeInsets.zero,
                                  backgroundColor: Colors.transparent,
                                  alignment: AlignmentDirectional(0.0, 0.0)
                                      .resolve(Directionality.of(context)),
                                  child: GestureDetector(
                                    onTap: () {
                                      FocusScope.of(dialogContext).unfocus();
                                      FocusManager.instance.primaryFocus
                                          ?.unfocus();
                                    },
                                    child: Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.6,
                                      child:
                                          ComponentSettingsTimeOfficeCheckinPolicyWidget(),
                                    ),
                                  ),
                                );
                              },
                            );
                          } else {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return AlertDialog(
                                  title: Text('Alert!'),
                                  content: Text(
                                      'Unable to generate Puid. Please try again. Sorry for the inconvenience.'),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(alertDialogContext),
                                      child: Text('Ok'),
                                    ),
                                  ],
                                );
                              },
                            );
                          }

                          _model.clearQueryCacheCheckInPolicyCache();

                          safeSetState(() {});
                        },
                        text: 'Add Policy',
                        icon: Icon(
                          Icons.add_rounded,
                          size: 20.0,
                        ),
                        options: FFButtonOptions(
                          height: 48.0,
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 8.0, 0.0),
                          iconColor: Colors.white,
                          color: FlutterFlowTheme.of(context).success,
                          textStyle:
                              FlutterFlowTheme.of(context).titleSmall.override(
                                    font: GoogleFonts.interTight(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    color: Colors.white,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                          elevation: 2.0,
                          borderSide: BorderSide(
                            color: Colors.transparent,
                          ),
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(40.0, 0.0, 40.0, 0.0),
                child: FutureBuilder<ApiCallResponse>(
                  future: _model.queryCacheCheckInPolicy(
                    requestFn: () =>
                        VistoraApiGroup.fetchCheckInPolicyCall.call(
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
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                              FlutterFlowTheme.of(context).primary,
                            ),
                          ),
                        ),
                      );
                    }
                    final listViewFetchCheckInPolicyResponse = snapshot.data!;

                    return Builder(
                      builder: (context) {
                        final checkInPolicyResponseData =
                            VistoraApiGroup.fetchCheckInPolicyCall
                                    .data(
                                      listViewFetchCheckInPolicyResponse
                                          .jsonBody,
                                    )
                                    ?.toList() ??
                                [];

                        return ListView.separated(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,
                          itemCount: checkInPolicyResponseData.length,
                          separatorBuilder: (_, __) => SizedBox(height: 12.0),
                          itemBuilder:
                              (context, checkInPolicyResponseDataIndex) {
                            final checkInPolicyResponseDataItem =
                                checkInPolicyResponseData[
                                    checkInPolicyResponseDataIndex];
                            return Padding(
                              padding: EdgeInsets.all(20.0),
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  boxShadow: [
                                    BoxShadow(
                                      blurRadius: 8.0,
                                      color: Color(0x334FACFE),
                                      offset: Offset(
                                        0.0,
                                        4.0,
                                      ),
                                    )
                                  ],
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xFF4FACFE),
                                      Color(0xFF00F2FE)
                                    ],
                                    stops: [0.0, 1.0],
                                    begin: AlignmentDirectional(1.0, -1.0),
                                    end: AlignmentDirectional(-1.0, 1.0),
                                  ),
                                  borderRadius: BorderRadius.circular(16.0),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(20.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  getJsonField(
                                                    checkInPolicyResponseDataItem,
                                                    r'''$.policy_name''',
                                                  ).toString(),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .titleLarge
                                                      .override(
                                                        font: GoogleFonts
                                                            .interTight(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleLarge
                                                                  .fontStyle,
                                                        ),
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleLarge
                                                                .fontStyle,
                                                      ),
                                                ),
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Icon(
                                                      Icons.people_rounded,
                                                      color: Color(0xCCFFFFFF),
                                                      size: 16.0,
                                                    ),
                                                    Text(
                                                      'Applicable for:',
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            color: Color(
                                                                0xCCFFFFFF),
                                                            fontSize: 14.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                    ),
                                                    Text(
                                                      getJsonField(
                                                        checkInPolicyResponseDataItem,
                                                        r'''$.applicability_for''',
                                                      ).toString(),
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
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
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 8.0)),
                                                ),
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Icon(
                                                      Icons.schedule_rounded,
                                                      color: Color(0xCCFFFFFF),
                                                      size: 16.0,
                                                    ),
                                                    Text(
                                                      'Advance Applicability:',
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            color: Color(
                                                                0xCCFFFFFF),
                                                            fontSize: 14.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                    ),
                                                    Flexible(
                                                      child: Text(
                                                        getJsonField(
                                                          checkInPolicyResponseDataItem,
                                                          r'''$.advnc_applicability_for''',
                                                        ).toString(),
                                                        style: FlutterFlowTheme
                                                                .of(context)
                                                            .bodyMedium
                                                            .override(
                                                              font: GoogleFonts
                                                                  .inter(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                              color:
                                                                  Colors.white,
                                                              fontSize: 14.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 8.0)),
                                                ),
                                              ].divide(SizedBox(height: 8.0)),
                                            ),
                                          ),
                                          Builder(
                                            builder: (context) =>
                                                FlutterFlowIconButton(
                                              borderRadius: 20.0,
                                              buttonSize: 40.0,
                                              fillColor: Color(0x33FFFFFF),
                                              icon: Icon(
                                                Icons.edit_rounded,
                                                color: Colors.white,
                                                size: 20.0,
                                              ),
                                              onPressed: () async {
                                                FFAppState().isUpdateYN = 1;
                                                safeSetState(() {});
                                                await showDialog(
                                                  context: context,
                                                  builder: (dialogContext) {
                                                    return Dialog(
                                                      elevation: 0,
                                                      insetPadding:
                                                          EdgeInsets.zero,
                                                      backgroundColor:
                                                          Colors.transparent,
                                                      alignment:
                                                          AlignmentDirectional(
                                                                  0.0, 0.0)
                                                              .resolve(
                                                                  Directionality.of(
                                                                      context)),
                                                      child: GestureDetector(
                                                        onTap: () {
                                                          FocusScope.of(
                                                                  dialogContext)
                                                              .unfocus();
                                                          FocusManager.instance
                                                              .primaryFocus
                                                              ?.unfocus();
                                                        },
                                                        child: Container(
                                                          width:
                                                              MediaQuery.sizeOf(
                                                                          context)
                                                                      .width *
                                                                  0.6,
                                                          child:
                                                              ComponentSettingsTimeOfficeCheckinPolicyWidget(
                                                            updateYNpuid:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.puid''',
                                                            ).toString(),
                                                            updateYNcorpid:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.corp_id''',
                                                            ).toString(),
                                                            updateYNpolicyName:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.policy_name''',
                                                            ).toString(),
                                                            updateYNwebCheckinYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.web_checkin_yn''',
                                                            ),
                                                            updateYNpunchesYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.punches_yn''',
                                                            ),
                                                            updateYNpunchesNo:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.punches_no''',
                                                            ).toString(),
                                                            updateYNrestrictEmpMarkingAttndcYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.restrict_emp_marking_attndc_yn''',
                                                            ),
                                                            updateYNpunchStartTime:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.punch_start_time''',
                                                            ).toString(),
                                                            updateYNpunchEndTime:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.punch_end_time''',
                                                            ).toString(),
                                                            updateYNipValidationYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.IP_validation_yn''',
                                                            ),
                                                            updateYNfromIp:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.from_ip''',
                                                            ).toString(),
                                                            updateYNtoIp:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.to_ip''',
                                                            ).toString(),
                                                            updateYNwebChckinRqstFrmWhatsappYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.web_chckin_rqst_frm_whatsapp_yn''',
                                                            ),
                                                            updateYNwebChckinRqstFrmTeamsYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.web_chckin_rqst_frm_teams_yn''',
                                                            ),
                                                            updateYNmobileChckinYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.mobile_chckin_yn''',
                                                            ),
                                                            updateYNphotoAttdncYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.photo_attdnc_yn''',
                                                            ),
                                                            updateYNnoOfPhotos:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.no_of_photos''',
                                                            ).toString(),
                                                            updateYNlocationAttdncYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.location_attdnc_yn''',
                                                            ),
                                                            updateYNadvLocationTrackingYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.adv_location_tracking_yn''',
                                                            ),
                                                            updateYNspecificPeriodWrkLocationApprovalYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.specific_period_wrk_location_approval_yn''',
                                                            ),
                                                            updateYNlocationApprovalDaysLimit:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.location_approval_days_limit''',
                                                            ).toString(),
                                                            updateYNmaxPunchesAllowedYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.max_punches_allowed_yn''',
                                                            ),
                                                            updateYNpunchesNoAllowed:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.punches_no_allowed''',
                                                            ).toString(),
                                                            updateYNrestrictEmpAttndcYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.restrict_emp_attndc_yn''',
                                                            ),
                                                            updateYNattdncRegularizationYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.attdnc_regularization_yn''',
                                                            ),
                                                            updateYNempBckDatedAttdncRegularizationYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.emp_bck_dated_attdnc_regularization_yn''',
                                                            ),
                                                            updateYNempBckDatedAttdncRegularizationDays:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.emp_bck_dated_attdnc_regularization_days''',
                                                            ).toString(),
                                                            updateYNmngrBckDatedRegularizationYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.mngr_bck_dated_regularization_yn''',
                                                            ),
                                                            updateYNmngrBckDatedRegularizationDays:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.mngr_bck_dated_regularization_days''',
                                                            ).toString(),
                                                            updateYNhrBckDatedAttdncRegularizationYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.hr_bck_dated_attdnc_regularization_yn''',
                                                            ),
                                                            updateYNhrBckDatedAttdncRegularizationDays:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.hr_bck_dated_attdnc_regularization_days''',
                                                            ).toString(),
                                                            updateYNattdncRegularizationLimitType:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.attdnc_regularization_limit_type''',
                                                            ).toString(),
                                                            updateYNattdncRegularizationTotalLimit:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.attdnc_regularization_total_limit''',
                                                            ).toString(),
                                                            updateYNarAftrAttdncProcessYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.ar_aftr_attdnc_process_yn''',
                                                            ),
                                                            updateYNfutureDtdAttdncRegularizationYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.future_dtd_attdnc_regularization_yn''',
                                                            ),
                                                            updateYNatleastOnePunchAttdncRegularizationYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.atleast_one_punch_attdnc_regularization_yn''',
                                                            ),
                                                            updateYNforArAttachmentYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.for_ar_attachment_yn''',
                                                            ),
                                                            updateYNwhatsappArRqstYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.whatsapp_ar_rqst_yn''',
                                                            ),
                                                            updateYNteamsArRqstYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.teams_ar_rqst_yn''',
                                                            ),
                                                            updateYNarWeekOffEmpRestrictedYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.ar_week_off_emp_restricted_yn''',
                                                            ),
                                                            updateYNarHolidaysEmpRestrictedYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.ar_holidays_emp_restricted_yn''',
                                                            ),
                                                            updateYNonDutyYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.on_duty_yn''',
                                                            ),
                                                            updateYNempBckDtdOndutyRqstYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.emp_bck_dtd_onduty_rqst_yn''',
                                                            ),
                                                            updateYNempBckDtdOndutyRqstDays:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.emp_bck_dtd_onduty_rqst_days''',
                                                            ).toString(),
                                                            updateYNmngrBckDtdOndutyRqstYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.mngr_bck_dtd_onduty_rqst_yn''',
                                                            ),
                                                            updateYNmngrBckDtdOndutyRqstDays:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.mngr_bck_dtd_onduty_rqst_days''',
                                                            ).toString(),
                                                            updateYNhrBckDtdOndutyRqstYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.hr_bck_dtd_onduty_rqst_yn''',
                                                            ),
                                                            updateYNhrBckDtdOndutyRqstDays:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.hr_bck_dtd_onduty_rqst_days''',
                                                            ).toString(),
                                                            updateYNconfigureOverallOndutyLimitYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.configure_overall_onduty_limit_yn''',
                                                            ),
                                                            updateYNprojectLogTimeYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.project_log_time_yn''',
                                                            ),
                                                            updateYNraiseOndutyAftrAttdncProcessYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.raise_onduty_aftr_attdnc_process_yn''',
                                                            ),
                                                            updateYNfutureDtdOndutyYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.future_dtd_onduty_yn''',
                                                            ),
                                                            updateYNrestrictManagerOndutyBeyondLimitYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.restrict_manager_onduty_beyond_limit_yn''',
                                                            ),
                                                            updateYNrestrictHrOndutyBeyondLimitYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.restrict_hr_onduty_beyond_limit_yn''',
                                                            ),
                                                            updateYNattchmntForOdYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.attchmnt_for_od_yn''',
                                                            ),
                                                            updateYNwhatsappOdRqstYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.whatsapp_od_rqst_yn''',
                                                            ),
                                                            updateYNteamsOdRqstYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.teams_od_rqst_yn''',
                                                            ),
                                                            updateYNondutyWeekOffEmpRestrictedYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.onduty_week_off_emp_restricted_yn''',
                                                            ),
                                                            updateYNondutyHolidaysEmpRestrictedYn:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.onduty_holidays_emp_restricted_yn''',
                                                            ),
                                                            updateYNapplicabilityType:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.applicability_type''',
                                                            ).toString(),
                                                            updateYNapplicabilityFor:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.applicability_for''',
                                                            ).toString(),
                                                            updateYNadvncApplicabilityType:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.advnc_applicability_type''',
                                                            ).toString(),
                                                            updateYNadvncApplicabilityFor:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.advnc_applicability_for''',
                                                            ).toString(),
                                                            updateYNfromDays:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.from_days''',
                                                            ).toString(),
                                                            updateYNtoDays:
                                                                getJsonField(
                                                              checkInPolicyResponseDataItem,
                                                              r'''$.to_days''',
                                                            ).toString(),
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                );

                                                _model
                                                    .clearQueryCacheCheckInPolicyCache();
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                    ].divide(SizedBox(height: 12.0)),
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ].divide(SizedBox(height: 16.0)).addToStart(SizedBox(height: 24.0)),
          ),
        ),
      ),
    );
  }
}
