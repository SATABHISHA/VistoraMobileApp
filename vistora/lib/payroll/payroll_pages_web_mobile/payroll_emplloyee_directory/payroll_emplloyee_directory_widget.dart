import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/payroll/components_web_mobile/component_initiate_payroll_message_dialogue_box/component_initiate_payroll_message_dialogue_box_widget.dart';
import '/payroll/components_web_mobile/component_release_except_on_hold_payroll_message_dialogue_box/component_release_except_on_hold_payroll_message_dialogue_box_widget.dart';
import '/payroll/components_web_mobile/component_release_payroll_message_dialogue_box/component_release_payroll_message_dialogue_box_widget.dart';
import '/payroll/components_web_mobile/component_salary_report_view_at_a_glance/component_salary_report_view_at_a_glance_widget.dart';
import '/payroll/components_web_mobile/componet_payroll_sub_branch/componet_payroll_sub_branch_widget.dart';
import '/payroll/payroll_pages_web_mobile/component_employee_list/component_employee_list_widget.dart';
import '/payroll/payroll_pages_web_mobile/component_payroll_rollback/component_payroll_rollback_widget.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'payroll_emplloyee_directory_model.dart';
export 'payroll_emplloyee_directory_model.dart';

/// Create a beautiful web page of employees having list of employees showing
/// information of employees i.e Employee Name with Employee Code, Company
/// Name, Place, Reporting Manager, Date of Joining, phone number, email id
/// and employee image also having Add Employee button at top
class PayrollEmplloyeeDirectoryWidget extends StatefulWidget {
  const PayrollEmplloyeeDirectoryWidget({
    super.key,
    this.companyName,
    this.corpId,
    int? empPhotoYN,
  }) : this.empPhotoYN = empPhotoYN ?? 1;

  final String? companyName;
  final String? corpId;
  final int empPhotoYN;

  static String routeName = 'PayrollEmplloyeeDirectory';
  static String routePath = '/payrollEmplloyeeDirectory';

  @override
  State<PayrollEmplloyeeDirectoryWidget> createState() =>
      _PayrollEmplloyeeDirectoryWidgetState();
}

class _PayrollEmplloyeeDirectoryWidgetState
    extends State<PayrollEmplloyeeDirectoryWidget> {
  late PayrollEmplloyeeDirectoryModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PayrollEmplloyeeDirectoryModel());

    _model.textFieldSearchListViewTextController ??= TextEditingController();
    _model.textFieldSearchListViewFocusNode ??= FocusNode();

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
        backgroundColor: Colors.white,
        body: SafeArea(
          top: true,
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            responsiveVisibility(
                              context: context,
                              tablet: false,
                              tabletLandscape: false,
                              desktop: false,
                            ) ? 12.0 : 24.0,
                            responsiveVisibility(
                              context: context,
                              tablet: false,
                              tabletLandscape: false,
                              desktop: false,
                            ) ? 12.0 : 20.0,
                            responsiveVisibility(
                              context: context,
                              tablet: false,
                              tabletLandscape: false,
                              desktop: false,
                            ) ? 12.0 : 24.0,
                            responsiveVisibility(
                              context: context,
                              tablet: false,
                              tabletLandscape: false,
                              desktop: false,
                            ) ? 12.0 : 20.0),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            boxShadow: responsiveVisibility(
                              context: context,
                              tablet: false,
                              tabletLandscape: false,
                              desktop: false,
                            ) ? [
                              BoxShadow(
                                blurRadius: 12.0,
                                color: Color(0x40000000),
                                offset: Offset(0.0, 4.0),
                              )
                            ] : [
                              BoxShadow(
                                blurRadius: 8.0,
                                color: Color(0x1A000000),
                                offset: Offset(0.0, 2.0),
                              )
                            ],
                            gradient: LinearGradient(
                              colors: responsiveVisibility(
                                context: context,
                                tablet: false,
                                tabletLandscape: false,
                                desktop: false,
                              ) ? [
                                Color(0xFF667EEA),
                                Color(0xFF764BA2),
                              ] : [
                                Color(0xFFF7D182),
                                Color(0xFF654D4D),
                              ],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(-1.0, -0.5),
                              end: AlignmentDirectional(1.0, 0.5),
                            ),
                            borderRadius: BorderRadius.circular(
                              responsiveVisibility(
                                context: context,
                                tablet: false,
                                tabletLandscape: false,
                                desktop: false,
                              ) ? 16.0 : 12.0),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(
                              responsiveVisibility(
                                context: context,
                                tablet: false,
                                tabletLandscape: false,
                                desktop: false,
                              ) ? 16.0 : 12.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                FlutterFlowIconButton(
                                  borderRadius: 8.0,
                                  buttonSize: 40.0,
                                  fillColor: Color(0x33FFFFFF),
                                  icon: Icon(
                                    Icons.menu_rounded,
                                    color: Colors.white,
                                    size: 24.0,
                                  ),
                                  onPressed: () async {
                                    scaffoldKey.currentState!.openDrawer();
                                  },
                                ),
                                Flexible(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Flexible(
                                            child: Text(
                                              'Payroll Employee Directory For The Month Of  ${FFAppState().payrollMonth}  ${FFAppState().payrollYear}',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .headlineMedium
                                                  .override(
                                                    font:
                                                        GoogleFonts.interTight(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .headlineMedium
                                                              .fontStyle,
                                                    ),
                                                    color: Color(0xFFFAFAFB),
                                                    fontSize: responsiveVisibility(
                                                      context: context,
                                                      tablet: false,
                                                      tabletLandscape: false,
                                                      desktop: false,
                                                    ) ? 16.0 : 22.0,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.bold,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .headlineMedium
                                                            .fontStyle,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 4.0, 0.0, 0.0),
                                        child: Text(
                                          'Manage your team members',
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
                                                color: responsiveVisibility(
                                                  context: context,
                                                  tablet: false,
                                                  tabletLandscape: false,
                                                  desktop: false,
                                                ) ? Color(0xFFE8E4F3) : Color(0xFFF7F9FA),
                                                fontSize: responsiveVisibility(
                                                  context: context,
                                                  tablet: false,
                                                  tabletLandscape: false,
                                                  desktop: false,
                                                ) ? 13.0 : 14.0,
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
                                      ),
                                    ],
                                  ),
                                ),
                              ].divide(SizedBox(width: 10.0)),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          responsiveVisibility(
                            context: context,
                            tablet: false,
                            tabletLandscape: false,
                            desktop: false,
                          ) ? 12.0 : 20.0,
                          responsiveVisibility(
                            context: context,
                            tablet: false,
                            tabletLandscape: false,
                            desktop: false,
                          ) ? 8.0 : 20.0,
                          responsiveVisibility(
                            context: context,
                            tablet: false,
                            tabletLandscape: false,
                            desktop: false,
                          ) ? 12.0 : 20.0,
                          responsiveVisibility(
                            context: context,
                            tablet: false,
                            tabletLandscape: false,
                            desktop: false,
                          ) ? 8.0 : 20.0),
                      child: responsiveVisibility(
                        context: context,
                        tablet: false,
                        tabletLandscape: false,
                        desktop: false,
                      ) ? Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Expanded(
                            child: Builder(
                              builder: (context) => FFButtonWidget(
                                onPressed: () async {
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
                                            FocusManager.instance.primaryFocus?.unfocus();
                                          },
                                          child: Container(
                                            width: MediaQuery.sizeOf(context).width * 0.9,
                                            child: ComponentInitiatePayrollMessageDialogueBoxWidget(
                                              companyName: widget!.companyName!,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                                text: 'Initiate',
                                icon: Icon(Icons.play_arrow, size: 16.0),
                                options: FFButtonOptions(
                                  height: 44.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                  color: Color(0xFF10B981),
                                  textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                    font: GoogleFonts.interTight(fontWeight: FontWeight.w600),
                                    color: Colors.white,
                                    fontSize: 14.0,
                                    letterSpacing: 0.0,
                                  ),
                                  elevation: 2.0,
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 8.0),
                          Expanded(
                            child: Builder(
                              builder: (context) => FFButtonWidget(
                                onPressed: () async {
                                  await showDialog(
                                    context: context,
                                    builder: (dialogContext) {
                                      return Dialog(
                                        elevation: 0,
                                        backgroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(16.0),
                                        ),
                                        child: Container(
                                          width: MediaQuery.sizeOf(context).width * 0.9,
                                          padding: EdgeInsets.all(20.0),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    'More Actions',
                                                    style: FlutterFlowTheme.of(context).headlineSmall.override(
                                                      font: GoogleFonts.interTight(fontWeight: FontWeight.bold),
                                                      color: Color(0xFF1E293B),
                                                      fontSize: 20.0,
                                                      letterSpacing: 0.0,
                                                    ),
                                                  ),
                                                  IconButton(
                                                    icon: Icon(Icons.close, color: Color(0xFF64748B)),
                                                    onPressed: () => Navigator.pop(dialogContext),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(height: 16.0),
                                              // Rollback Button
                                              Builder(
                                                builder: (innerContext) => SizedBox(
                                                  width: double.infinity,
                                                  child: FFButtonWidget(
                                                    onPressed: () async {
                                                      Navigator.pop(dialogContext);
                                                      await showDialog(
                                                        barrierDismissible: false,
                                                        context: context,
                                                        builder: (newDialogContext) {
                                                          return Dialog(
                                                            elevation: 0,
                                                            insetPadding: EdgeInsets.zero,
                                                            backgroundColor: Colors.transparent,
                                                            alignment: AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                            child: Container(
                                                              width: MediaQuery.sizeOf(context).width * 0.9,
                                                              child: ComponentPayrollRollbackWidget(
                                                                companyName: widget!.companyName!,
                                                                month: FFAppState().payrollMonth,
                                                                year: FFAppState().payrollYear,
                                                                corpId: FFAppState().CorpId,
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      );
                                                    },
                                                    text: 'Rollback Salary',
                                                    icon: Icon(Icons.undo, size: 18.0),
                                                    options: FFButtonOptions(
                                                      height: 48.0,
                                                      padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                                                      iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                      color: Color(0xFFEF4444),
                                                      textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                        font: GoogleFonts.interTight(fontWeight: FontWeight.w600),
                                                        color: Colors.white,
                                                        fontSize: 15.0,
                                                        letterSpacing: 0.0,
                                                      ),
                                                      elevation: 0.0,
                                                      borderRadius: BorderRadius.circular(12.0),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(height: 12.0),
                                              // Export All Button
                                              SizedBox(
                                                width: double.infinity,
                                                child: FFButtonWidget(
                                                  onPressed: () async {
                                                    Navigator.pop(dialogContext);
                                                    await actions.downloadPayrollExcel(
                                                      context,
                                                      widget!.corpId!,
                                                      widget!.companyName!,
                                                      FFAppState().payrollYear,
                                                      FFAppState().payrollMonth,
                                                    );
                                                  },
                                                  text: 'Export All',
                                                  icon: Icon(Icons.file_download, size: 18.0),
                                                  options: FFButtonOptions(
                                                    height: 48.0,
                                                    padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                                                    iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                    color: Color(0xFF3B82F6),
                                                    textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                      font: GoogleFonts.interTight(fontWeight: FontWeight.w600),
                                                      color: Colors.white,
                                                      fontSize: 15.0,
                                                      letterSpacing: 0.0,
                                                    ),
                                                    elevation: 0.0,
                                                    borderRadius: BorderRadius.circular(12.0),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(height: 12.0),
                                              // Export Released Only Button
                                              SizedBox(
                                                width: double.infinity,
                                                child: FFButtonWidget(
                                                  onPressed: () async {
                                                    Navigator.pop(dialogContext);
                                                    await actions.downloadPayrollExcelRelease(
                                                      context,
                                                      widget!.corpId!,
                                                      widget!.companyName!,
                                                      FFAppState().payrollYear,
                                                      FFAppState().payrollMonth,
                                                    );
                                                  },
                                                  text: 'Export Released Only',
                                                  icon: Icon(Icons.download_done, size: 18.0),
                                                  options: FFButtonOptions(
                                                    height: 48.0,
                                                    padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                                                    iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                    color: Color(0xFF8B5CF6),
                                                    textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                      font: GoogleFonts.interTight(fontWeight: FontWeight.w600),
                                                      color: Colors.white,
                                                      fontSize: 15.0,
                                                      letterSpacing: 0.0,
                                                    ),
                                                    elevation: 0.0,
                                                    borderRadius: BorderRadius.circular(12.0),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(height: 12.0),
                                              // Initiate Salary (Employee Specific) Button
                                              Builder(
                                                builder: (innerContext) => SizedBox(
                                                  width: double.infinity,
                                                  child: FFButtonWidget(
                                                    onPressed: () async {
                                                      Navigator.pop(dialogContext);
                                                      await showDialog(
                                                        barrierDismissible: false,
                                                        context: context,
                                                        builder: (newDialogContext) {
                                                          return Dialog(
                                                            elevation: 0,
                                                            insetPadding: EdgeInsets.zero,
                                                            backgroundColor: Colors.transparent,
                                                            alignment: AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                            child: Container(
                                                              width: MediaQuery.sizeOf(context).width * 0.9,
                                                              child: ComponentEmployeeListWidget(
                                                                companyName: widget!.companyName!,
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      );
                                                    },
                                                    text: 'Initiate (Employee Specific)',
                                                    icon: Icon(Icons.person_add_alt_1, size: 18.0),
                                                    options: FFButtonOptions(
                                                      height: 48.0,
                                                      padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                                                      iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                      color: Color(0xFF059669),
                                                      textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                        font: GoogleFonts.interTight(fontWeight: FontWeight.w600),
                                                        color: Colors.white,
                                                        fontSize: 15.0,
                                                        letterSpacing: 0.0,
                                                      ),
                                                      elevation: 0.0,
                                                      borderRadius: BorderRadius.circular(12.0),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(height: 12.0),
                                              // Release Payroll Button
                                              Builder(
                                                builder: (innerContext) => SizedBox(
                                                  width: double.infinity,
                                                  child: FFButtonWidget(
                                                    onPressed: () async {
                                                      Navigator.pop(dialogContext);
                                                      await showDialog(
                                                        barrierDismissible: false,
                                                        context: context,
                                                        builder: (newDialogContext) {
                                                          return Dialog(
                                                            elevation: 0,
                                                            insetPadding: EdgeInsets.zero,
                                                            backgroundColor: Colors.transparent,
                                                            alignment: AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                            child: Container(
                                                              width: MediaQuery.sizeOf(context).width * 0.9,
                                                              child: ComponentReleasePayrollMessageDialogueBoxWidget(
                                                                companyName: widget!.companyName!,
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      );
                                                    },
                                                    text: 'Release Payroll',
                                                    icon: Icon(Icons.check_circle_outline, size: 18.0),
                                                    options: FFButtonOptions(
                                                      height: 48.0,
                                                      padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                                                      iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                      color: Color(0xFF2563EB),
                                                      textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                        font: GoogleFonts.interTight(fontWeight: FontWeight.w600),
                                                        color: Colors.white,
                                                        fontSize: 15.0,
                                                        letterSpacing: 0.0,
                                                      ),
                                                      elevation: 0.0,
                                                      borderRadius: BorderRadius.circular(12.0),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(height: 12.0),
                                              // Release Except On Hold Button
                                              Builder(
                                                builder: (innerContext) => SizedBox(
                                                  width: double.infinity,
                                                  child: FFButtonWidget(
                                                    onPressed: () async {
                                                      Navigator.pop(dialogContext);
                                                      await showDialog(
                                                        barrierDismissible: false,
                                                        context: context,
                                                        builder: (newDialogContext) {
                                                          return Dialog(
                                                            elevation: 0,
                                                            insetPadding: EdgeInsets.zero,
                                                            backgroundColor: Colors.transparent,
                                                            alignment: AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                            child: Container(
                                                              width: MediaQuery.sizeOf(context).width * 0.9,
                                                              child: ComponentReleaseExceptOnHoldPayrollMessageDialogueBoxWidget(
                                                                companyName: widget!.companyName!,
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      );
                                                    },
                                                    text: 'Release Except On Hold',
                                                    icon: Icon(Icons.block, size: 18.0),
                                                    options: FFButtonOptions(
                                                      height: 48.0,
                                                      padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                                                      iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                      color: Color(0xFF7C3AED),
                                                      textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                        font: GoogleFonts.interTight(fontWeight: FontWeight.w600),
                                                        color: Colors.white,
                                                        fontSize: 15.0,
                                                        letterSpacing: 0.0,
                                                      ),
                                                      elevation: 0.0,
                                                      borderRadius: BorderRadius.circular(12.0),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(height: 12.0),
                                              // Export by Sub Branch Button
                                              Builder(
                                                builder: (innerContext) => SizedBox(
                                                  width: double.infinity,
                                                  child: FFButtonWidget(
                                                    onPressed: () async {
                                                      Navigator.pop(dialogContext);
                                                      await showDialog(
                                                        barrierDismissible: false,
                                                        context: context,
                                                        builder: (newDialogContext) {
                                                          return Dialog(
                                                            elevation: 0,
                                                            insetPadding: EdgeInsets.zero,
                                                            backgroundColor: Colors.transparent,
                                                            alignment: AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                            child: Container(
                                                              width: MediaQuery.sizeOf(context).width * 0.9,
                                                              child: ComponetPayrollSubBranchWidget(
                                                                companyName: widget!.companyName!,
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      );
                                                    },
                                                    text: 'Export by Sub Branch',
                                                    icon: Icon(Icons.account_tree, size: 18.0),
                                                    options: FFButtonOptions(
                                                      height: 48.0,
                                                      padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                                                      iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                      color: Color(0xFF0891B2),
                                                      textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                        font: GoogleFonts.interTight(fontWeight: FontWeight.w600),
                                                        color: Colors.white,
                                                        fontSize: 15.0,
                                                        letterSpacing: 0.0,
                                                      ),
                                                      elevation: 0.0,
                                                      borderRadius: BorderRadius.circular(12.0),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(height: 12.0),
                                              // Print All Salary Slips Button
                                              SizedBox(
                                                width: double.infinity,
                                                child: FFButtonWidget(
                                                  onPressed: () async {
                                                    Navigator.pop(dialogContext);
                                                    await actions.downloadAllSalarySlipsPdf(
                                                      context,
                                                      FFAppState().CorpId,
                                                      widget!.companyName!,
                                                      FFAppState().payrollYear,
                                                      FFAppState().payrollMonth,
                                                      'Released',
                                                    );
                                                  },
                                                  text: 'Print All Salary Slips',
                                                  icon: Icon(Icons.print, size: 18.0),
                                                  options: FFButtonOptions(
                                                    height: 48.0,
                                                    padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                                                    iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                    color: Color(0xFFDC2626),
                                                    textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                      font: GoogleFonts.interTight(fontWeight: FontWeight.w600),
                                                      color: Colors.white,
                                                      fontSize: 15.0,
                                                      letterSpacing: 0.0,
                                                    ),
                                                    elevation: 0.0,
                                                    borderRadius: BorderRadius.circular(12.0),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(height: 12.0),
                                              // Print All Custom Salary Slips Button
                                              SizedBox(
                                                width: double.infinity,
                                                child: FFButtonWidget(
                                                  onPressed: () async {
                                                    Navigator.pop(dialogContext);
                                                    await actions.downloadAllMacoCustomSalarySlipsPdf(
                                                      context,
                                                      FFAppState().CorpId,
                                                      widget!.companyName!,
                                                      FFAppState().payrollYear,
                                                      FFAppState().payrollMonth,
                                                      'Released',
                                                    );
                                                  },
                                                  text: 'Print All Custom Salary Slips',
                                                  icon: Icon(Icons.print_outlined, size: 18.0),
                                                  options: FFButtonOptions(
                                                    height: 48.0,
                                                    padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                                                    iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                    color: Color(0xFFEA580C),
                                                    textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                      font: GoogleFonts.interTight(fontWeight: FontWeight.w600),
                                                      color: Colors.white,
                                                      fontSize: 15.0,
                                                      letterSpacing: 0.0,
                                                    ),
                                                    elevation: 0.0,
                                                    borderRadius: BorderRadius.circular(12.0),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                                text: 'More',
                                icon: Icon(Icons.more_horiz, size: 16.0),
                                options: FFButtonOptions(
                                  height: 44.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                  color: Color(0xFF667EEA),
                                  textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                    font: GoogleFonts.interTight(fontWeight: FontWeight.w600),
                                    color: Colors.white,
                                    fontSize: 14.0,
                                    letterSpacing: 0.0,
                                  ),
                                  elevation: 2.0,
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ) : Wrap(
                        spacing: responsiveVisibility(
                          context: context,
                          tablet: false,
                          tabletLandscape: false,
                          desktop: false,
                        ) ? 8.0 : 10.0,
                        runSpacing: responsiveVisibility(
                          context: context,
                          tablet: false,
                          tabletLandscape: false,
                          desktop: false,
                        ) ? 8.0 : 10.0,
                        alignment: WrapAlignment.start,
                        crossAxisAlignment: WrapCrossAlignment.start,
                        direction: Axis.horizontal,
                        runAlignment: WrapAlignment.start,
                        verticalDirection: VerticalDirection.down,
                        clipBehavior: Clip.none,
                        children: [
                          Builder(
                            builder: (context) => FFButtonWidget(
                              onPressed: () async {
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
                                          FocusScope.of(dialogContext)
                                              .unfocus();
                                          FocusManager.instance.primaryFocus
                                              ?.unfocus();
                                        },
                                        child: Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.35,
                                          child:
                                              ComponentInitiatePayrollMessageDialogueBoxWidget(
                                            companyName: widget!.companyName!,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                              text: 'Initiate Salary',
                              icon: Icon(
                                Icons.input,
                                size: responsiveVisibility(
                                  context: context,
                                  tablet: false,
                                  tabletLandscape: false,
                                  desktop: false,
                                ) ? 13.0 : 15.0,
                              ),
                              options: FFButtonOptions(
                                height: responsiveVisibility(
                                  context: context,
                                  tablet: false,
                                  tabletLandscape: false,
                                  desktop: false,
                                ) ? 36.0 : 40.0,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    responsiveVisibility(
                                      context: context,
                                      tablet: false,
                                      tabletLandscape: false,
                                      desktop: false,
                                    ) ? 12.0 : 16.0, 0.0,
                                    responsiveVisibility(
                                      context: context,
                                      tablet: false,
                                      tabletLandscape: false,
                                      desktop: false,
                                    ) ? 12.0 : 16.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color: Color(0xFFA1FD3A),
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
                                      color: Color(0xFF2E2D2D),
                                      fontSize: responsiveVisibility(
                                        context: context,
                                        tablet: false,
                                        tabletLandscape: false,
                                        desktop: false,
                                      ) ? 12.0 : 16.0,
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
                          Builder(
                            builder: (context) => FFButtonWidget(
                              onPressed: () async {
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
                                          FocusScope.of(dialogContext)
                                              .unfocus();
                                          FocusManager.instance.primaryFocus
                                              ?.unfocus();
                                        },
                                        child: Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.35,
                                          child: ComponentPayrollRollbackWidget(
                                            companyName: widget!.companyName!,
                                            month: FFAppState().payrollMonth,
                                            year: FFAppState().payrollYear,
                                            corpId: FFAppState().CorpId,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                              text: 'Rollback Salary',
                              icon: Icon(
                                Icons.input,
                                size: 15.0,
                              ),
                              options: FFButtonOptions(
                                height: 40.0,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 0.0, 16.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color: Color(0xFFFF200B),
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
                                      color: Color(0xFFF8F7F7),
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
                          Builder(
                            builder: (context) => FFButtonWidget(
                              onPressed: () async {
                                FFAppState().selectedValues = [];
                                FFAppState()
                                    .selectedFilteredEmpCodesForSalaryProcess = [];
                                safeSetState(() {});
                                await showDialog(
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
                                          FocusScope.of(dialogContext)
                                              .unfocus();
                                          FocusManager.instance.primaryFocus
                                              ?.unfocus();
                                        },
                                        child: Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.4,
                                          child: ComponentEmployeeListWidget(
                                            companyName: widget!.companyName!,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                              text: 'Initiate Salary(Employee Specific)',
                              icon: Icon(
                                Icons.input,
                                size: 15.0,
                              ),
                              options: FFButtonOptions(
                                height: 40.0,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 0.0, 16.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color: Color(0xFFA1FD3A),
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
                                      color: Color(0xFF2E2D2D),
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
                          Builder(
                            builder: (context) => FFButtonWidget(
                              onPressed: () async {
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
                                          FocusScope.of(dialogContext)
                                              .unfocus();
                                          FocusManager.instance.primaryFocus
                                              ?.unfocus();
                                        },
                                        child: Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.35,
                                          child:
                                              ComponentReleasePayrollMessageDialogueBoxWidget(
                                            companyName: widget!.companyName!,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                              text: 'Release All',
                              icon: Icon(
                                Icons.real_estate_agent,
                                size: 15.0,
                              ),
                              options: FFButtonOptions(
                                height: 40.0,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 0.0, 16.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color: Color(0xFFFC6520),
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
                          Builder(
                            builder: (context) => FFButtonWidget(
                              onPressed: () async {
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
                                          FocusScope.of(dialogContext)
                                              .unfocus();
                                          FocusManager.instance.primaryFocus
                                              ?.unfocus();
                                        },
                                        child: Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.35,
                                          child:
                                              ComponentReleaseExceptOnHoldPayrollMessageDialogueBoxWidget(
                                            companyName: widget!.companyName!,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                              text: 'Release All(Exclude On Hold)',
                              icon: Icon(
                                Icons.real_estate_agent,
                                size: 15.0,
                              ),
                              options: FFButtonOptions(
                                height: 40.0,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 0.0, 16.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color: Color(0xFFFCB020),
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
                          FFButtonWidget(
                            onPressed: () async {
                              await actions.downloadPayrollExcel(
                                context,
                                widget!.corpId!,
                                widget!.companyName!,
                                FFAppState().payrollYear,
                                FFAppState().payrollMonth,
                              );
                            },
                            text: 'Export',
                            icon: Icon(
                              Icons.explicit_sharp,
                              size: 15.0,
                            ),
                            options: FFButtonOptions(
                              height: 40.0,
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 0.0, 16.0, 0.0),
                              iconPadding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 0.0),
                              color: Color(0xFF6BE9F8),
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
                          FFButtonWidget(
                            onPressed: () async {
                              await actions.downloadPayrollExcelRelease(
                                context,
                                widget!.corpId!,
                                widget!.companyName!,
                                FFAppState().payrollYear,
                                FFAppState().payrollMonth,
                              );
                            },
                            text: 'Export(Realeased Only)',
                            icon: Icon(
                              Icons.explicit_sharp,
                              size: 15.0,
                            ),
                            options: FFButtonOptions(
                              height: 40.0,
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 0.0, 16.0, 0.0),
                              iconPadding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 0.0),
                              color: Color(0xFFBC90FC),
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
                          Builder(
                            builder: (context) => FFButtonWidget(
                              onPressed: () async {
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
                                          FocusScope.of(dialogContext)
                                              .unfocus();
                                          FocusManager.instance.primaryFocus
                                              ?.unfocus();
                                        },
                                        child: Container(
                                          height: MediaQuery.sizeOf(context)
                                                  .height *
                                              0.3,
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.47,
                                          child: ComponetPayrollSubBranchWidget(
                                            companyName: widget!.companyName!,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                              text: 'Export(By Sub Branch & Realeased Only)',
                              icon: Icon(
                                Icons.explicit_sharp,
                                size: 15.0,
                              ),
                              options: FFButtonOptions(
                                height: 40.0,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 0.0, 16.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color: Color(0xFF08A0F9),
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
                        ],
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: responsiveVisibility(
                          context: context,
                          tablet: false,
                          tabletLandscape: false,
                          desktop: false,
                        ) ? LinearGradient(
                          colors: [Color(0xFFF8F9FA), Color(0xFFE3F2FD)],
                          stops: [0.0, 1.0],
                          begin: AlignmentDirectional(0.0, -1.0),
                          end: AlignmentDirectional(0, 1.0),
                        ) : null,
                        borderRadius: responsiveVisibility(
                          context: context,
                          tablet: false,
                          tabletLandscape: false,
                          desktop: false,
                        ) ? BorderRadius.circular(12.0) : null,
                      ),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            responsiveVisibility(
                              context: context,
                              tablet: false,
                              tabletLandscape: false,
                              desktop: false,
                            ) ? 12.0 : 20.0,
                            responsiveVisibility(
                              context: context,
                              tablet: false,
                              tabletLandscape: false,
                              desktop: false,
                            ) ? 8.0 : 0.0,
                            responsiveVisibility(
                              context: context,
                              tablet: false,
                              tabletLandscape: false,
                              desktop: false,
                            ) ? 12.0 : 20.0,
                            responsiveVisibility(
                              context: context,
                              tablet: false,
                              tabletLandscape: false,
                              desktop: false,
                            ) ? 8.0 : 0.0),
                        child: TextFormField(
                          controller:
                              _model.textFieldSearchListViewTextController,
                          focusNode: _model.textFieldSearchListViewFocusNode,
                          onChanged: (_) => EasyDebounce.debounce(
                            '_model.textFieldSearchListViewTextController',
                            Duration(milliseconds: 500),
                            () => safeSetState(() {}),
                          ),
                          autofocus: false,
                          textInputAction: TextInputAction.search,
                          obscureText: false,
                          decoration: InputDecoration(
                            hintText: 'Search employees by name...',
                            hintStyle:
                                FlutterFlowTheme.of(context).bodySmall.override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF57636C),
                                      fontSize: responsiveVisibility(
                                        context: context,
                                        tablet: false,
                                        tabletLandscape: false,
                                        desktop: false,
                                      ) ? 13.0 : 14.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontStyle,
                                    ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: responsiveVisibility(
                                  context: context,
                                  tablet: false,
                                  tabletLandscape: false,
                                  desktop: false,
                                ) ? Color(0xFFE0E3E7) : Color(0xFF393838),
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(
                                responsiveVisibility(
                                  context: context,
                                  tablet: false,
                                  tabletLandscape: false,
                                  desktop: false,
                                ) ? 12.0 : 8.0),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0xFF4B39EF),
                                width: responsiveVisibility(
                                  context: context,
                                  tablet: false,
                                  tabletLandscape: false,
                                  desktop: false,
                                ) ? 2.0 : 1.0,
                              ),
                              borderRadius: BorderRadius.circular(
                                responsiveVisibility(
                                  context: context,
                                  tablet: false,
                                  tabletLandscape: false,
                                  desktop: false,
                                ) ? 12.0 : 8.0),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0xFFFF5963),
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0xFFFF5963),
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: EdgeInsetsDirectional.fromSTEB(
                                12.0, 12.0, 12.0, 12.0),
                            prefixIcon: Icon(
                              Icons.search,
                              color: FlutterFlowTheme.of(context).secondaryText,
                              size: 20.0,
                            ),
                            suffixIcon: _model
                                    .textFieldSearchListViewTextController!
                                    .text
                                    .isNotEmpty
                                ? InkWell(
                                    onTap: () async {
                                      _model
                                          .textFieldSearchListViewTextController
                                          ?.clear();
                                      safeSetState(() {});
                                    },
                                    child: Icon(
                                      Icons.clear,
                                      color: Color(0xFF2B2A2A),
                                      size: 22,
                                    ),
                                  )
                                : null,
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF14181B),
                                    fontSize: 14.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                          validator: _model
                              .textFieldSearchListViewTextControllerValidator
                              .asValidator(context),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          responsiveVisibility(
                            context: context,
                            tablet: false,
                            tabletLandscape: false,
                            desktop: false,
                          ) ? 12.0 : 20.0,
                          0.0,
                          responsiveVisibility(
                            context: context,
                            tablet: false,
                            tabletLandscape: false,
                            desktop: false,
                          ) ? 12.0 : 20.0,
                          0.0),
                      child: responsiveVisibility(
                        context: context,
                        tablet: false,
                        tabletLandscape: false,
                        desktop: false,
                      ) ? Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Expanded(
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 4.0, 0.0),
                              child: FFButtonWidget(
                                onPressed: () async {
                                  await actions.downloadAllSalarySlipsPdf(
                                    context,
                                    FFAppState().CorpId,
                                    widget!.companyName!,
                                    FFAppState().payrollYear,
                                    FFAppState().payrollMonth,
                                    'Released',
                                  );
                                },
                                text: 'Print All',
                                icon: Icon(Icons.print, size: 16.0),
                                options: FFButtonOptions(
                                  height: 40.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                  color: Color(0xFF10B981),
                                  textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                    font: GoogleFonts.interTight(fontWeight: FontWeight.w600),
                                    color: Colors.white,
                                    fontSize: 13.0,
                                    letterSpacing: 0.0,
                                  ),
                                  elevation: 0.0,
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                              ),
                            ),
                          ),

                        ],
                      ) : Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Align(
                            alignment: AlignmentDirectional(1.0, 0.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 20.0, 50.0, 0.0),
                              child: FFButtonWidget(
                                onPressed: () async {
                                  await actions.downloadAllSalarySlipsPdf(
                                    context,
                                    FFAppState().CorpId,
                                    widget!.companyName!,
                                    FFAppState().payrollYear,
                                    FFAppState().payrollMonth,
                                    'Released',
                                  );
                                },
                                text: 'Print All Salary Slips',
                                icon: Icon(
                                  Icons.print,
                                  size: 15.0,
                                ),
                                options: FFButtonOptions(
                                  height: 40.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 0.0, 16.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color: Color(0xFF08D48C),
                                  textStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .override(
                                        font: GoogleFonts.interTight(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                        color: Color(0xFF2E2D2D),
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
                          ),
                          Builder(
                            builder: (context) => Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 20.0, 50.0, 0.0),
                              child: FFButtonWidget(
                                onPressed: () async {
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
                                            height: MediaQuery.sizeOf(context)
                                                    .height *
                                                0.9,
                                            width: MediaQuery.sizeOf(context)
                                                    .width *
                                                0.95,
                                            child:
                                                ComponentSalaryReportViewAtAGlanceWidget(
                                              companyNameForSalaryRpt:
                                                  widget!.companyName!,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                                text: 'View Report',
                                options: FFButtonOptions(
                                  height: 40.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 0.0, 16.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color: Color(0xFFB851F9),
                                  textStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .override(
                                        font: GoogleFonts.interTight(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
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
                          ),
                          Align(
                            alignment: AlignmentDirectional(1.0, 0.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 20.0, 50.0, 0.0),
                              child: FFButtonWidget(
                                onPressed: () async {
                                  await actions
                                      .downloadAllMacoCustomSalarySlipsPdf(
                                    context,
                                    FFAppState().CorpId,
                                    widget!.companyName!,
                                    FFAppState().payrollYear,
                                    FFAppState().payrollMonth,
                                    'Released',
                                  );
                                },
                                text: 'Print All Custom Salary Slips',
                                icon: Icon(
                                  Icons.print,
                                  size: 15.0,
                                ),
                                options: FFButtonOptions(
                                  height: 40.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 0.0, 16.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color: Color(0xFF08D48C),
                                  textStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .override(
                                        font: GoogleFonts.interTight(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                        color: Color(0xFF2E2D2D),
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
                          ),
                        ],
                      ),
                    ),
                    Flexible(
                      child: Container(
                        decoration: BoxDecoration(),
                        child: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      24.0, 16.0, 24.0, 0.0),
                                  child: FutureBuilder<ApiCallResponse>(
                                    future: FFAppState()
                                        .queryCachePayrollEmpListView(
                                      requestFn: () => VistoraEmployeeApiGroup
                                          .getEmployeePayrollStatusCall
                                          .call(
                                        corpId: FFAppState().CorpId,
                                        companyName: widget!.companyName,
                                        year: FFAppState().payrollYear,
                                        month: FFAppState().payrollMonth,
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
                                                FlutterFlowTheme.of(context)
                                                    .primary,
                                              ),
                                            ),
                                          ),
                                        );
                                      }
                                      final wrapGetEmployeePayrollStatusResponse =
                                          snapshot.data!;

                                      return Builder(
                                        builder: (context) {
                                          final employeeResponseData =
                                              VistoraEmployeeApiGroup
                                                      .getEmployeePayrollStatusCall
                                                      .data(
                                                        wrapGetEmployeePayrollStatusResponse
                                                            .jsonBody,
                                                      )
                                                      ?.toList() ??
                                                  [];

                                          return Wrap(
                                            spacing: 20.0,
                                            runSpacing: 20.0,
                                            alignment: WrapAlignment.start,
                                            crossAxisAlignment:
                                                WrapCrossAlignment.start,
                                            direction: Axis.horizontal,
                                            runAlignment: WrapAlignment.start,
                                            verticalDirection:
                                                VerticalDirection.down,
                                            clipBehavior: Clip.none,
                                            children: List.generate(
                                                employeeResponseData.length,
                                                (employeeResponseDataIndex) {
                                              final employeeResponseDataItem =
                                                  employeeResponseData[
                                                      employeeResponseDataIndex];
                                              return Visibility(
                                                visible:
                                                    functions.searchFromList(
                                                            _model
                                                                .textFieldSearchListViewTextController
                                                                .text,
                                                            getJsonField(
                                                              employeeResponseDataItem,
                                                              r'''$.employee_full_name''',
                                                            ).toString()) ??
                                                        true,
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 0.0, 0.0, 16.0),
                                                  child: Card(
                                                    clipBehavior: Clip
                                                        .antiAliasWithSaveLayer,
                                                    color: Colors.transparent,
                                                    elevation: responsiveVisibility(
                                                      context: context,
                                                      tablet: false,
                                                      tabletLandscape: false,
                                                      desktop: false,
                                                    ) ? 4.0 : 10.0,
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              responsiveVisibility(
                                                                context: context,
                                                                tablet: false,
                                                                tabletLandscape: false,
                                                                desktop: false,
                                                              ) ? 16.0 : 10.0),
                                                    ),
                                                    child: Container(
                                                      width: responsiveVisibility(
                                                        context: context,
                                                        tablet: false,
                                                        tabletLandscape: false,
                                                        desktop: false,
                                                      ) ? double.infinity : MediaQuery.sizeOf(context).width * 0.4,
                                                      decoration: BoxDecoration(
                                                        boxShadow: [
                                                          BoxShadow(
                                                            blurRadius: responsiveVisibility(
                                                              context: context,
                                                              tablet: false,
                                                              tabletLandscape: false,
                                                              desktop: false,
                                                            ) ? 8.0 : 4.0,
                                                            color: responsiveVisibility(
                                                              context: context,
                                                              tablet: false,
                                                              tabletLandscape: false,
                                                              desktop: false,
                                                            ) ? Color(0x30667EEA) : Color(0xFFFFA857),
                                                            offset: Offset(
                                                              0.0,
                                                              responsiveVisibility(
                                                                context: context,
                                                                tablet: false,
                                                                tabletLandscape: false,
                                                                desktop: false,
                                                              ) ? 4.0 : 2.0,
                                                            ),
                                                          )
                                                        ],
                                                        gradient:
                                                            LinearGradient(
                                                          colors: responsiveVisibility(
                                                            context: context,
                                                            tablet: false,
                                                            tabletLandscape: false,
                                                            desktop: false,
                                                          ) ? [
                                                            Color(0xFFFFFFFF),
                                                            Color(0xFFF8F9FE),
                                                          ] : [
                                                            Color(0xFF8B8B8B),
                                                            Color(0xFFFF8D00)
                                                          ],
                                                          stops: [0.0, 1.0],
                                                          begin:
                                                              AlignmentDirectional(
                                                                  0.0, -1.0),
                                                          end:
                                                              AlignmentDirectional(
                                                                  0.0, 1.0),
                                                        ),
                                                        borderRadius: BorderRadius.circular(
                                                          responsiveVisibility(
                                                            context: context,
                                                            tablet: false,
                                                            tabletLandscape: false,
                                                            desktop: false,
                                                          ) ? 16.0 : 10.0),
                                                        border: responsiveVisibility(
                                                          context: context,
                                                          tablet: false,
                                                          tabletLandscape: false,
                                                          desktop: false,
                                                        ) ? Border.all(
                                                          color: Color(0xFFE8E4F3),
                                                          width: 1.5,
                                                        ) : null,
                                                      ),
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Padding(
                                                            padding: EdgeInsets.all(16.0),
                                                            child: Column(
                                                              mainAxisSize: MainAxisSize.min,
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              children: [
                                                                Row(
                                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                  children: [
                                                                    Expanded(
                                                                      child: Column(
                                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                                        children: [
                                                                          Text(
                                                                            getJsonField(
                                                                              employeeResponseDataItem,
                                                                              r'''$.employee_full_name''',
                                                                            ).toString(),
                                                                            style: FlutterFlowTheme.of(context).titleLarge.override(
                                                                              font: GoogleFonts.interTight(fontWeight: FontWeight.bold),
                                                                              color: Color(0xFF1E293B),
                                                                              fontSize: 18.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.bold,
                                                                            ),
                                                                          ),
                                                                          SizedBox(height: 4.0),
                                                                          Text(
                                                                            getJsonField(
                                                                              employeeResponseDataItem,
                                                                              r'''$.empcode''',
                                                                            ).toString(),
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                              font: GoogleFonts.inter(fontWeight: FontWeight.w600),
                                                                              color: Color(0xFF64748B),
                                                                              fontSize: 13.0,
                                                                              letterSpacing: 0.0,
                                                                            ),
                                                                          ),
                                                                          SizedBox(height: 8.0),
                                                                          Container(
                                                                            padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
                                                                            decoration: BoxDecoration(
                                                                              color: getJsonField(employeeResponseDataItem, r'''$.status''').toString() == 'Released'
                                                                                  ? Color(0xFFD1FAE5)
                                                                                  : getJsonField(employeeResponseDataItem, r'''$.status''').toString() == 'On Hold'
                                                                                      ? Color(0xFFFEF3C7)
                                                                                      : Color(0xFFFEE2E2),
                                                                              borderRadius: BorderRadius.circular(12.0),
                                                                            ),
                                                                            child: Row(
                                                                              mainAxisSize: MainAxisSize.min,
                                                                              children: [
                                                                                Icon(
                                                                                  getJsonField(employeeResponseDataItem, r'''$.status''').toString() == 'Released'
                                                                                      ? Icons.check_circle
                                                                                      : getJsonField(employeeResponseDataItem, r'''$.status''').toString() == 'On Hold'
                                                                                          ? Icons.pending
                                                                                          : Icons.cancel,
                                                                                  color: getJsonField(employeeResponseDataItem, r'''$.status''').toString() == 'Released'
                                                                                      ? Color(0xFF10B981)
                                                                                      : getJsonField(employeeResponseDataItem, r'''$.status''').toString() == 'On Hold'
                                                                                          ? Color(0xFFF59E0B)
                                                                                          : Color(0xFFEF4444),
                                                                                  size: 14.0,
                                                                                ),
                                                                                SizedBox(width: 4.0),
                                                                                Text(
                                                                                  getJsonField(employeeResponseDataItem, r'''$.status''').toString(),
                                                                                  style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                    font: GoogleFonts.inter(fontWeight: FontWeight.w600),
                                                                                    color: getJsonField(employeeResponseDataItem, r'''$.status''').toString() == 'Released'
                                                                                        ? Color(0xFF10B981)
                                                                                        : getJsonField(employeeResponseDataItem, r'''$.status''').toString() == 'On Hold'
                                                                                            ? Color(0xFFF59E0B)
                                                                                            : Color(0xFFEF4444),
                                                                                    fontSize: 11.0,
                                                                                    letterSpacing: 0.0,
                                                                                  ),
                                                                                ),
                                                                              ],
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                    Row(
                                                                      mainAxisSize: MainAxisSize.min,
                                                                      children: [
                                                                        FlutterFlowIconButton(
                                                                          borderRadius: 8.0,
                                                                          buttonSize: 36.0,
                                                                          fillColor: Color(0xFF4B39EF),
                                                                          icon: Icon(
                                                                            Icons.edit,
                                                                            color: Colors.white,
                                                                            size: 18.0,
                                                                          ),
                                                                          onPressed: () async {
                                                                            FFAppState().isUpdateYN = 1;
                                                                            FFAppState().EmpDetailsEmpCode = getJsonField(
                                                                              employeeResponseDataItem,
                                                                              r'''$.empcode''',
                                                                            ).toString();
                                                                            FFAppState().EmployeeDirectoryEmpFullName = getJsonField(
                                                                              employeeResponseDataItem,
                                                                              r'''$.employee_full_name''',
                                                                            ).toString();
                                                                            FFAppState().EmployeeDirectoryCompanyName = widget!.companyName!;
                                                                            FFAppState().grossList = [];
                                                                            FFAppState().allowancesList = [];
                                                                            FFAppState().deductionsList = [];
                                                                            safeSetState(() {});
                                                                            _model.apiResultEmployeeSpecificSalary = await VistoraEmployeeApiGroup.fetchPayrollEmployeeSpecificSalaryCall.call(
                                                                              corpId: widget!.corpId,
                                                                              empCode: getJsonField(
                                                                                employeeResponseDataItem,
                                                                                r'''$.empcode''',
                                                                              ).toString(),
                                                                              year: FFAppState().payrollYear,
                                                                              month: FFAppState().payrollMonth,
                                                                              companyName: widget!.companyName,
                                                                            );

                                                                            if ((_model.apiResultEmployeeSpecificSalary?.succeeded ?? true)) {
                                                                              FFAppState().grossList = VistoraEmployeeApiGroup.fetchPayrollEmployeeSpecificSalaryCall
                                                                                  .gross(
                                                                                    (_model.apiResultEmployeeSpecificSalary?.jsonBody ?? ''),
                                                                                  )!
                                                                                  .toList()
                                                                                  .cast<dynamic>();
                                                                              FFAppState().allowancesList = VistoraEmployeeApiGroup.fetchPayrollEmployeeSpecificSalaryCall
                                                                                  .otherBenefitsAllowances(
                                                                                    (_model.apiResultEmployeeSpecificSalary?.jsonBody ?? ''),
                                                                                  )!
                                                                                  .toList()
                                                                                  .cast<dynamic>();
                                                                              FFAppState().deductionsList = VistoraEmployeeApiGroup.fetchPayrollEmployeeSpecificSalaryCall
                                                                                  .deductions(
                                                                                    (_model.apiResultEmployeeSpecificSalary?.jsonBody ?? ''),
                                                                                  )!
                                                                                  .toList()
                                                                                  .cast<dynamic>();
                                                                              safeSetState(() {});

                                                                              context.pushNamed(
                                                                                PayrollEmployeeSalaryStructureWidget.routeName,
                                                                                queryParameters: {
                                                                                  'monthlyGross': serializeParam(
                                                                                    VistoraEmployeeApiGroup.fetchPayrollEmployeeSpecificSalaryCall
                                                                                        .summarytotalGrossmonthly(
                                                                                          (_model.apiResultEmployeeSpecificSalary?.jsonBody ?? ''),
                                                                                        )
                                                                                        ?.toDouble(),
                                                                                    ParamType.double,
                                                                                  ),
                                                                                  'annualGross': serializeParam(
                                                                                    VistoraEmployeeApiGroup.fetchPayrollEmployeeSpecificSalaryCall
                                                                                        .summarytotalGrossannual(
                                                                                          (_model.apiResultEmployeeSpecificSalary?.jsonBody ?? ''),
                                                                                        )
                                                                                        ?.toDouble(),
                                                                                    ParamType.double,
                                                                                  ),
                                                                                  'monthlyDeductions': serializeParam(
                                                                                    VistoraEmployeeApiGroup.fetchPayrollEmployeeSpecificSalaryCall
                                                                                        .summarytotalDeductionsmonthly(
                                                                                          (_model.apiResultEmployeeSpecificSalary?.jsonBody ?? ''),
                                                                                        )
                                                                                        ?.toDouble(),
                                                                                    ParamType.double,
                                                                                  ),
                                                                                  'annualDeductions': serializeParam(
                                                                                    VistoraEmployeeApiGroup.fetchPayrollEmployeeSpecificSalaryCall
                                                                                        .summarytotalDeductionsannual(
                                                                                          (_model.apiResultEmployeeSpecificSalary?.jsonBody ?? ''),
                                                                                        )
                                                                                        ?.toDouble(),
                                                                                    ParamType.double,
                                                                                  ),
                                                                                  'monthlyAllowances': serializeParam(
                                                                                    VistoraEmployeeApiGroup.fetchPayrollEmployeeSpecificSalaryCall
                                                                                        .summarytotalBenefitsmonthly(
                                                                                          (_model.apiResultEmployeeSpecificSalary?.jsonBody ?? ''),
                                                                                        )
                                                                                        ?.toDouble(),
                                                                                    ParamType.double,
                                                                                  ),
                                                                                  'annualAllowances': serializeParam(
                                                                                    VistoraEmployeeApiGroup.fetchPayrollEmployeeSpecificSalaryCall
                                                                                        .summarytotalBenefitsannual(
                                                                                          (_model.apiResultEmployeeSpecificSalary?.jsonBody ?? ''),
                                                                                        )
                                                                                        ?.toDouble(),
                                                                                    ParamType.double,
                                                                                  ),
                                                                                  'netTakeHomeMonthly': serializeParam(
                                                                                    VistoraEmployeeApiGroup.fetchPayrollEmployeeSpecificSalaryCall
                                                                                        .summarynetSalarymonthly(
                                                                                          (_model.apiResultEmployeeSpecificSalary?.jsonBody ?? ''),
                                                                                        )
                                                                                        ?.toDouble(),
                                                                                    ParamType.double,
                                                                                  ),
                                                                                  'netTakeHomeAnnual': serializeParam(
                                                                                    VistoraEmployeeApiGroup.fetchPayrollEmployeeSpecificSalaryCall
                                                                                        .summarynetSalaryannual(
                                                                                          (_model.apiResultEmployeeSpecificSalary?.jsonBody ?? ''),
                                                                                        )
                                                                                        ?.toDouble(),
                                                                                    ParamType.double,
                                                                                  ),
                                                                                  'status': serializeParam(
                                                                                    VistoraEmployeeApiGroup.fetchPayrollEmployeeSpecificSalaryCall.status(
                                                                                      (_model.apiResultEmployeeSpecificSalary?.jsonBody ?? ''),
                                                                                    ),
                                                                                    ParamType.String,
                                                                                  ),
                                                                                }.withoutNulls,
                                                                                extra: <String, dynamic>{
                                                                                  kTransitionInfoKey: TransitionInfo(
                                                                                    hasTransition: true,
                                                                                    transitionType: PageTransitionType.rightToLeft,
                                                                                    duration: Duration(milliseconds: 3000),
                                                                                  ),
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
                                                                                    alignment: AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                                                    child: GestureDetector(
                                                                                      onTap: () {
                                                                                        FocusScope.of(dialogContext).unfocus();
                                                                                        FocusManager.instance.primaryFocus?.unfocus();
                                                                                      },
                                                                                      child: Container(
                                                                                        width: MediaQuery.sizeOf(context).width * 0.35,
                                                                                        child: ErrorMessageComponentWidget(
                                                                                          errorMessage: 'Not yet initiated',
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  );
                                                                                },
                                                                              );
                                                                            }

                                                                            safeSetState(() {});
                                                                          },
                                                                        ),
                                                                        SizedBox(width: 8.0),
                                                                        FlutterFlowIconButton(
                                                                          borderRadius: 8.0,
                                                                          buttonSize: 36.0,
                                                                          fillColor: Color(0xFF10B981),
                                                                          icon: Icon(
                                                                            Icons.print_rounded,
                                                                            color: Colors.white,
                                                                            size: 18.0,
                                                                          ),
                                                                          onPressed: () async {
                                                                            FFAppState().paySlipUrl = functions.downloadEmployeeSalarySlipPdf(
                                                                                FFAppState().CorpId,
                                                                                getJsonField(
                                                                                  employeeResponseDataItem,
                                                                                  r'''$.empcode''',
                                                                                ).toString(),
                                                                                FFAppState().payrollYear,
                                                                                FFAppState().payrollMonth,
                                                                                widget!.companyName!)!;
                                                                            safeSetState(() {});
                                                                            await launchURL(FFAppState().paySlipUrl);
                                                                          },
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ],
                                                                ),
                                                                SizedBox(height: 16.0),
                                                                Row(
                                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                  children: [
                                                                    Row(
                                                                      children: [
                                                                        Icon(Icons.work_outline, color: Color(0xFF64748B), size: 16.0),
                                                                        SizedBox(width: 6.0),
                                                                        Text(
                                                                          getJsonField(employeeResponseDataItem, r'''$.designation''').toString(),
                                                                          style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                            font: GoogleFonts.inter(),
                                                                            color: Color(0xFF475569),
                                                                            fontSize: 13.0,
                                                                            letterSpacing: 0.0,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                    if (getJsonField(employeeResponseDataItem, r'''$.department''') != null)
                                                                      Row(
                                                                        children: [
                                                                          Icon(Icons.business_outlined, color: Color(0xFF64748B), size: 16.0),
                                                                          SizedBox(width: 6.0),
                                                                          Text(
                                                                            getJsonField(employeeResponseDataItem, r'''$.department''').toString(),
                                                                            style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                              font: GoogleFonts.inter(),
                                                                              color: Color(0xFF475569),
                                                                              fontSize: 13.0,
                                                                              letterSpacing: 0.0,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                  ],
                                                                ),
                                                                SizedBox(height: 8.0),
                                                                if (getJsonField(employeeResponseDataItem, r'''$.mobile_number''') != null)
                                                                  Row(
                                                                    children: [
                                                                      Icon(Icons.phone_outlined, color: Color(0xFF64748B), size: 16.0),
                                                                      SizedBox(width: 6.0),
                                                                      Text(
                                                                        getJsonField(employeeResponseDataItem, r'''$.mobile_number''').toString(),
                                                                        style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                          font: GoogleFonts.inter(),
                                                                          color: Color(0xFF4B39EF),
                                                                          fontSize: 13.0,
                                                                          letterSpacing: 0.0,
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                SizedBox(height: 8.0),
                                                                if (getJsonField(employeeResponseDataItem, r'''$.work_email''') != null)
                                                                  Row(
                                                                    children: [
                                                                      Icon(Icons.email_outlined, color: Color(0xFF64748B), size: 16.0),
                                                                      SizedBox(width: 6.0),
                                                                      Flexible(
                                                                        child: Text(
                                                                          getJsonField(employeeResponseDataItem, r'''$.work_email''').toString(),
                                                                          style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                            font: GoogleFonts.inter(),
                                                                            color: Color(0xFF4B39EF),
                                                                            fontSize: 13.0,
                                                                            letterSpacing: 0.0,
                                                                          ),
                                                                          overflow: TextOverflow.ellipsis,
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }),
                                          );
                                        },
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    if (responsiveVisibility(
                          context: context,
                          phone: false,
                        ))
                      Flexible(
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              20.0, 20.0, 20.0, 20.0),
                          child: Container(
                            width: double.infinity,
                            height: double.infinity,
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
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 16.0, 16.0, 16.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: double.infinity,
                                    height: 50.0,
                                    decoration: BoxDecoration(
                                      color: Color(0xFF4B39EF),
                                      borderRadius: BorderRadius.only(
                                        bottomLeft: Radius.circular(0.0),
                                        bottomRight: Radius.circular(0.0),
                                        topLeft: Radius.circular(8.0),
                                        topRight: Radius.circular(8.0),
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          12.0, 12.0, 12.0, 12.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            width: 80.0,
                                            child: Text(
                                              'EmpCode',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .labelMedium
                                                  .override(
                                                    font: GoogleFonts.inter(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .info,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.bold,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelMedium
                                                            .fontStyle,
                                                  ),
                                            ),
                                          ),
                                          Container(
                                            width: 120.0,
                                            child: Text(
                                              'FullName',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .labelMedium
                                                  .override(
                                                    font: GoogleFonts.inter(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .info,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.bold,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelMedium
                                                            .fontStyle,
                                                  ),
                                            ),
                                          ),
                                          Container(
                                            width: 120.0,
                                            child: Text(
                                              'Designation',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .labelMedium
                                                  .override(
                                                    font: GoogleFonts.inter(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .info,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.bold,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelMedium
                                                            .fontStyle,
                                                  ),
                                            ),
                                          ),
                                          Container(
                                            width: 100.0,
                                            child: Text(
                                              'Department',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .labelMedium
                                                  .override(
                                                    font: GoogleFonts.inter(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .info,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.bold,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelMedium
                                                            .fontStyle,
                                                  ),
                                            ),
                                          ),
                                          Container(
                                            width: 120.0,
                                            child: Text(
                                              'Phone',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .labelMedium
                                                  .override(
                                                    font: GoogleFonts.inter(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .info,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.bold,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelMedium
                                                            .fontStyle,
                                                  ),
                                            ),
                                          ),
                                          Container(
                                            width: 180.0,
                                            child: Text(
                                              'Email',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .labelMedium
                                                  .override(
                                                    font: GoogleFonts.inter(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .info,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.bold,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelMedium
                                                            .fontStyle,
                                                  ),
                                            ),
                                          ),
                                          Container(
                                            width: 100.0,
                                            child: Text(
                                              'Status',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .labelMedium
                                                  .override(
                                                    font: GoogleFonts.inter(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .info,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.bold,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelMedium
                                                            .fontStyle,
                                                  ),
                                            ),
                                          ),
                                          Container(
                                            width: 40.0,
                                            height: 100.0,
                                            decoration: BoxDecoration(),
                                          ),
                                          Container(
                                            width: 40.0,
                                            height: 100.0,
                                            decoration: BoxDecoration(),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Flexible(
                                    child: Container(
                                      decoration: BoxDecoration(),
                                      child: Visibility(
                                        visible:
                                            FFAppState().isGridView == true,
                                        child: FutureBuilder<ApiCallResponse>(
                                          future: FFAppState()
                                              .queryCachePayrollEmpListView(
                                            requestFn: () =>
                                                VistoraEmployeeApiGroup
                                                    .getEmployeePayrollStatusCall
                                                    .call(
                                              corpId: FFAppState().CorpId,
                                              companyName: widget!.companyName,
                                              year: FFAppState().payrollYear,
                                              month: FFAppState().payrollMonth,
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
                                            final listViewGetEmployeePayrollStatusResponse =
                                                snapshot.data!;

                                            return Builder(
                                              builder: (context) {
                                                final payrollEmpListResponseData =
                                                    VistoraEmployeeApiGroup
                                                            .getEmployeePayrollStatusCall
                                                            .data(
                                                              listViewGetEmployeePayrollStatusResponse
                                                                  .jsonBody,
                                                            )
                                                            ?.toList() ??
                                                        [];

                                                return ListView.builder(
                                                  padding: EdgeInsets.zero,
                                                  shrinkWrap: true,
                                                  scrollDirection:
                                                      Axis.vertical,
                                                  itemCount:
                                                      payrollEmpListResponseData
                                                          .length,
                                                  itemBuilder: (context,
                                                      payrollEmpListResponseDataIndex) {
                                                    final payrollEmpListResponseDataItem =
                                                        payrollEmpListResponseData[
                                                            payrollEmpListResponseDataIndex];
                                                    return Visibility(
                                                      visible: functions
                                                              .searchFromList(
                                                                  _model
                                                                      .textFieldSearchListViewTextController
                                                                      .text,
                                                                  getJsonField(
                                                                    payrollEmpListResponseDataItem,
                                                                    r'''$.employee_full_name''',
                                                                  ).toString()) ??
                                                          true,
                                                      child: Material(
                                                        color:
                                                            Colors.transparent,
                                                        elevation: 5.0,
                                                        child: Container(
                                                          width:
                                                              double.infinity,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Color(
                                                                0xFFF8F9FA),
                                                          ),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        12.0,
                                                                        12.0,
                                                                        12.0,
                                                                        12.0),
                                                            child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Container(
                                                                  width: 80.0,
                                                                  child: Text(
                                                                    getJsonField(
                                                                      payrollEmpListResponseDataItem,
                                                                      r'''$.empcode''',
                                                                    ).toString(),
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
                                                                              Color(0xFF14181B),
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
                                                                Container(
                                                                  width: 120.0,
                                                                  child: Text(
                                                                    getJsonField(
                                                                      payrollEmpListResponseDataItem,
                                                                      r'''$.employee_full_name''',
                                                                    ).toString(),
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
                                                                              Color(0xFF14181B),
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
                                                                Container(
                                                                  width: 120.0,
                                                                  child: Text(
                                                                    getJsonField(
                                                                      payrollEmpListResponseDataItem,
                                                                      r'''$.designation''',
                                                                    ).toString(),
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
                                                                              Color(0xFF14181B),
                                                                          fontSize:
                                                                              13.0,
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
                                                                Container(
                                                                  width: 100.0,
                                                                  child: Text(
                                                                    getJsonField(
                                                                      payrollEmpListResponseDataItem,
                                                                      r'''$.department''',
                                                                    ).toString(),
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
                                                                              Color(0xFF14181B),
                                                                          fontSize:
                                                                              13.0,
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
                                                                Container(
                                                                  width: 120.0,
                                                                  child: Text(
                                                                    getJsonField(
                                                                      payrollEmpListResponseDataItem,
                                                                      r'''$.mobile_number''',
                                                                    ).toString(),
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
                                                                              Color(0xFF14181B),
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
                                                                Container(
                                                                  width: 180.0,
                                                                  child: Text(
                                                                    getJsonField(
                                                                      payrollEmpListResponseDataItem,
                                                                      r'''$.work_email''',
                                                                    ).toString(),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodySmall.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                          ),
                                                                          color:
                                                                              Color(0xFF14181B),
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
                                                                Container(
                                                                  width: 100.0,
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            4.0,
                                                                            8.0,
                                                                            4.0,
                                                                            8.0),
                                                                    child:
                                                                        Container(
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: valueOrDefault<
                                                                            Color>(
                                                                          (String var1) {
                                                                            return var1 ==
                                                                                "Not Initiated";
                                                                          }(getJsonField(
                                                                            payrollEmpListResponseDataItem,
                                                                            r'''$.status''',
                                                                          ).toString())
                                                                              ? Color(0xFFF90F0F)
                                                                              : Color(0xFFA5F69A),
                                                                          Color(
                                                                              0xFFFA9E19),
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(12.0),
                                                                      ),
                                                                      child:
                                                                          Padding(
                                                                        padding:
                                                                            EdgeInsets.all(8.0),
                                                                        child:
                                                                            Text(
                                                                          getJsonField(
                                                                            payrollEmpListResponseDataItem,
                                                                            r'''$.status''',
                                                                          ).toString(),
                                                                          textAlign:
                                                                              TextAlign.center,
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .labelSmall
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).info,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                Builder(
                                                                  builder:
                                                                      (context) =>
                                                                          FlutterFlowIconButton(
                                                                    borderRadius:
                                                                        8.0,
                                                                    buttonSize:
                                                                        40.0,
                                                                    fillColor:
                                                                        Color(
                                                                            0xFF33E3C5),
                                                                    icon: Icon(
                                                                      Icons
                                                                          .edit,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .info,
                                                                      size:
                                                                          24.0,
                                                                    ),
                                                                    onPressed:
                                                                        () async {
                                                                      FFAppState()
                                                                          .isUpdateYN = 1;
                                                                      FFAppState()
                                                                              .EmpDetailsEmpCode =
                                                                          getJsonField(
                                                                        payrollEmpListResponseDataItem,
                                                                        r'''$.empcode''',
                                                                      ).toString();
                                                                      FFAppState()
                                                                              .EmployeeDirectoryEmpFullName =
                                                                          getJsonField(
                                                                        payrollEmpListResponseDataItem,
                                                                        r'''$.employee_full_name''',
                                                                      ).toString();
                                                                      FFAppState()
                                                                              .EmployeeDirectoryCompanyName =
                                                                          widget!
                                                                              .companyName!;
                                                                      FFAppState()
                                                                          .grossList = [];
                                                                      FFAppState()
                                                                          .allowancesList = [];
                                                                      FFAppState()
                                                                          .deductionsList = [];
                                                                      safeSetState(
                                                                          () {});
                                                                      _model.apiResultEmployeeSpecificSalaryListView = await VistoraEmployeeApiGroup
                                                                          .fetchPayrollEmployeeSpecificSalaryCall
                                                                          .call(
                                                                        corpId:
                                                                            widget!.corpId,
                                                                        empCode:
                                                                            getJsonField(
                                                                          payrollEmpListResponseDataItem,
                                                                          r'''$.empcode''',
                                                                        ).toString(),
                                                                        year: FFAppState()
                                                                            .payrollYear,
                                                                        month: FFAppState()
                                                                            .payrollMonth,
                                                                        companyName:
                                                                            widget!.companyName,
                                                                      );

                                                                      if ((_model
                                                                              .apiResultEmployeeSpecificSalaryListView
                                                                              ?.succeeded ??
                                                                          true)) {
                                                                        FFAppState().grossList = VistoraEmployeeApiGroup
                                                                            .fetchPayrollEmployeeSpecificSalaryCall
                                                                            .gross(
                                                                              (_model.apiResultEmployeeSpecificSalaryListView?.jsonBody ?? ''),
                                                                            )!
                                                                            .toList()
                                                                            .cast<dynamic>();
                                                                        FFAppState().allowancesList = VistoraEmployeeApiGroup
                                                                            .fetchPayrollEmployeeSpecificSalaryCall
                                                                            .otherBenefitsAllowances(
                                                                              (_model.apiResultEmployeeSpecificSalaryListView?.jsonBody ?? ''),
                                                                            )!
                                                                            .toList()
                                                                            .cast<dynamic>();
                                                                        FFAppState().deductionsList = VistoraEmployeeApiGroup
                                                                            .fetchPayrollEmployeeSpecificSalaryCall
                                                                            .deductions(
                                                                              (_model.apiResultEmployeeSpecificSalaryListView?.jsonBody ?? ''),
                                                                            )!
                                                                            .toList()
                                                                            .cast<dynamic>();
                                                                        safeSetState(
                                                                            () {});

                                                                        context
                                                                            .pushNamed(
                                                                          PayrollEmployeeSalaryStructureWidget
                                                                              .routeName,
                                                                          queryParameters:
                                                                              {
                                                                            'monthlyGross':
                                                                                serializeParam(
                                                                              VistoraEmployeeApiGroup.fetchPayrollEmployeeSpecificSalaryCall
                                                                                  .summarytotalGrossmonthly(
                                                                                    (_model.apiResultEmployeeSpecificSalaryListView?.jsonBody ?? ''),
                                                                                  )
                                                                                  ?.toDouble(),
                                                                              ParamType.double,
                                                                            ),
                                                                            'annualGross':
                                                                                serializeParam(
                                                                              VistoraEmployeeApiGroup.fetchPayrollEmployeeSpecificSalaryCall
                                                                                  .summarytotalGrossannual(
                                                                                    (_model.apiResultEmployeeSpecificSalaryListView?.jsonBody ?? ''),
                                                                                  )
                                                                                  ?.toDouble(),
                                                                              ParamType.double,
                                                                            ),
                                                                            'monthlyDeductions':
                                                                                serializeParam(
                                                                              VistoraEmployeeApiGroup.fetchPayrollEmployeeSpecificSalaryCall
                                                                                  .summarytotalDeductionsmonthly(
                                                                                    (_model.apiResultEmployeeSpecificSalaryListView?.jsonBody ?? ''),
                                                                                  )
                                                                                  ?.toDouble(),
                                                                              ParamType.double,
                                                                            ),
                                                                            'annualDeductions':
                                                                                serializeParam(
                                                                              VistoraEmployeeApiGroup.fetchPayrollEmployeeSpecificSalaryCall
                                                                                  .summarytotalDeductionsannual(
                                                                                    (_model.apiResultEmployeeSpecificSalaryListView?.jsonBody ?? ''),
                                                                                  )
                                                                                  ?.toDouble(),
                                                                              ParamType.double,
                                                                            ),
                                                                            'monthlyAllowances':
                                                                                serializeParam(
                                                                              VistoraEmployeeApiGroup.fetchPayrollEmployeeSpecificSalaryCall
                                                                                  .summarytotalBenefitsmonthly(
                                                                                    (_model.apiResultEmployeeSpecificSalaryListView?.jsonBody ?? ''),
                                                                                  )
                                                                                  ?.toDouble(),
                                                                              ParamType.double,
                                                                            ),
                                                                            'annualAllowances':
                                                                                serializeParam(
                                                                              VistoraEmployeeApiGroup.fetchPayrollEmployeeSpecificSalaryCall
                                                                                  .summarytotalBenefitsannual(
                                                                                    (_model.apiResultEmployeeSpecificSalaryListView?.jsonBody ?? ''),
                                                                                  )
                                                                                  ?.toDouble(),
                                                                              ParamType.double,
                                                                            ),
                                                                            'netTakeHomeMonthly':
                                                                                serializeParam(
                                                                              VistoraEmployeeApiGroup.fetchPayrollEmployeeSpecificSalaryCall
                                                                                  .summarynetSalarymonthly(
                                                                                    (_model.apiResultEmployeeSpecificSalaryListView?.jsonBody ?? ''),
                                                                                  )
                                                                                  ?.toDouble(),
                                                                              ParamType.double,
                                                                            ),
                                                                            'netTakeHomeAnnual':
                                                                                serializeParam(
                                                                              VistoraEmployeeApiGroup.fetchPayrollEmployeeSpecificSalaryCall
                                                                                  .summarynetSalaryannual(
                                                                                    (_model.apiResultEmployeeSpecificSalaryListView?.jsonBody ?? ''),
                                                                                  )
                                                                                  ?.toDouble(),
                                                                              ParamType.double,
                                                                            ),
                                                                            'status':
                                                                                serializeParam(
                                                                              VistoraEmployeeApiGroup.fetchPayrollEmployeeSpecificSalaryCall.status(
                                                                                (_model.apiResultEmployeeSpecificSalaryListView?.jsonBody ?? ''),
                                                                              ),
                                                                              ParamType.String,
                                                                            ),
                                                                          }.withoutNulls,
                                                                          extra: <String,
                                                                              dynamic>{
                                                                            kTransitionInfoKey:
                                                                                TransitionInfo(
                                                                              hasTransition: true,
                                                                              transitionType: PageTransitionType.rightToLeft,
                                                                              duration: Duration(milliseconds: 3000),
                                                                            ),
                                                                          },
                                                                        );
                                                                      } else {
                                                                        await showDialog(
                                                                          context:
                                                                              context,
                                                                          builder:
                                                                              (dialogContext) {
                                                                            return Dialog(
                                                                              elevation: 0,
                                                                              insetPadding: EdgeInsets.zero,
                                                                              backgroundColor: Colors.transparent,
                                                                              alignment: AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                                              child: GestureDetector(
                                                                                onTap: () {
                                                                                  FocusScope.of(dialogContext).unfocus();
                                                                                  FocusManager.instance.primaryFocus?.unfocus();
                                                                                },
                                                                                child: Container(
                                                                                  width: MediaQuery.sizeOf(context).width * 0.35,
                                                                                  child: ErrorMessageComponentWidget(
                                                                                    errorMessage: 'Not yet initiated',
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            );
                                                                          },
                                                                        );
                                                                      }

                                                                      safeSetState(
                                                                          () {});
                                                                    },
                                                                  ),
                                                                ),
                                                                FlutterFlowIconButton(
                                                                  borderRadius:
                                                                      8.0,
                                                                  buttonSize:
                                                                      40.0,
                                                                  fillColor: Color(
                                                                      0xFFF44E12),
                                                                  icon: Icon(
                                                                    Icons.print,
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .info,
                                                                    size: 24.0,
                                                                  ),
                                                                  onPressed:
                                                                      () async {
                                                                    FFAppState().paySlipUrl = functions.downloadEmployeeMacoCustomSalarySlip(
                                                                        FFAppState().CorpId,
                                                                        getJsonField(
                                                                          payrollEmpListResponseDataItem,
                                                                          r'''$.empcode''',
                                                                        ).toString(),
                                                                        FFAppState().payrollYear,
                                                                        FFAppState().payrollMonth,
                                                                        '')!;
                                                                    safeSetState(
                                                                        () {});
                                                                    await launchURL(
                                                                        FFAppState()
                                                                            .paySlipUrl);
                                                                  },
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
                                      ),
                                    ),
                                  ),
                                ].divide(SizedBox(height: 0.0)),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        drawer: Drawer(
          elevation: 16.0,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Container(
                  width: double.infinity,
                  height: 140.0,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF4B39EF), Color(0xFF39D2C0)],
                      stops: [0.0, 1.0],
                      begin: AlignmentDirectional(-1.0, -1.0),
                      end: AlignmentDirectional(1.0, 1.0),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Payroll Menu',
                          style: FlutterFlowTheme.of(context).headlineSmall.override(
                                font: GoogleFonts.interTight(),
                                color: Colors.white,
                                fontSize: 20.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        Text(
                          '${FFAppState().payrollMonth} ${FFAppState().payrollYear}',
                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                font: GoogleFonts.inter(),
                                color: Color(0xFFE0E3E7),
                                fontSize: 14.0,
                                letterSpacing: 0.0,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.zero,
                    children: [
                      ListTile(
                        leading: Icon(
                          Icons.dashboard_rounded,
                          color: Color(0xFF4B39EF),
                          size: 24.0,
                        ),
                        title: Text(
                          'Company Dashboard',
                          style: FlutterFlowTheme.of(context).titleMedium.override(
                                font: GoogleFonts.inter(),
                                color: Color(0xFF14181B),
                                fontSize: 16.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                        tileColor: Colors.white,
                        dense: false,
                        onTap: () async {
                          Navigator.pop(context);
                          context.pushNamed(PayrollCompanyDashboardWidget.routeName);
                        },
                      ),
                      ListTile(
                        leading: Icon(
                          Icons.people_rounded,
                          color: Color(0xFF39D2C0),
                          size: 24.0,
                        ),
                        title: Text(
                          'Employee Directory',
                          style: FlutterFlowTheme.of(context).titleMedium.override(
                                font: GoogleFonts.inter(),
                                color: Color(0xFF14181B),
                                fontSize: 16.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        tileColor: Color(0xFFF1F4F8),
                        dense: false,
                      ),
                      ListTile(
                        leading: Icon(
                          Icons.home_rounded,
                          color: Color(0xFF57636C),
                          size: 24.0,
                        ),
                        title: Text(
                          'Home',
                          style: FlutterFlowTheme.of(context).titleMedium.override(
                                font: GoogleFonts.inter(),
                                color: Color(0xFF14181B),
                                fontSize: 16.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                        tileColor: Colors.white,
                        dense: false,
                        onTap: () async {
                          Navigator.pop(context);
                          context.pushNamed(Home1Widget.routeName);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
