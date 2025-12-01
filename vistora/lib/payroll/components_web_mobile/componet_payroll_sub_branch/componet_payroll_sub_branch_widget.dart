import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'componet_payroll_sub_branch_model.dart';
export 'componet_payroll_sub_branch_model.dart';

class ComponetPayrollSubBranchWidget extends StatefulWidget {
  const ComponetPayrollSubBranchWidget({
    super.key,
    required this.companyName,
  });

  final String? companyName;

  @override
  State<ComponetPayrollSubBranchWidget> createState() =>
      _ComponetPayrollSubBranchWidgetState();
}

class _ComponetPayrollSubBranchWidgetState
    extends State<ComponetPayrollSubBranchWidget> {
  late ComponetPayrollSubBranchModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ComponetPayrollSubBranchModel());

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
      width: MediaQuery.sizeOf(context).width * (responsiveVisibility(
        context: context,
        tablet: false,
        tabletLandscape: false,
        desktop: false,
      ) ? 0.9 : 0.4),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.4,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: responsiveVisibility(
            context: context,
            tablet: false,
            tabletLandscape: false,
            desktop: false,
          ) ? [Color(0xFFF8F9FA), Color(0xFFFFFFFF)] : [Colors.white, Colors.white],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(0.0, -1.0),
          end: AlignmentDirectional(0, 1.0),
        ),
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: [
          BoxShadow(
            blurRadius: 12.0,
            color: Color(0x33000000),
            offset: Offset(0.0, 4.0),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(responsiveVisibility(
          context: context,
          tablet: false,
          tabletLandscape: false,
          desktop: false,
        ) ? 16.0 : 20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'Export by Sub Branch',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(
                            fontWeight: FontWeight.bold,
                          ),
                          color: Color(0xFF667EEA),
                          fontSize: responsiveVisibility(
                            context: context,
                            tablet: false,
                            tabletLandscape: false,
                            desktop: false,
                          ) ? 18.0 : 20.0,
                          letterSpacing: 0.0,
                        ),
                  ),
                ),
                IconButton(
                  icon: Icon(
                    Icons.close_rounded,
                    color: Color(0xFF94A3B8),
                    size: 24.0,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            SizedBox(height: 20.0),
            Material(
              color: Colors.transparent,
              elevation: 2.0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.0),
                  border: Border.all(
                    color: Color(0xFFE2E8F0),
                    width: 1.0,
                  ),
                ),
                child: FutureBuilder<ApiCallResponse>(
                  future: VistoraApiGroup.allSubBranchCall.call(
                    corpId: FFAppState().CorpId,
                  ),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return Center(
                        child: Padding(
                          padding: EdgeInsets.all(20.0),
                          child: SizedBox(
                            width: 30.0,
                            height: 30.0,
                            child: CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Color(0xFF667EEA),
                              ),
                            ),
                          ),
                        ),
                      );
                    }
                    final dropDownSubBranchAllSubBranchResponse =
                        snapshot.data!;

                    return FlutterFlowDropDown<String>(
                      controller: _model.dropDownSubBranchValueController ??=
                          FormFieldController<String>(null),
                      options: VistoraApiGroup.allSubBranchCall.subbranch(
                        dropDownSubBranchAllSubBranchResponse.jsonBody,
                      )!,
                      onChanged: (val) => safeSetState(
                          () => _model.dropDownSubBranchValue = val),
                      width: double.infinity,
                      height: 50.0,
                      textStyle:
                          FlutterFlowTheme.of(context).bodyMedium.override(
                                font: GoogleFonts.inter(),
                                color: Color(0xFF1E293B),
                                fontSize: 14.0,
                                letterSpacing: 0.0,
                              ),
                      hintText: 'Select Sub Branch...',
                      icon: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: Color(0xFF64748B),
                        size: 24.0,
                      ),
                      fillColor: Color(0xFFF8FAFC),
                      elevation: 2.0,
                      borderColor: Colors.transparent,
                      borderWidth: 0.0,
                      borderRadius: 12.0,
                      margin: EdgeInsetsDirectional.fromSTEB(
                          16.0, 0.0, 16.0, 0.0),
                      hidesUnderline: true,
                      isOverButton: false,
                      isSearchable: false,
                      isMultiSelect: false,
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: 20.0),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                FFButtonWidget(
                  onPressed: () async {
                    Navigator.pop(context);
                  },
                  text: 'Cancel',
                  options: FFButtonOptions(
                    height: 44.0,
                    padding: EdgeInsets.symmetric(horizontal: responsiveVisibility(
                      context: context,
                      tablet: false,
                      tabletLandscape: false,
                      desktop: false,
                    ) ? 16.0 : 20.0),
                    iconPadding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    color: Color(0xFFF1F5F9),
                    textStyle:
                        FlutterFlowTheme.of(context).titleSmall.override(
                              font: GoogleFonts.interTight(
                                fontWeight: FontWeight.w600,
                              ),
                              color: Color(0xFF64748B),
                              fontSize: 14.0,
                              letterSpacing: 0.0,
                            ),
                    elevation: 0.0,
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
                SizedBox(width: 12.0),
                FFButtonWidget(
                  onPressed: () async {
                    await actions.downloadPayrollExcelReleaseBySubBranch(
                      context,
                      FFAppState().CorpId,
                      widget!.companyName!,
                      FFAppState().payrollYear,
                      FFAppState().payrollMonth,
                      _model.dropDownSubBranchValue!,
                    );
                    Navigator.pop(context);
                  },
                  text: 'Export',
                  icon: Icon(
                    Icons.file_download,
                    size: 18.0,
                  ),
                  options: FFButtonOptions(
                    height: 44.0,
                    padding: EdgeInsets.symmetric(horizontal: responsiveVisibility(
                      context: context,
                      tablet: false,
                      tabletLandscape: false,
                      desktop: false,
                    ) ? 16.0 : 20.0),
                    iconPadding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    color: Color(0xFF10B981),
                    textStyle:
                        FlutterFlowTheme.of(context).titleSmall.override(
                              font: GoogleFonts.interTight(
                                fontWeight: FontWeight.w600,
                              ),
                              color: Colors.white,
                              fontSize: 14.0,
                              letterSpacing: 0.0,
                            ),
                    elevation: 3.0,
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
