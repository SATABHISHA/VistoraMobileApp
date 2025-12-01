import '/backend/api_requests/api_calls.dart';
import '/common_components/successful_deleted_component/successful_deleted_component_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'delete_component_model.dart';
export 'delete_component_model.dart';

/// Create a beautiful alert dialog reusable component buttons having message
/// of delete item.
class DeleteComponentWidget extends StatefulWidget {
  const DeleteComponentWidget({super.key});

  @override
  State<DeleteComponentWidget> createState() => _DeleteComponentWidgetState();
}

class _DeleteComponentWidgetState extends State<DeleteComponentWidget> {
  late DeleteComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DeleteComponentModel());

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
        color: Colors.transparent,
      ),
      child: Container(
        width: 320.0,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          boxShadow: [
            BoxShadow(
              blurRadius: 12.0,
              color: Color(0x33000000),
              offset: Offset(
                0.0,
                4.0,
              ),
              spreadRadius: 0.0,
            )
          ],
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(24.0, 24.0, 24.0, 24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 56.0,
                    height: 56.0,
                    decoration: BoxDecoration(
                      color: Color(0xFFFF5963),
                      borderRadius: BorderRadius.circular(28.0),
                    ),
                    child: Icon(
                      Icons.delete_outline,
                      color: FlutterFlowTheme.of(context).error,
                      size: 28.0,
                    ),
                  ),
                  Text(
                    'Delete Item',
                    textAlign: TextAlign.center,
                    style: FlutterFlowTheme.of(context).headlineSmall.override(
                          font: GoogleFonts.interTight(
                            fontWeight: FlutterFlowTheme.of(context)
                                .headlineSmall
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .headlineSmall
                                .fontStyle,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .headlineSmall
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .headlineSmall
                              .fontStyle,
                        ),
                  ),
                  Text(
                    'Are you sure you want to delete this item? This action cannot be undone.',
                    textAlign: TextAlign.center,
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).secondaryText,
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                  ),
                ].divide(SizedBox(height: 12.0)),
              ),
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  FFButtonWidget(
                    onPressed: () async {
                      FFAppState().isDeleteEmployeeDocument = 0;
                      FFAppState().isDeleteEmployeeProfileAccess = 0;
                      FFAppState().isDeleteEmployeeBlackListYN = 0;
                      FFAppState().isDeleteEmployeeSkillYN = 0;
                      FFAppState().isDeleteEmployeeSkillProficiencyYN = 0;
                      FFAppState().isDeleteJobFunction = 0;
                      FFAppState().isDeleteSocialProfileAccessYN = 0;
                      FFAppState().isDeletePaymentBank = 0;
                      FFAppState().isDeleteCompanyDetails = 0;
                      FFAppState().isDeleteBusinessUnitId = 0;
                      FFAppState().isDeleteDepartment = 0;
                      FFAppState().isDeleteSubDepartmentId = 0;
                      FFAppState().isDeleteDesignation = 0;
                      FFAppState().isDeleteGrade = 0;
                      FFAppState().isDeleteLevel = 0;
                      FFAppState().isDeleteSettingsShiftPolicy = 0;
                      safeSetState(() {});
                      Navigator.pop(context);
                    },
                    text: 'Cancel',
                    options: FFButtonOptions(
                      width: 130.0,
                      height: 44.0,
                      padding: EdgeInsets.all(8.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: FlutterFlowTheme.of(context).secondaryBackground,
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
                            color: FlutterFlowTheme.of(context).secondaryText,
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
                        color: FlutterFlowTheme.of(context).alternate,
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  Builder(
                    builder: (context) => FFButtonWidget(
                      onPressed: () async {
                        await Future.wait([
                          Future(() async {
                            if (FFAppState().isDeleteEmployeeDocument == 1) {
                              _model.apiResult767 = await VistoraApiGroup
                                  .employeeDeleteDocumentCall
                                  .call(
                                corpId: FFAppState().CorpId,
                                id: FFAppState().EmployeeDocumentId,
                              );

                              if ((_model.apiResult767?.succeeded ?? true)) {
                                await showDialog(
                                  context: context,
                                  builder: (dialogContext) {
                                    return Dialog(
                                      elevation: 0,
                                      insetPadding: EdgeInsets.zero,
                                      backgroundColor: Colors.transparent,
                                      alignment: AlignmentDirectional(0.0, 0.0)
                                          .resolve(Directionality.of(context)),
                                      child: SuccessfulDeletedComponentWidget(),
                                    );
                                  },
                                );

                                FFAppState().isDeleteEmployeeDocument = 0;
                                safeSetState(() {});
                              } else {
                                await showDialog(
                                  context: context,
                                  builder: (alertDialogContext) {
                                    return AlertDialog(
                                      title: Text('Error!'),
                                      content:
                                          Text('An Internal Error occurred'),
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
                                FFAppState().isDeleteEmployeeDocument = 0;
                                safeSetState(() {});
                              }
                            }
                          }),
                          Future(() async {
                            if (FFAppState().isDeleteEmployeeBlackListYN == 1) {
                              FFAppState().isDeleteEmployeeBlackListYN = 0;
                              safeSetState(() {});
                            }
                            Navigator.pop(context);
                          }),
                          Future(() async {
                            if (FFAppState().isDeleteEmployeeProfileAccess ==
                                1) {
                              _model.apiResult299 = await VistoraApiGroup
                                  .deleteEmployeeProfileAccessCall
                                  .call(
                                corpId: FFAppState().CorpId,
                                id: FFAppState().profileAccessId,
                              );

                              if ((_model.apiResult299?.succeeded ?? true)) {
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
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.3,
                                        child:
                                            SuccessfulDeletedComponentWidget(),
                                      ),
                                    );
                                  },
                                );
                              } else {
                                await showDialog(
                                  context: context,
                                  builder: (alertDialogContext) {
                                    return AlertDialog(
                                      title: Text('Error!'),
                                      content:
                                          Text('An error has ben occurred.'),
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

                              FFAppState().isDeleteEmployeeProfileAccess = 0;
                              safeSetState(() {});
                            }
                          }),
                          Future(() async {
                            if (FFAppState().isDeleteJobFunction == 1) {
                              _model.apiResult3dr = await VistoraApiGroup
                                  .deleteJobFunctionCall
                                  .call(
                                corpId: FFAppState().CorpId,
                                id: FFAppState().EmployeeJobFunctionId,
                              );

                              if ((_model.apiResult3dr?.succeeded ?? true)) {
                                await showDialog(
                                  context: context,
                                  builder: (dialogContext) {
                                    return Dialog(
                                      elevation: 0,
                                      insetPadding: EdgeInsets.zero,
                                      backgroundColor: Colors.transparent,
                                      alignment: AlignmentDirectional(0.0, 0.0)
                                          .resolve(Directionality.of(context)),
                                      child: SuccessfulDeletedComponentWidget(),
                                    );
                                  },
                                );
                              } else {
                                await showDialog(
                                  context: context,
                                  builder: (alertDialogContext) {
                                    return AlertDialog(
                                      title: Text('Error!'),
                                      content:
                                          Text('An error has been occurred'),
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

                              FFAppState().isDeleteJobFunction = 0;
                              safeSetState(() {});
                            }
                          }),
                          Future(() async {
                            if (FFAppState().isDeleteEmployeeSkillYN == 1) {
                              _model.apiResult9l3 =
                                  await VistoraApiGroup.deleteSkillsCall.call(
                                corpId: FFAppState().CorpId,
                                id: FFAppState().EmployeeSkillId,
                              );

                              if ((_model.apiResult9l3?.succeeded ?? true)) {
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
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.4,
                                        child:
                                            SuccessfulDeletedComponentWidget(),
                                      ),
                                    );
                                  },
                                );
                              } else {
                                await showDialog(
                                  context: context,
                                  builder: (alertDialogContext) {
                                    return AlertDialog(
                                      title: Text('Error!'),
                                      content: Text(
                                          'An Internal error has been occurred! Please contact developer or reach us at our mailid'),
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

                              FFAppState().isDeleteEmployeeSkillYN = 0;
                              safeSetState(() {});
                            }
                          }),
                          Future(() async {
                            if (FFAppState()
                                    .isDeleteEmployeeSkillProficiencyYN ==
                                1) {
                              _model.apiResultkru = await VistoraApiGroup
                                  .deleteSkillProficiencyCall
                                  .call(
                                corpId: FFAppState().CorpId,
                                id: FFAppState().EmployeeSkillProficiencyId,
                              );

                              if ((_model.apiResultkru?.succeeded ?? true)) {
                                await showDialog(
                                  context: context,
                                  builder: (dialogContext) {
                                    return Dialog(
                                      elevation: 0,
                                      insetPadding: EdgeInsets.zero,
                                      backgroundColor: Colors.transparent,
                                      alignment: AlignmentDirectional(0.0, 0.0)
                                          .resolve(Directionality.of(context)),
                                      child: SuccessfulDeletedComponentWidget(),
                                    );
                                  },
                                );
                              } else {
                                await showDialog(
                                  context: context,
                                  builder: (alertDialogContext) {
                                    return AlertDialog(
                                      title: Text('Error!'),
                                      content: Text(VistoraApiGroup
                                          .deleteSkillProficiencyCall
                                          .message(
                                        (_model.apiResultkru?.jsonBody ?? ''),
                                      )!),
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

                              FFAppState().isDeleteEmployeeSkillProficiencyYN =
                                  0;
                              safeSetState(() {});
                            }
                          }),
                          Future(() async {
                            if (FFAppState().isDeleteSocialProfileAccessYN ==
                                1) {
                              _model.apiResultpld = await VistoraApiGroup
                                  .deleteSocialProfileAccessCall
                                  .call(
                                corpId: FFAppState().CorpId,
                                id: FFAppState().socialProfileAccessId,
                              );

                              if ((_model.apiResultpld?.succeeded ?? true)) {
                                await showDialog(
                                  context: context,
                                  builder: (dialogContext) {
                                    return Dialog(
                                      elevation: 0,
                                      insetPadding: EdgeInsets.zero,
                                      backgroundColor: Colors.transparent,
                                      alignment: AlignmentDirectional(0.0, 0.0)
                                          .resolve(Directionality.of(context)),
                                      child: SuccessfulDeletedComponentWidget(),
                                    );
                                  },
                                );
                              } else {
                                await showDialog(
                                  context: context,
                                  builder: (alertDialogContext) {
                                    return AlertDialog(
                                      title: Text('Error!'),
                                      content: Text(
                                          'An Error has been occurred. Please contact developer or reach us at our email.'),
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

                              FFAppState().isDeleteSocialProfileAccessYN = 0;
                              safeSetState(() {});
                            }
                          }),
                          Future(() async {
                            if (FFAppState().isDeletePaymentBank == 1) {
                              _model.apiResultano = await VistoraApiGroup
                                  .deletePaymentBankCall
                                  .call(
                                corpId: FFAppState().CorpId,
                                id: FFAppState().bankId,
                              );

                              if ((_model.apiResultano?.succeeded ?? true)) {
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
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.4,
                                        child:
                                            SuccessfulDeletedComponentWidget(),
                                      ),
                                    );
                                  },
                                );
                              } else {
                                await showDialog(
                                  context: context,
                                  builder: (alertDialogContext) {
                                    return AlertDialog(
                                      title: Text('Error!'),
                                      content: Text(
                                          'An Internal error has been occurred while saving data.'),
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

                              FFAppState().isDeletePaymentBank = 0;
                              safeSetState(() {});
                            }
                          }),
                          Future(() async {
                            if (FFAppState().isDeleteCompanyDetails == 1) {
                              _model.apiResultzga = await VistoraApiGroup
                                  .deleteCompanyDetailsByCompanyIdCall
                                  .call(
                                companyId: FFAppState()
                                    .CompanyDetailsCompanyId
                                    .toString(),
                                corpId: FFAppState().CorpId,
                              );

                              if ((_model.apiResultzga?.succeeded ?? true)) {
                                await showDialog(
                                  context: context,
                                  builder: (dialogContext) {
                                    return Dialog(
                                      elevation: 0,
                                      insetPadding: EdgeInsets.zero,
                                      backgroundColor: Colors.transparent,
                                      alignment: AlignmentDirectional(0.0, 0.0)
                                          .resolve(Directionality.of(context)),
                                      child: SuccessfulDeletedComponentWidget(),
                                    );
                                  },
                                );
                              } else {
                                await showDialog(
                                  context: context,
                                  builder: (alertDialogContext) {
                                    return AlertDialog(
                                      title: Text('Error'),
                                      content: Text(VistoraApiGroup
                                          .deleteCompanyDetailsByCompanyIdCall
                                          .message(
                                        (_model.apiResultzga?.jsonBody ?? ''),
                                      )!),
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

                              FFAppState().isDeleteCompanyDetails = 0;
                              safeSetState(() {});
                            }
                          }),
                          Future(() async {
                            if (FFAppState().isDeleteBusinessUnitId == 1) {
                              _model.apiResultbvm = await VistoraApiGroup
                                  .deleteBusinessUnitByIdCall
                                  .call(
                                businessUnitId: FFAppState().BusinessUnitId,
                              );

                              if ((_model.apiResultbvm?.succeeded ?? true)) {
                                await showDialog(
                                  context: context,
                                  builder: (dialogContext) {
                                    return Dialog(
                                      elevation: 0,
                                      insetPadding: EdgeInsets.zero,
                                      backgroundColor: Colors.transparent,
                                      alignment: AlignmentDirectional(0.0, 0.0)
                                          .resolve(Directionality.of(context)),
                                      child: SuccessfulDeletedComponentWidget(),
                                    );
                                  },
                                );
                              } else {
                                await showDialog(
                                  context: context,
                                  builder: (alertDialogContext) {
                                    return AlertDialog(
                                      title: Text('Error!'),
                                      content: Text(VistoraApiGroup
                                          .deleteBusinessUnitByIdCall
                                          .message(
                                        (_model.apiResultbvm?.jsonBody ?? ''),
                                      )!),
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

                              FFAppState().isDeleteBusinessUnitId = 0;
                              safeSetState(() {});
                            }
                          }),
                          Future(() async {
                            if (FFAppState().isDeleteDepartment == 1) {
                              _model.apiResultpw8 = await VistoraApiGroup
                                  .deleteDepartmentCall
                                  .call(
                                departmentId: FFAppState().DepartmentId,
                              );

                              if ((_model.apiResultpw8?.succeeded ?? true)) {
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
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.4,
                                        child:
                                            SuccessfulDeletedComponentWidget(),
                                      ),
                                    );
                                  },
                                );
                              } else {
                                await showDialog(
                                  context: context,
                                  builder: (alertDialogContext) {
                                    return AlertDialog(
                                      title: Text('Error!'),
                                      content: Text(
                                          'An Internal Error has been occurred'),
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

                              FFAppState().isDeleteDepartment = 0;
                              safeSetState(() {});
                            }
                          }),
                          Future(() async {
                            if (FFAppState().isDeleteSubDepartmentId == 1) {
                              _model.apiResult8pp = await VistoraApiGroup
                                  .deleteSubDepartmentIdCall
                                  .call(
                                corpId: FFAppState().CorpId,
                                subDeptId: FFAppState().SubDepartmentId,
                              );

                              if ((_model.apiResult8pp?.succeeded ?? true)) {
                                await showDialog(
                                  context: context,
                                  builder: (dialogContext) {
                                    return Dialog(
                                      elevation: 0,
                                      insetPadding: EdgeInsets.zero,
                                      backgroundColor: Colors.transparent,
                                      alignment: AlignmentDirectional(0.0, 0.0)
                                          .resolve(Directionality.of(context)),
                                      child: SuccessfulDeletedComponentWidget(),
                                    );
                                  },
                                );
                              } else {
                                await showDialog(
                                  context: context,
                                  builder: (alertDialogContext) {
                                    return AlertDialog(
                                      title: Text('Error!'),
                                      content: Text(
                                          'An Internal error occurred. Please contact us.'),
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

                              FFAppState().isDeleteSubDepartmentId = 0;
                              safeSetState(() {});
                            }
                          }),
                          Future(() async {
                            if (FFAppState().isDeleteDesignation == 1) {
                              _model.apiResultgn1 = await VistoraApiGroup
                                  .deleteDesignationByIdCall
                                  .call(
                                corpId: FFAppState().CorpId,
                                id: FFAppState().DesignationId,
                              );

                              if ((_model.apiResultgn1?.succeeded ?? true)) {
                                await showDialog(
                                  context: context,
                                  builder: (dialogContext) {
                                    return Dialog(
                                      elevation: 0,
                                      insetPadding: EdgeInsets.zero,
                                      backgroundColor: Colors.transparent,
                                      alignment: AlignmentDirectional(0.0, 0.0)
                                          .resolve(Directionality.of(context)),
                                      child: SuccessfulDeletedComponentWidget(),
                                    );
                                  },
                                );
                              } else {
                                await showDialog(
                                  context: context,
                                  builder: (alertDialogContext) {
                                    return AlertDialog(
                                      title: Text('Error!'),
                                      content: Text(VistoraApiGroup
                                          .deleteDesignationByIdCall
                                          .message(
                                        (_model.apiResultgn1?.jsonBody ?? ''),
                                      )!),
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

                              FFAppState().isDeleteDesignation = 0;
                              safeSetState(() {});
                            }
                          }),
                          Future(() async {
                            if (FFAppState().isDeleteGrade == 1) {
                              _model.apiResultsz2 = await VistoraApiGroup
                                  .deleteGradeByIdCall
                                  .call(
                                corpId: FFAppState().CorpId,
                                gradeId: FFAppState().GradeId,
                              );

                              if ((_model.apiResultsz2?.succeeded ?? true)) {
                                await showDialog(
                                  context: context,
                                  builder: (dialogContext) {
                                    return Dialog(
                                      elevation: 0,
                                      insetPadding: EdgeInsets.zero,
                                      backgroundColor: Colors.transparent,
                                      alignment: AlignmentDirectional(0.0, 0.0)
                                          .resolve(Directionality.of(context)),
                                      child: SuccessfulDeletedComponentWidget(),
                                    );
                                  },
                                );
                              } else {
                                await showDialog(
                                  context: context,
                                  builder: (alertDialogContext) {
                                    return AlertDialog(
                                      title: Text('Error!'),
                                      content: Text(
                                          'An Error has been occurred. Please contact us'),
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

                              FFAppState().isDeleteGrade = 0;
                              safeSetState(() {});
                            }
                          }),
                          Future(() async {
                            if (FFAppState().isDeleteLevel == 1) {
                              _model.apiResultsDeletelevel =
                                  await VistoraApiGroup.deleteLevelByCorpIdCall
                                      .call(
                                corpId: FFAppState().CorpId,
                                id: FFAppState().LevelId,
                              );

                              if ((_model.apiResultsDeletelevel?.succeeded ??
                                  true)) {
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
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.4,
                                        child:
                                            SuccessfulDeletedComponentWidget(),
                                      ),
                                    );
                                  },
                                );
                              }
                              FFAppState().isDeleteLevel = 0;
                              safeSetState(() {});
                            }
                          }),
                          Future(() async {
                            if (FFAppState().isDeleteEmploymentType == 1) {
                              _model.apiResultsDeleteEmploymentType =
                                  await VistoraApiGroup.deleteEmploymentTypeCall
                                      .call(
                                corpId: FFAppState().CorpId,
                                id: FFAppState().EmploymentTypeId,
                              );

                              if ((_model.apiResultsDeleteEmploymentType
                                      ?.succeeded ??
                                  true)) {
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
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.4,
                                        child:
                                            SuccessfulDeletedComponentWidget(),
                                      ),
                                    );
                                  },
                                );
                              }
                              FFAppState().isDeleteEmploymentType = 0;
                              safeSetState(() {});
                            }
                          }),
                          Future(() async {
                            if (FFAppState().isDeleteSettingsShiftPolicy == 1) {
                              _model.apiResultsDeleteShiftPolicy =
                                  await VistoraApiGroup.deleteShiftPolicyCall
                                      .call(
                                puid: FFAppState().SettingsShiftPolicyPublicUid,
                              );

                              if ((_model
                                      .apiResultsDeleteShiftPolicy?.succeeded ??
                                  true)) {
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
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.4,
                                        child:
                                            SuccessfulDeletedComponentWidget(),
                                      ),
                                    );
                                  },
                                );
                              }
                              FFAppState().isDeleteSettingsShiftPolicy = 0;
                              safeSetState(() {});
                            }
                          }),
                        ]);
                        Navigator.pop(context);

                        safeSetState(() {});
                      },
                      text: 'Delete',
                      options: FFButtonOptions(
                        width: 130.0,
                        height: 44.0,
                        padding: EdgeInsets.all(8.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: FlutterFlowTheme.of(context).error,
                        textStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                                  font: GoogleFonts.interTight(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context).info,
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
                          color: Colors.transparent,
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                  ),
                ].divide(SizedBox(width: 12.0)),
              ),
            ].divide(SizedBox(height: 20.0)),
          ),
        ),
      ),
    );
  }
}
