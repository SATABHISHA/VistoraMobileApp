import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/nav_bar_components/nav_bar_time_shift/nav_bar_time_shift_widget.dart';
import '/settings_page/time_office/leave/settings_common_components_web_mobile/component_leave_policy/component_leave_policy_widget.dart';
import '/settings_page/time_office/leave/settings_common_components_web_mobile/leave_type/leave_type_widget.dart';
import '/settings_page/time_office/leave/settings_common_components_web_mobile/leave_type_settings/leave_type_settings_widget.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'leave_policy_model.dart';
export 'leave_policy_model.dart';

/// Create a beautiful and colourful leave policy page having page title leave
/// policy and one add button to add leave policy and having list in card view
/// contains details of list having leave policy type, applicable on company
/// name and active y/n with edit view icon and on the right side or left side
/// show a list view of leave type having one add button for leave type at top
/// and leave type detail list containing details are leave type, leave type
/// code, activeyn, time period jan-dec, paid/nonpaid and edit view icon
class LeavePolicyWidget extends StatefulWidget {
  const LeavePolicyWidget({super.key});

  static String routeName = 'LeavePolicy';
  static String routePath = '/leavePolicy';

  @override
  State<LeavePolicyWidget> createState() => _LeavePolicyWidgetState();
}

class _LeavePolicyWidgetState extends State<LeavePolicyWidget> {
  late LeavePolicyModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LeavePolicyModel());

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
        backgroundColor: Color(0xFFF8F9FA),
        body: SafeArea(
          top: true,
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 70.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      flex: 3,
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            24.0, 0.0, 24.0, 0.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Leave Policy',
                                  style: FlutterFlowTheme.of(context)
                                      .headlineMedium
                                      .override(
                                        font: GoogleFonts.interTight(
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .headlineMedium
                                                  .fontStyle,
                                        ),
                                        color: Color(0xFF2C3E50),
                                        fontSize: 28.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .headlineMedium
                                            .fontStyle,
                                      ),
                                ),
                                Builder(
                                  builder: (context) => FFButtonWidget(
                                    onPressed: () async {
                                      FFAppState().isUpdateYN = 0;
                                      safeSetState(() {});
                                      await showDialog(
                                        barrierDismissible: false,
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
                                            child: GestureDetector(
                                              onTap: () {
                                                FocusScope.of(dialogContext)
                                                    .unfocus();
                                                FocusManager
                                                    .instance.primaryFocus
                                                    ?.unfocus();
                                              },
                                              child: Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        0.6,
                                                child:
                                                    ComponentLeavePolicyWidget(),
                                              ),
                                            ),
                                          );
                                        },
                                      );

                                      FFAppState()
                                          .clearQueryCacheLeaveTypeListViewCache();
                                    },
                                    text: 'Add Policy',
                                    icon: Icon(
                                      Icons.add_rounded,
                                      size: 18.0,
                                    ),
                                    options: FFButtonOptions(
                                      height: 44.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          20.0, 0.0, 20.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      iconColor: Colors.white,
                                      color: Color(0xFF3498DB),
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            font: GoogleFonts.interTight(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontStyle,
                                            ),
                                            color: Colors.white,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                      elevation: 2.0,
                                      borderRadius: BorderRadius.circular(12.0),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            FutureBuilder<ApiCallResponse>(
                              future: FFAppState().queryCacheLeaveTypeListView(
                                requestFn: () => VistoraApiGroup
                                    .fetchLeavePolicyByCorpIdCall
                                    .call(
                                  corpid: FFAppState().CorpId,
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
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                          FlutterFlowTheme.of(context).primary,
                                        ),
                                      ),
                                    ),
                                  );
                                }
                                final listViewFetchLeavePolicyByCorpIdResponse =
                                    snapshot.data!;

                                return Builder(
                                  builder: (context) {
                                    final leaveTypeResponseData =
                                        VistoraApiGroup
                                                .fetchLeavePolicyByCorpIdCall
                                                .data(
                                                  listViewFetchLeavePolicyByCorpIdResponse
                                                      .jsonBody,
                                                )
                                                ?.toList() ??
                                            [];

                                    return ListView.separated(
                                      padding: EdgeInsets.zero,
                                      primary: false,
                                      shrinkWrap: true,
                                      scrollDirection: Axis.vertical,
                                      itemCount: leaveTypeResponseData.length,
                                      separatorBuilder: (_, __) =>
                                          SizedBox(height: 16.0),
                                      itemBuilder: (context,
                                          leaveTypeResponseDataIndex) {
                                        final leaveTypeResponseDataItem =
                                            leaveTypeResponseData[
                                                leaveTypeResponseDataIndex];
                                        return Card(
                                          clipBehavior:
                                              Clip.antiAliasWithSaveLayer,
                                          color: Colors.white,
                                          elevation: 3.0,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(16.0),
                                          ),
                                          child: Padding(
                                            padding: EdgeInsets.all(20.0),
                                            child: Container(
                                              width: double.infinity,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(16.0),
                                                border: Border.all(
                                                  color: Color(0xFFE8F4FD),
                                                  width: 1.0,
                                                ),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsets.all(16.0),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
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
                                                          width: 8.0,
                                                          height: 40.0,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Color(
                                                                0xFF27AE60),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        4.0),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        16.0,
                                                                        0.0,
                                                                        16.0,
                                                                        0.0),
                                                            child: Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Text(
                                                                  getJsonField(
                                                                    leaveTypeResponseDataItem,
                                                                    r'''$.policyName''',
                                                                  ).toString(),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .interTight(
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .titleMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        color: Color(
                                                                            0xFF2C3E50),
                                                                        fontSize:
                                                                            18.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .titleMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                                Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          4.0,
                                                                          0.0,
                                                                          0.0),
                                                                  child: Text(
                                                                    'Applicable On :  ${getJsonField(
                                                                      leaveTypeResponseDataItem,
                                                                      r'''$.applicabilityOn''',
                                                                    ).toString()}',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              Color(0xFF7F8C8D),
                                                                          fontSize:
                                                                              14.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ],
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
                                                                borderRadius:
                                                                    8.0,
                                                                buttonSize:
                                                                    36.0,
                                                                fillColor: Color(
                                                                    0xFFF3F4F6),
                                                                icon: Icon(
                                                                  Icons
                                                                      .edit_outlined,
                                                                  color: Color(
                                                                      0xFF3498DB),
                                                                  size: 18.0,
                                                                ),
                                                                onPressed:
                                                                    () async {
                                                                  FFAppState()
                                                                      .isUpdateYN = 1;
                                                                  FFAppState()
                                                                          .PublicUid =
                                                                      getJsonField(
                                                                    leaveTypeResponseDataItem,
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
                                                                            EdgeInsets.zero,
                                                                        backgroundColor:
                                                                            Colors.transparent,
                                                                        alignment:
                                                                            AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                                        child:
                                                                            GestureDetector(
                                                                          onTap:
                                                                              () {
                                                                            FocusScope.of(dialogContext).unfocus();
                                                                            FocusManager.instance.primaryFocus?.unfocus();
                                                                          },
                                                                          child:
                                                                              Container(
                                                                            width:
                                                                                MediaQuery.sizeOf(context).width * 0.6,
                                                                            child:
                                                                                ComponentLeavePolicyWidget(
                                                                              updatepolicyName: getJsonField(
                                                                                leaveTypeResponseDataItem,
                                                                                r'''$.policyName''',
                                                                              ).toString(),
                                                                              updatedescription: getJsonField(
                                                                                leaveTypeResponseDataItem,
                                                                                r'''$.description''',
                                                                              ).toString(),
                                                                              updateleaveType: getJsonField(
                                                                                leaveTypeResponseDataItem,
                                                                                r'''$.leaveType''',
                                                                              ).toString(),
                                                                              updateapplicabilityType: getJsonField(
                                                                                leaveTypeResponseDataItem,
                                                                                r'''$.applicabilityType''',
                                                                              ).toString(),
                                                                              updateapplicabilityOn: getJsonField(
                                                                                leaveTypeResponseDataItem,
                                                                                r'''$.applicabilityOn''',
                                                                              ).toString(),
                                                                              updateadvanceApplicabilityType: getJsonField(
                                                                                leaveTypeResponseDataItem,
                                                                                r'''$.advanceApplicabilityType''',
                                                                              ).toString(),
                                                                              updateadvanceApplicabilityOn: getJsonField(
                                                                                leaveTypeResponseDataItem,
                                                                                r'''$.advanceApplicabilityOn''',
                                                                              ).toString(),
                                                                              updatefromDays: getJsonField(
                                                                                leaveTypeResponseDataItem,
                                                                                r'''$.fromDays''',
                                                                              ).toString(),
                                                                              updatetoDays: getJsonField(
                                                                                leaveTypeResponseDataItem,
                                                                                r'''$.toDays''',
                                                                              ).toString(),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      );
                                                                    },
                                                                  );

                                                                  FFAppState()
                                                                      .clearQueryCacheLeaveTypeListViewCache();
                                                                },
                                                              ),
                                                            ),
                                                            FlutterFlowIconButton(
                                                              borderRadius: 8.0,
                                                              buttonSize: 36.0,
                                                              fillColor: Color(
                                                                  0xFFF3F4F6),
                                                              icon: Icon(
                                                                Icons
                                                                    .delete_rounded,
                                                                color: Color(
                                                                    0xFFF71D18),
                                                                size: 18.0,
                                                              ),
                                                              onPressed: () {
                                                                print(
                                                                    'IconButton pressed ...');
                                                              },
                                                            ),
                                                          ].divide(SizedBox(
                                                              width: 8.0)),
                                                        ),
                                                      ],
                                                    ),
                                                  ].divide(
                                                      SizedBox(height: 12.0)),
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
                              .divide(SizedBox(height: 16.0))
                              .addToStart(SizedBox(height: 24.0)),
                        ),
                      ),
                    ),
                    Container(
                      width: 2.0,
                      height: double.infinity,
                      decoration: BoxDecoration(
                        color: Color(0xFFE8ECEF),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            24.0, 0.0, 24.0, 0.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Leave Types',
                                  style: FlutterFlowTheme.of(context)
                                      .headlineMedium
                                      .override(
                                        font: GoogleFonts.interTight(
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .headlineMedium
                                                  .fontStyle,
                                        ),
                                        color: Color(0xFF8E44AD),
                                        fontSize: 28.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .headlineMedium
                                            .fontStyle,
                                      ),
                                ),
                                Builder(
                                  builder: (context) => FFButtonWidget(
                                    onPressed: () async {
                                      FFAppState().isUpdateYN = 0;
                                      safeSetState(() {});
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
                                            child: GestureDetector(
                                              onTap: () {
                                                FocusScope.of(dialogContext)
                                                    .unfocus();
                                                FocusManager
                                                    .instance.primaryFocus
                                                    ?.unfocus();
                                              },
                                              child: Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        0.4,
                                                child: LeaveTypeWidget(),
                                              ),
                                            ),
                                          );
                                        },
                                      );

                                      FFAppState()
                                          .clearQueryCacheLeaveTypeCache();
                                    },
                                    text: 'Add Type',
                                    icon: Icon(
                                      Icons.add_rounded,
                                      size: 18.0,
                                    ),
                                    options: FFButtonOptions(
                                      height: 44.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          20.0, 0.0, 20.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      iconColor: Colors.white,
                                      color: Color(0xFF8E44AD),
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            font: GoogleFonts.interTight(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontStyle,
                                            ),
                                            color: Colors.white,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                      elevation: 2.0,
                                      borderRadius: BorderRadius.circular(12.0),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            FutureBuilder<ApiCallResponse>(
                              future: FFAppState().queryCacheLeaveType(
                                requestFn: () => VistoraApiGroup
                                    .fetchLeaveTypeBasicConfigurationByCorpIdCall
                                    .call(
                                  corpid: FFAppState().CorpId,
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
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                          FlutterFlowTheme.of(context).primary,
                                        ),
                                      ),
                                    ),
                                  );
                                }
                                final listViewFetchLeaveTypeBasicConfigurationByCorpIdResponse =
                                    snapshot.data!;

                                return Builder(
                                  builder: (context) {
                                    final leaveTypeBasicConfigurationResult =
                                        VistoraApiGroup
                                                .fetchLeaveTypeBasicConfigurationByCorpIdCall
                                                .data(
                                                  listViewFetchLeaveTypeBasicConfigurationByCorpIdResponse
                                                      .jsonBody,
                                                )
                                                ?.toList() ??
                                            [];

                                    return ListView.separated(
                                      padding: EdgeInsets.zero,
                                      primary: false,
                                      shrinkWrap: true,
                                      scrollDirection: Axis.vertical,
                                      itemCount:
                                          leaveTypeBasicConfigurationResult
                                              .length,
                                      separatorBuilder: (_, __) =>
                                          SizedBox(height: 12.0),
                                      itemBuilder: (context,
                                          leaveTypeBasicConfigurationResultIndex) {
                                        final leaveTypeBasicConfigurationResultItem =
                                            leaveTypeBasicConfigurationResult[
                                                leaveTypeBasicConfigurationResultIndex];
                                        return Card(
                                          clipBehavior:
                                              Clip.antiAliasWithSaveLayer,
                                          color: Colors.white,
                                          elevation: 2.0,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                          ),
                                          child: Padding(
                                            padding: EdgeInsets.all(16.0),
                                            child: Container(
                                              width: double.infinity,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(12.0),
                                                border: Border.all(
                                                  color: Color(0xFFF0F3FF),
                                                  width: 1.0,
                                                ),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsets.all(16.0),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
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
                                                        Expanded(
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Text(
                                                                getJsonField(
                                                                  leaveTypeBasicConfigurationResultItem,
                                                                  r'''$.leaveName''',
                                                                ).toString(),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .interTight(
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .fontStyle,
                                                                      ),
                                                                      color: Color(
                                                                          0xFF2C3E50),
                                                                      fontSize:
                                                                          16.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleSmall
                                                                          .fontStyle,
                                                                    ),
                                                              ),
                                                              Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            2.0,
                                                                            0.0,
                                                                            0.0),
                                                                child: Text(
                                                                  'Code: ${getJsonField(
                                                                    leaveTypeBasicConfigurationResultItem,
                                                                    r'''$.leaveCode''',
                                                                  ).toString()}',
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodySmall
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodySmall
                                                                              .fontStyle,
                                                                        ),
                                                                        color: Color(
                                                                            0xFF7F8C8D),
                                                                        fontSize:
                                                                            12.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodySmall
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodySmall
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            if ((int var1) {
                                                              return var1 == 0
                                                                  ? true
                                                                  : false;
                                                            }(getJsonField(
                                                              leaveTypeBasicConfigurationResultItem,
                                                              r'''$.isConfigurationCompletedYN''',
                                                            )))
                                                              Builder(
                                                                builder:
                                                                    (context) =>
                                                                        InkWell(
                                                                  splashColor:
                                                                      Colors
                                                                          .transparent,
                                                                  focusColor: Colors
                                                                      .transparent,
                                                                  hoverColor: Colors
                                                                      .transparent,
                                                                  highlightColor:
                                                                      Colors
                                                                          .transparent,
                                                                  onTap:
                                                                      () async {
                                                                    FFAppState()
                                                                            .PublicUid =
                                                                        getJsonField(
                                                                      leaveTypeBasicConfigurationResultItem,
                                                                      r'''$.puid''',
                                                                    ).toString();
                                                                    FFAppState()
                                                                        .isUpdateYN = 0;
                                                                    safeSetState(
                                                                        () {});
                                                                    FFAppState()
                                                                        .clearQueryCacheLeaveTypeFullConfigurationCache();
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
                                                                              EdgeInsets.zero,
                                                                          backgroundColor:
                                                                              Colors.transparent,
                                                                          alignment:
                                                                              AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                                          child:
                                                                              GestureDetector(
                                                                            onTap:
                                                                                () {
                                                                              FocusScope.of(dialogContext).unfocus();
                                                                              FocusManager.instance.primaryFocus?.unfocus();
                                                                            },
                                                                            child:
                                                                                Container(
                                                                              width: MediaQuery.sizeOf(context).width * 0.6,
                                                                              child: LeaveTypeSettingsWidget(),
                                                                            ),
                                                                          ),
                                                                        );
                                                                      },
                                                                    );

                                                                    FFAppState()
                                                                        .clearQueryCacheLeaveTypeCache();
                                                                  },
                                                                  child:
                                                                      Container(
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: Color(
                                                                          0xFFF32E15),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              10.0),
                                                                    ),
                                                                    child:
                                                                        Align(
                                                                      alignment:
                                                                          AlignmentDirectional(
                                                                              0.0,
                                                                              0.0),
                                                                      child:
                                                                          Padding(
                                                                        padding:
                                                                            EdgeInsets.all(8.0),
                                                                        child:
                                                                            Text(
                                                                          'Full Configuration Pending!\nConfigure Now',
                                                                          textAlign:
                                                                              TextAlign.start,
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodySmall
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.w500,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                ),
                                                                                color: Colors.white,
                                                                                fontSize: 10.0,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w500,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            Builder(
                                                              builder: (context) =>
                                                                  FlutterFlowIconButton(
                                                                borderRadius:
                                                                    6.0,
                                                                buttonSize:
                                                                    28.0,
                                                                fillColor: Color(
                                                                    0xFFFC7E4D),
                                                                icon: Icon(
                                                                  Icons
                                                                      .edit_outlined,
                                                                  color: Color(
                                                                      0xFFF6F7F8),
                                                                  size: 14.0,
                                                                ),
                                                                onPressed:
                                                                    () async {
                                                                  FFAppState()
                                                                      .isUpdateYN = 1;
                                                                  FFAppState()
                                                                          .PublicUid =
                                                                      getJsonField(
                                                                    leaveTypeBasicConfigurationResultItem,
                                                                    r'''$.puid''',
                                                                  ).toString();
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
                                                                            EdgeInsets.zero,
                                                                        backgroundColor:
                                                                            Colors.transparent,
                                                                        alignment:
                                                                            AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                                        child:
                                                                            GestureDetector(
                                                                          onTap:
                                                                              () {
                                                                            FocusScope.of(dialogContext).unfocus();
                                                                            FocusManager.instance.primaryFocus?.unfocus();
                                                                          },
                                                                          child:
                                                                              LeaveTypeWidget(
                                                                            updateleaveCode:
                                                                                getJsonField(
                                                                              leaveTypeBasicConfigurationResultItem,
                                                                              r'''$.leaveCode''',
                                                                            ).toString(),
                                                                            updateleaveName:
                                                                                getJsonField(
                                                                              leaveTypeBasicConfigurationResultItem,
                                                                              r'''$.leaveName''',
                                                                            ).toString(),
                                                                            updateleaveCycleStartMonth:
                                                                                getJsonField(
                                                                              leaveTypeBasicConfigurationResultItem,
                                                                              r'''$.leaveCycleStartMonth''',
                                                                            ).toString(),
                                                                            updateleaveCycleEndMonth:
                                                                                getJsonField(
                                                                              leaveTypeBasicConfigurationResultItem,
                                                                              r'''$.leaveCycleEndMonth''',
                                                                            ).toString(),
                                                                            updateleaveTypeTobeCredited:
                                                                                getJsonField(
                                                                              leaveTypeBasicConfigurationResultItem,
                                                                              r'''$.leaveTypeTobeCredited''',
                                                                            ).toString(),
                                                                            updatelimitDays:
                                                                                getJsonField(
                                                                              leaveTypeBasicConfigurationResultItem,
                                                                              r'''$.LimitDays''',
                                                                            ).toString(),
                                                                            updateleaveType:
                                                                                getJsonField(
                                                                              leaveTypeBasicConfigurationResultItem,
                                                                              r'''$.LeaveType''',
                                                                            ).toString(),
                                                                            updateencahsmentAllowedYN: (int var1, int var2) {
                                                                              return var1 == 1 && var2 == 1 ? "Yes" : "No";
                                                                            }(
                                                                                FFAppState().isUpdateYN,
                                                                                getJsonField(
                                                                                  leaveTypeBasicConfigurationResultItem,
                                                                                  r'''$.encahsmentAllowedYN''',
                                                                                )),
                                                                          ),
                                                                        ),
                                                                      );
                                                                    },
                                                                  );

                                                                  FFAppState()
                                                                      .clearQueryCacheLeaveTypeCache();
                                                                },
                                                              ),
                                                            ),
                                                            if ((int var1) {
                                                              return var1 == 1
                                                                  ? true
                                                                  : false;
                                                            }(getJsonField(
                                                              leaveTypeBasicConfigurationResultItem,
                                                              r'''$.isConfigurationCompletedYN''',
                                                            )))
                                                              Builder(
                                                                builder:
                                                                    (context) =>
                                                                        InkWell(
                                                                  splashColor:
                                                                      Colors
                                                                          .transparent,
                                                                  focusColor: Colors
                                                                      .transparent,
                                                                  hoverColor: Colors
                                                                      .transparent,
                                                                  highlightColor:
                                                                      Colors
                                                                          .transparent,
                                                                  onTap:
                                                                      () async {
                                                                    FFAppState()
                                                                            .PublicUid =
                                                                        getJsonField(
                                                                      leaveTypeBasicConfigurationResultItem,
                                                                      r'''$.puid''',
                                                                    ).toString();
                                                                    FFAppState()
                                                                        .isUpdateYN = 1;
                                                                    safeSetState(
                                                                        () {});
                                                                    FFAppState()
                                                                        .clearQueryCacheLeaveTypeFullConfigurationCache();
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
                                                                              EdgeInsets.zero,
                                                                          backgroundColor:
                                                                              Colors.transparent,
                                                                          alignment:
                                                                              AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                                          child:
                                                                              GestureDetector(
                                                                            onTap:
                                                                                () {
                                                                              FocusScope.of(dialogContext).unfocus();
                                                                              FocusManager.instance.primaryFocus?.unfocus();
                                                                            },
                                                                            child:
                                                                                Container(
                                                                              width: MediaQuery.sizeOf(context).width * 0.6,
                                                                              child: LeaveTypeSettingsWidget(),
                                                                            ),
                                                                          ),
                                                                        );
                                                                      },
                                                                    );

                                                                    FFAppState()
                                                                        .clearQueryCacheLeaveTypeCache();
                                                                  },
                                                                  child:
                                                                      Container(
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: Color(
                                                                          0xFFFF7600),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              10.0),
                                                                    ),
                                                                    child:
                                                                        Padding(
                                                                      padding:
                                                                          EdgeInsets.all(
                                                                              5.0),
                                                                      child:
                                                                          Text(
                                                                        'Edit \nFull Configuration',
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: Color(0xFFF7F8F9),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                          ].divide(SizedBox(
                                                              width: 6.0)),
                                                        ),
                                                      ],
                                                    ),
                                                    Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Text(
                                                          '${getJsonField(
                                                            leaveTypeBasicConfigurationResultItem,
                                                            r'''$.leaveCycleStartMonth''',
                                                          ).toString()} - ${getJsonField(
                                                            leaveTypeBasicConfigurationResultItem,
                                                            r'''$.leaveCycleEndMonth''',
                                                          ).toString()}',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodySmall
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                                ),
                                                                color: Color(
                                                                    0xFF95A5A6),
                                                                fontSize: 12.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ],
                                                    ),
                                                  ].divide(
                                                      SizedBox(height: 8.0)),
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
                              .divide(SizedBox(height: 16.0))
                              .addToStart(SizedBox(height: 24.0)),
                        ),
                      ),
                    ),
                  ],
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
