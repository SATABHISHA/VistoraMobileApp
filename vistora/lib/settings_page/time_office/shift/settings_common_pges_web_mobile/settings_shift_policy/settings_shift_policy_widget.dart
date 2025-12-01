import '/backend/api_requests/api_calls.dart';
import '/common_components/delete_component/delete_component_widget.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/nav_bar_components/nav_bar_time_shift/nav_bar_time_shift_widget.dart';
import '/settings_page/time_office/shift/settings_common_components_web_mobile/component_shift_policy/component_shift_policy_widget.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'settings_shift_policy_model.dart';
export 'settings_shift_policy_model.dart';

/// Create a beautiful and colourful shift policy web/tab page having page
/// title shift policy and one add button to add time shift policy and having
/// list in card view contains details of shift name I.e Morning or company
/// name having shift time and active y/n.
///
/// MAk it a lucrative colorful page
class SettingsShiftPolicyWidget extends StatefulWidget {
  const SettingsShiftPolicyWidget({super.key});

  static String routeName = 'SettingsShiftPolicy';
  static String routePath = '/settingsShiftPolicy';

  @override
  State<SettingsShiftPolicyWidget> createState() =>
      _SettingsShiftPolicyWidgetState();
}

class _SettingsShiftPolicyWidgetState extends State<SettingsShiftPolicyWidget> {
  late SettingsShiftPolicyModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SettingsShiftPolicyModel());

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
        backgroundColor: Color(0xFFF8F9FF),
        appBar: AppBar(
          backgroundColor: Color(0xFFF8F9FF),
          automaticallyImplyLeading: false,
          title: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Container(
                width: 48.0,
                height: 48.0,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                    stops: [0.0, 1.0],
                    begin: AlignmentDirectional(1.0, -1.0),
                    end: AlignmentDirectional(-1.0, 1.0),
                  ),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Icon(
                    Icons.schedule_rounded,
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
                    'Shift Management',
                    style: FlutterFlowTheme.of(context).titleLarge.override(
                          font: GoogleFonts.interTight(
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleLarge
                                .fontStyle,
                          ),
                          color: Color(0xFF2D3748),
                          fontSize: 18.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w600,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleLarge.fontStyle,
                        ),
                  ),
                  Text(
                    'Policy Dashboard',
                    style: FlutterFlowTheme.of(context).bodySmall.override(
                          font: GoogleFonts.inter(
                            fontWeight: FontWeight.normal,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodySmall
                                .fontStyle,
                          ),
                          color: Color(0xFF718096),
                          fontSize: 12.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.normal,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodySmall.fontStyle,
                        ),
                  ),
                ],
              ),
            ].divide(SizedBox(width: 12.0)),
          ),
          actions: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  FlutterFlowIconButton(
                    borderColor: Colors.transparent,
                    borderRadius: 12.0,
                    buttonSize: 44.0,
                    fillColor: Color(0xFFF1F5F9),
                    icon: Icon(
                      Icons.search_rounded,
                      color: Color(0xFF667EEA),
                      size: 20.0,
                    ),
                    onPressed: () {
                      print('IconButton pressed ...');
                    },
                  ),
                  FlutterFlowIconButton(
                    borderColor: Colors.transparent,
                    borderRadius: 12.0,
                    buttonSize: 44.0,
                    fillColor: Color(0xFFF1F5F9),
                    icon: Icon(
                      Icons.filter_list_rounded,
                      color: Color(0xFF667EEA),
                      size: 20.0,
                    ),
                    onPressed: () {
                      print('IconButton pressed ...');
                    },
                  ),
                ].divide(SizedBox(width: 8.0)),
              ),
            ),
          ],
          centerTitle: false,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 60.0),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Shift Policy',
                                style: FlutterFlowTheme.of(context)
                                    .displayMedium
                                    .override(
                                      font: GoogleFonts.interTight(
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .displayMedium
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF2D3748),
                                      fontSize: 32.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .displayMedium
                                          .fontStyle,
                                    ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 8.0, 0.0, 0.0),
                                child: Text(
                                  'Manage your team\'s work schedules',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyLarge
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight: FontWeight.normal,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyLarge
                                                  .fontStyle,
                                        ),
                                        color: Color(0xFF718096),
                                        fontSize: 16.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.normal,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyLarge
                                            .fontStyle,
                                      ),
                                ),
                              ),
                            ],
                          ),
                          Builder(
                            builder: (context) => FFButtonWidget(
                              onPressed: () async {
                                FFAppState().isUpdateYN = 0;
                                safeSetState(() {});
                                _model.publicUidResponseData =
                                    await VistoraApiGroup.generatePublicUidCall
                                        .call();

                                if ((_model.publicUidResponseData?.succeeded ??
                                    true)) {
                                  FFAppState().PublicUid = VistoraApiGroup
                                      .generatePublicUidCall
                                      .publicuid(
                                    (_model.publicUidResponseData?.jsonBody ??
                                        ''),
                                  )!;
                                  FFAppState().isUpdateYN = 0;
                                  safeSetState(() {});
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
                                        child: GestureDetector(
                                          onTap: () {
                                            FocusScope.of(dialogContext)
                                                .unfocus();
                                            FocusManager.instance.primaryFocus
                                                ?.unfocus();
                                          },
                                          child: Container(
                                            width: MediaQuery.sizeOf(context)
                                                    .width *
                                                0.7,
                                            child: ComponentShiftPolicyWidget(
                                              updateYNshiftCode: '',
                                              updateYNshiftName: '',
                                              updateYNshiftStartTime: '',
                                              updateYNfirstHalf: '',
                                              updateYNsecondHalf: '',
                                              updateYNcheckin: '',
                                              updateYNgracetimeEarly: '',
                                              updateYNgracetimeLate: '',
                                              updateYNabsenceHalfday: '',
                                              updateYNabsenceFullday: '',
                                              updateYNabsenceHalfdayAbsentAftr:
                                                  '',
                                              updateYNabsenceFulldayAbsentAftr:
                                                  '',
                                              updateYNabsenceSecondhalfAbsentChckoutBefore:
                                                  '',
                                              updateYNabsenceShiftallowanceYn:
                                                  0,
                                              updateYNabsenceRestrictManagerBackdateYn:
                                                  0,
                                              updateYNabsenceRestrictHrBackdateYn:
                                                  0,
                                              updateYNabsenceRestrictManagerFuture:
                                                  0,
                                              updateYNabsenceRestrictHrFuture:
                                                  0,
                                              updateYNadvSettingsSihftBreakDeductionYn:
                                                  0,
                                              updateYNadvSettingsDeductTimeBeforeShiftYn:
                                                  0,
                                              updateYNadvSettingsRestrictWorkAftrCutoffYn:
                                                  0,
                                              updateYNadvSettingsVisibleInWrkplanRqstYn:
                                                  0,
                                              updateYNdefineWeeklyOffYn: 0,
                                            ),
                                          ),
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
                                        child: GestureDetector(
                                          onTap: () {
                                            FocusScope.of(dialogContext)
                                                .unfocus();
                                            FocusManager.instance.primaryFocus
                                                ?.unfocus();
                                          },
                                          child: Container(
                                            width: MediaQuery.sizeOf(context)
                                                    .width *
                                                0.35,
                                            child:
                                                ErrorMessageComponentWidget(),
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                }

                                _model.clearQueryCacheShiftPolicyGridCache();

                                safeSetState(() {});
                              },
                              text: 'Add Policy',
                              icon: Icon(
                                Icons.add_rounded,
                                size: 20.0,
                              ),
                              options: FFButtonOptions(
                                height: 52.0,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    20.0, 0.0, 20.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 8.0, 0.0),
                                iconColor: Colors.white,
                                color: Color(0xFF667EEA),
                                textStyle: FlutterFlowTheme.of(context)
                                    .titleMedium
                                    .override(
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
                                elevation: 3.0,
                                borderSide: BorderSide(
                                  color: Colors.transparent,
                                ),
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                            ),
                          ),
                        ],
                      ),
                      FutureBuilder<ApiCallResponse>(
                        future: _model.queryCacheShiftPolicyGrid(
                          requestFn: () =>
                              VistoraApiGroup.fetchShiftPolicyByCorpIdCall.call(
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
                          final gridViewFetchShiftPolicyByCorpIdResponse =
                              snapshot.data!;

                          return Builder(
                            builder: (context) {
                              final shiftPolicyResponseData =
                                  VistoraApiGroup.fetchShiftPolicyByCorpIdCall
                                          .data(
                                            gridViewFetchShiftPolicyByCorpIdResponse
                                                .jsonBody,
                                          )
                                          ?.toList() ??
                                      [];

                              return GridView.builder(
                                padding: EdgeInsets.zero,
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 30.0,
                                  mainAxisSpacing: 20.0,
                                  childAspectRatio: 2.0,
                                ),
                                primary: false,
                                shrinkWrap: true,
                                scrollDirection: Axis.vertical,
                                itemCount: shiftPolicyResponseData.length,
                                itemBuilder:
                                    (context, shiftPolicyResponseDataIndex) {
                                  final shiftPolicyResponseDataItem =
                                      shiftPolicyResponseData[
                                          shiftPolicyResponseDataIndex];
                                  return Padding(
                                    padding: EdgeInsets.all(20.0),
                                    child: Material(
                                      color: Colors.transparent,
                                      elevation: 10.0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(20.0),
                                      ),
                                      child: Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          boxShadow: [
                                            BoxShadow(
                                              blurRadius: 15.0,
                                              color: Color(0x40667EEA),
                                              offset: Offset(
                                                0.0,
                                                8.0,
                                              ),
                                            )
                                          ],
                                          gradient: LinearGradient(
                                            colors: [
                                              Color(0xFFCFFAFC),
                                              Color(0xFFF59006)
                                            ],
                                            stops: [0.0, 1.0],
                                            begin:
                                                AlignmentDirectional(1.0, 1.0),
                                            end: AlignmentDirectional(
                                                -1.0, -1.0),
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(20.0),
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.all(20.0),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Container(
                                                        width: 60.0,
                                                        height: 28.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              Color(0xFF4ADE80),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      14.0),
                                                        ),
                                                        child: Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsets.all(
                                                                    8.0),
                                                            child: Text(
                                                              'Active',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodySmall
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodySmall
                                                                          .fontStyle,
                                                                    ),
                                                                    color: Colors
                                                                        .white,
                                                                    fontSize:
                                                                        12.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Builder(
                                                            builder: (context) =>
                                                                FlutterFlowIconButton(
                                                              borderRadius: 8.0,
                                                              buttonSize: 40.0,
                                                              fillColor: Color(
                                                                  0xFFF88E0B),
                                                              icon: Icon(
                                                                Icons.edit,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .info,
                                                                size: 24.0,
                                                              ),
                                                              onPressed:
                                                                  () async {
                                                                FFAppState()
                                                                    .isUpdateYN = 1;
                                                                FFAppState()
                                                                        .PublicUid =
                                                                    getJsonField(
                                                                  shiftPolicyResponseDataItem,
                                                                  r'''$.puid''',
                                                                ).toString();
                                                                safeSetState(
                                                                    () {});
                                                                await showDialog(
                                                                  barrierDismissible:
                                                                      false,
                                                                  context:
                                                                      context,
                                                                  builder:
                                                                      (dialogContext) {
                                                                    return Dialog(
                                                                      elevation:
                                                                          0,
                                                                      insetPadding:
                                                                          EdgeInsets
                                                                              .zero,
                                                                      backgroundColor:
                                                                          Colors
                                                                              .transparent,
                                                                      alignment: AlignmentDirectional(
                                                                              0.0,
                                                                              0.0)
                                                                          .resolve(
                                                                              Directionality.of(context)),
                                                                      child:
                                                                          GestureDetector(
                                                                        onTap:
                                                                            () {
                                                                          FocusScope.of(dialogContext)
                                                                              .unfocus();
                                                                          FocusManager
                                                                              .instance
                                                                              .primaryFocus
                                                                              ?.unfocus();
                                                                        },
                                                                        child:
                                                                            Container(
                                                                          width:
                                                                              MediaQuery.sizeOf(context).width * 0.7,
                                                                          child:
                                                                              ComponentShiftPolicyWidget(
                                                                            updateYNshiftCode:
                                                                                getJsonField(
                                                                              shiftPolicyResponseDataItem,
                                                                              r'''$.shift_code''',
                                                                            ).toString(),
                                                                            updateYNshiftName:
                                                                                getJsonField(
                                                                              shiftPolicyResponseDataItem,
                                                                              r'''$.shift_name''',
                                                                            ).toString(),
                                                                            updateYNshiftStartTime:
                                                                                getJsonField(
                                                                              shiftPolicyResponseDataItem,
                                                                              r'''$.shift_start_time''',
                                                                            ).toString(),
                                                                            updateYNfirstHalf:
                                                                                getJsonField(
                                                                              shiftPolicyResponseDataItem,
                                                                              r'''$.first_half''',
                                                                            ).toString(),
                                                                            updateYNsecondHalf:
                                                                                getJsonField(
                                                                              shiftPolicyResponseDataItem,
                                                                              r'''$.second_half''',
                                                                            ).toString(),
                                                                            updateYNcheckin:
                                                                                getJsonField(
                                                                              shiftPolicyResponseDataItem,
                                                                              r'''$.checkin''',
                                                                            ).toString(),
                                                                            updateYNgracetimeEarly:
                                                                                getJsonField(
                                                                              shiftPolicyResponseDataItem,
                                                                              r'''$.gracetime_early''',
                                                                            ).toString(),
                                                                            updateYNgracetimeLate:
                                                                                getJsonField(
                                                                              shiftPolicyResponseDataItem,
                                                                              r'''$.gracetime_late''',
                                                                            ).toString(),
                                                                            updateYNabsenceHalfday:
                                                                                getJsonField(
                                                                              shiftPolicyResponseDataItem,
                                                                              r'''$.absence_halfday''',
                                                                            ).toString(),
                                                                            updateYNabsenceFullday:
                                                                                getJsonField(
                                                                              shiftPolicyResponseDataItem,
                                                                              r'''$.absence_fullday''',
                                                                            ).toString(),
                                                                            updateYNabsenceHalfdayAbsentAftr:
                                                                                getJsonField(
                                                                              shiftPolicyResponseDataItem,
                                                                              r'''$.absence_halfday_absent_aftr''',
                                                                            ).toString(),
                                                                            updateYNabsenceFulldayAbsentAftr:
                                                                                getJsonField(
                                                                              shiftPolicyResponseDataItem,
                                                                              r'''$.absence_fullday_absent_aftr''',
                                                                            ).toString(),
                                                                            updateYNabsenceSecondhalfAbsentChckoutBefore:
                                                                                getJsonField(
                                                                              shiftPolicyResponseDataItem,
                                                                              r'''$.absence_secondhalf_absent_chckout_before''',
                                                                            ).toString(),
                                                                            updateYNabsenceShiftallowanceYn:
                                                                                getJsonField(
                                                                              shiftPolicyResponseDataItem,
                                                                              r'''$.absence_shiftallowance_yn''',
                                                                            ),
                                                                            updateYNabsenceRestrictManagerBackdateYn:
                                                                                getJsonField(
                                                                              shiftPolicyResponseDataItem,
                                                                              r'''$.absence_restrict_manager_backdate_yn''',
                                                                            ),
                                                                            updateYNabsenceRestrictHrBackdateYn:
                                                                                getJsonField(
                                                                              shiftPolicyResponseDataItem,
                                                                              r'''$.absence_restrict_hr_backdate_yn''',
                                                                            ),
                                                                            updateYNabsenceRestrictManagerFuture:
                                                                                getJsonField(
                                                                              shiftPolicyResponseDataItem,
                                                                              r'''$.absence_restrict_manager_future''',
                                                                            ),
                                                                            updateYNabsenceRestrictHrFuture:
                                                                                getJsonField(
                                                                              shiftPolicyResponseDataItem,
                                                                              r'''$.absence_restrict_hr_future''',
                                                                            ),
                                                                            updateYNadvSettingsSihftBreakDeductionYn:
                                                                                getJsonField(
                                                                              shiftPolicyResponseDataItem,
                                                                              r'''$.adv_settings_sihft_break_deduction_yn''',
                                                                            ),
                                                                            updateYNadvSettingsDeductTimeBeforeShiftYn:
                                                                                getJsonField(
                                                                              shiftPolicyResponseDataItem,
                                                                              r'''$.adv_settings_deduct_time_before_shift_yn''',
                                                                            ),
                                                                            updateYNadvSettingsRestrictWorkAftrCutoffYn:
                                                                                getJsonField(
                                                                              shiftPolicyResponseDataItem,
                                                                              r'''$.adv_settings_restrict_work_aftr_cutoff_yn''',
                                                                            ),
                                                                            updateYNadvSettingsVisibleInWrkplanRqstYn:
                                                                                getJsonField(
                                                                              shiftPolicyResponseDataItem,
                                                                              r'''$.adv_settings_visible_in_wrkplan_rqst_yn''',
                                                                            ),
                                                                            updateYNdefineWeeklyOffYn:
                                                                                getJsonField(
                                                                              shiftPolicyResponseDataItem,
                                                                              r'''$.define_weekly_off_yn''',
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    );
                                                                  },
                                                                );

                                                                _model
                                                                    .clearQueryCacheShiftPolicyGridCache();
                                                                FFAppState()
                                                                    .isUpdateYN = 0;
                                                                safeSetState(
                                                                    () {});
                                                              },
                                                            ),
                                                          ),
                                                          Builder(
                                                            builder: (context) =>
                                                                FlutterFlowIconButton(
                                                              borderRadius: 8.0,
                                                              buttonSize: 40.0,
                                                              fillColor: Color(
                                                                  0xFFF20202),
                                                              icon: Icon(
                                                                Icons
                                                                    .delete_sweep_sharp,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .info,
                                                                size: 24.0,
                                                              ),
                                                              onPressed:
                                                                  () async {
                                                                FFAppState()
                                                                        .SettingsShiftPolicyPublicUid =
                                                                    getJsonField(
                                                                  shiftPolicyResponseDataItem,
                                                                  r'''$.puid''',
                                                                ).toString();
                                                                FFAppState()
                                                                    .isDeleteSettingsShiftPolicy = 1;
                                                                safeSetState(
                                                                    () {});
                                                                await showDialog(
                                                                  context:
                                                                      context,
                                                                  builder:
                                                                      (dialogContext) {
                                                                    return Dialog(
                                                                      elevation:
                                                                          0,
                                                                      insetPadding:
                                                                          EdgeInsets
                                                                              .zero,
                                                                      backgroundColor:
                                                                          Colors
                                                                              .transparent,
                                                                      alignment: AlignmentDirectional(
                                                                              0.0,
                                                                              0.0)
                                                                          .resolve(
                                                                              Directionality.of(context)),
                                                                      child:
                                                                          GestureDetector(
                                                                        onTap:
                                                                            () {
                                                                          FocusScope.of(dialogContext)
                                                                              .unfocus();
                                                                          FocusManager
                                                                              .instance
                                                                              .primaryFocus
                                                                              ?.unfocus();
                                                                        },
                                                                        child:
                                                                            DeleteComponentWidget(),
                                                                      ),
                                                                    );
                                                                  },
                                                                );

                                                                _model
                                                                    .clearQueryCacheShiftPolicyGridCache();
                                                              },
                                                            ),
                                                          ),
                                                        ].divide(SizedBox(
                                                            width: 8.0)),
                                                      ),
                                                    ],
                                                  ),
                                                  Text(
                                                    getJsonField(
                                                      shiftPolicyResponseDataItem,
                                                      r'''$.shift_name''',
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
                                                          fontSize: 20.0,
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
                                                  Text(
                                                    getJsonField(
                                                      shiftPolicyResponseDataItem,
                                                      r'''$.shift_code''',
                                                    ).toString(),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          color:
                                                              Color(0xE6FFFFFF),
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
                                                ].divide(SizedBox(height: 8.0)),
                                              ),
                                              Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    '${getJsonField(
                                                      shiftPolicyResponseDataItem,
                                                      r'''$.shift_start_time''',
                                                    ).toString()} - ${getJsonField(
                                                      shiftPolicyResponseDataItem,
                                                      r'''$.second_half''',
                                                    ).toString()}',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyLarge
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontStyle,
                                                          ),
                                                          color: Colors.white,
                                                          fontSize: 16.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyLarge
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                  Text(
                                                    '8 hours duration',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodySmall
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontStyle,
                                                          ),
                                                          color:
                                                              Color(0xCCFFFFFF),
                                                          fontSize: 12.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ].divide(SizedBox(height: 4.0)),
                                              ),
                                            ],
                                          ),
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
                    ]
                        .divide(SizedBox(height: 24.0))
                        .addToStart(SizedBox(height: 32.0))
                        .addToEnd(SizedBox(height: 24.0)),
                  ),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.0, 1.0),
                child: Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 10.0),
                  child: wrapWithModel(
                    model: _model.navBarTimeShiftModel,
                    updateCallback: () => safeSetState(() {}),
                    child: NavBarTimeShiftWidget(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
