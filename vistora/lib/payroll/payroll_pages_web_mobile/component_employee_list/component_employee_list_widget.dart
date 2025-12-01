import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_checkbox_group.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/payroll/components_web_mobile/component_selected_emp_initiate_payroll_message_dialogue_box/component_selected_emp_initiate_payroll_message_dialogue_box_widget.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'component_employee_list_model.dart';
export 'component_employee_list_model.dart';

/// create a colorful and  lucrative Employee(s) List component with dynamic
/// chekboxlist with employeenames also have select all options and search
/// options then one cancel icon and one proceed button to initiate salary
class ComponentEmployeeListWidget extends StatefulWidget {
  const ComponentEmployeeListWidget({
    super.key,
    required this.companyName,
  });

  final String? companyName;

  @override
  State<ComponentEmployeeListWidget> createState() =>
      _ComponentEmployeeListWidgetState();
}

class _ComponentEmployeeListWidgetState
    extends State<ComponentEmployeeListWidget> {
  late ComponentEmployeeListModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ComponentEmployeeListModel());

    _model.textFieldEmployeeSearchTextController ??= TextEditingController();
    _model.textFieldEmployeeSearchFocusNode ??= FocusNode();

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
      child: Padding(
        padding: EdgeInsets.all(responsiveVisibility(
          context: context,
          tablet: false,
          tabletLandscape: false,
          desktop: false,
        ) ? 8.0 : 16.0),
        child: Container(
          width: MediaQuery.sizeOf(context).width * (responsiveVisibility(
            context: context,
            tablet: false,
            tabletLandscape: false,
            desktop: false,
          ) ? 0.95 : 0.6),
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.85,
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
            boxShadow: [
              BoxShadow(
                blurRadius: 12.0,
                color: Color(0x33000000),
                offset: Offset(0.0, 4.0),
                spreadRadius: 0.0,
              )
            ],
            borderRadius: BorderRadius.circular(16.0),
          ),
          child: Padding(
            padding: EdgeInsets.all(responsiveVisibility(
              context: context,
              tablet: false,
              tabletLandscape: false,
              desktop: false,
            ) ? 12.0 : 16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        'Employee Salary Processing',
                        style:
                            FlutterFlowTheme.of(context).headlineMedium.override(
                                  font: GoogleFonts.interTight(
                                    fontWeight: FontWeight.bold,
                                  ),
                                  color: Color(0xFF667EEA),
                                  fontSize: responsiveVisibility(
                                    context: context,
                                    tablet: false,
                                    tabletLandscape: false,
                                    desktop: false,
                                  ) ? 18.0 : 24.0,
                                  letterSpacing: 0.0,
                                ),
                      ),
                    ),
                    FlutterFlowIconButton(
                      borderColor: Colors.transparent,
                      borderRadius: 20.0,
                      buttonSize: 40.0,
                      fillColor: Color(0x33FF5963),
                      icon: Icon(
                        Icons.close_rounded,
                        color: FlutterFlowTheme.of(context).error,
                        size: 20.0,
                      ),
                      onPressed: () async {
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
                SizedBox(height: 12.0),
                TextFormField(
                  controller: _model.textFieldEmployeeSearchTextController,
                  focusNode: _model.textFieldEmployeeSearchFocusNode,
                  onChanged: (_) => EasyDebounce.debounce(
                    '_model.textFieldEmployeeSearchTextController',
                    Duration(milliseconds: 2000),
                    () => safeSetState(() {}),
                  ),
                  autofocus: false,
                  obscureText: false,
                  decoration: InputDecoration(
                    labelText: 'Search employees...',
                    labelStyle: FlutterFlowTheme.of(context)
                        .bodyMedium
                        .override(
                          font: GoogleFonts.inter(),
                          color: Color(0xFF64748B),
                          fontSize: 14.0,
                          letterSpacing: 0.0,
                        ),
                    hintStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(),
                          color: Color(0xFF94A3B8),
                          fontSize: 14.0,
                          letterSpacing: 0.0,
                        ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0xFFE2E8F0),
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0xFF667EEA),
                        width: 2.0,
                      ),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0xFFEF4444),
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0xFFEF4444),
                        width: 2.0,
                      ),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    filled: true,
                    fillColor: Color(0xFFF8FAFC),
                    prefixIcon: Icon(
                      Icons.search,
                      color: Color(0xFF667EEA),
                      size: 20.0,
                    ),
                    suffixIcon: _model.textFieldEmployeeSearchTextController!
                            .text.isNotEmpty
                        ? InkWell(
                            onTap: () async {
                              _model.textFieldEmployeeSearchTextController
                                  ?.clear();
                              safeSetState(() {});
                            },
                            child: Icon(
                              Icons.clear,
                              color: Color(0xFF94A3B8),
                              size: 20,
                            ),
                          )
                        : null,
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.inter(),
                        color: Color(0xFF1E293B),
                        fontSize: 14.0,
                        letterSpacing: 0.0,
                      ),
                  validator: _model
                      .textFieldEmployeeSearchTextControllerValidator
                      .asValidator(context),
                ),
                SizedBox(height: 12.0),
                Flexible(
                  child: FutureBuilder<ApiCallResponse>(
                    future: VistoraEmployeeApiGroup
                        .getEmpFullNameWithEmpCodeForSalaryCall
                        .call(
                      corpId: FFAppState().CorpId,
                      companyName: widget!.companyName,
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
                                Color(0xFF667EEA),
                              ),
                            ),
                          ),
                        );
                      }
                      final columnGetEmpFullNameWithEmpCodeForSalaryResponse =
                          snapshot.data!;

                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Select All Section
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                                stops: [0.0, 1.0],
                                begin: AlignmentDirectional(-1.0, 0.0),
                                end: AlignmentDirectional(1.0, 0),
                              ),
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(12.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Theme(
                                        data: ThemeData(
                                          checkboxTheme: CheckboxThemeData(
                                            visualDensity: VisualDensity.compact,
                                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(4.0),
                                            ),
                                          ),
                                          unselectedWidgetColor: Colors.white,
                                        ),
                                        child: Checkbox(
                                          value: _model.checkboxValue ??= false,
                                          onChanged: (newValue) async {
                                            safeSetState(() => _model
                                                .checkboxValue = newValue!);
                                            if (newValue!) {
                                              safeSetState(() => _model
                                                      .checkboxGroupEmployeeListValueController
                                                      ?.value =
                                                  List.from(functions
                                                      .getFilteredEmployeeOption(
                                                          VistoraEmployeeApiGroup
                                                              .getEmpFullNameWithEmpCodeForSalaryCall
                                                              .data(
                                                                columnGetEmpFullNameWithEmpCodeForSalaryResponse
                                                                    .jsonBody,
                                                              )
                                                              ?.toList(),
                                                          _model
                                                              .textFieldEmployeeSearchTextController
                                                              .text)!));
                                            } else {
                                              safeSetState(() => _model
                                                  .checkboxGroupEmployeeListValueController
                                                  ?.value = []);
                                            }
                                          },
                                          side: BorderSide(
                                            width: 2,
                                            color: Colors.white,
                                          ),
                                          activeColor: Colors.white,
                                          checkColor: Color(0xFF667EEA),
                                        ),
                                      ),
                                      SizedBox(width: 8.0),
                                      Text(
                                        'Select All',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyLarge
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight: FontWeight.w600,
                                              ),
                                              color: Colors.white,
                                              fontSize: responsiveVisibility(
                                                context: context,
                                                tablet: false,
                                                tabletLandscape: false,
                                                desktop: false,
                                              ) ? 14.0 : 16.0,
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20.0),
                                    ),
                                    child: Text(
                                      '${VistoraEmployeeApiGroup.getEmpFullNameWithEmpCodeForSalaryCall.data(
                                            columnGetEmpFullNameWithEmpCodeForSalaryResponse
                                                .jsonBody,
                                          )?.length?.toString()} total',
                                      style: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight: FontWeight.w600,
                                            ),
                                            color: Color(0xFF667EEA),
                                            fontSize: 12.0,
                                            letterSpacing: 0.0,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 12.0),
                          // Employee List
                          if (functions.getFilteredEmployeeOption(
                                      VistoraEmployeeApiGroup
                                          .getEmpFullNameWithEmpCodeForSalaryCall
                                          .data(
                                            columnGetEmpFullNameWithEmpCodeForSalaryResponse
                                                .jsonBody,
                                          )
                                          ?.toList(),
                                      _model
                                          .textFieldEmployeeSearchTextController
                                          .text) !=
                                  null &&
                              (functions.getFilteredEmployeeOption(
                                      VistoraEmployeeApiGroup
                                          .getEmpFullNameWithEmpCodeForSalaryCall
                                          .data(
                                            columnGetEmpFullNameWithEmpCodeForSalaryResponse
                                                .jsonBody,
                                          )
                                          ?.toList(),
                                      _model
                                          .textFieldEmployeeSearchTextController
                                          .text))!
                                  .isNotEmpty)
                            Flexible(
                              child: SingleChildScrollView(
                                child: FlutterFlowCheckboxGroup(
                                  options: functions
                                      .getFilteredEmployeeOption(
                                          VistoraEmployeeApiGroup
                                              .getEmpFullNameWithEmpCodeForSalaryCall
                                              .data(
                                                columnGetEmpFullNameWithEmpCodeForSalaryResponse
                                                    .jsonBody,
                                              )
                                              ?.toList(),
                                          _model
                                              .textFieldEmployeeSearchTextController
                                              .text)!
                                      .toList(),
                                  onChanged: (val) async {
                                    safeSetState(() => _model
                                            .checkboxGroupEmployeeListValues =
                                        val);
                                    FFAppState().selectedValues = _model
                                        .checkboxGroupEmployeeListValues!
                                        .toList()
                                        .cast<String>();
                                    FFAppState()
                                            .selectedFilteredEmpCodesForSalaryProcess =
                                        functions
                                            .getSelectedEmployeeCodes(
                                                getJsonField(
                                                  columnGetEmpFullNameWithEmpCodeForSalaryResponse
                                                      .jsonBody,
                                                  r'''$.data''',
                                                ),
                                                _model
                                                    .checkboxGroupEmployeeListValues
                                                    ?.toList())!
                                            .toList()
                                            .cast<String>();
                                    safeSetState(() {});
                                  },
                                  controller: _model
                                          .checkboxGroupEmployeeListValueController ??=
                                      FormFieldController<List<String>>(
                                    [],
                                  ),
                                  activeColor: Color(0xFF667EEA),
                                  checkColor: Colors.white,
                                  checkboxBorderColor: Color(0xFFCBD5E1),
                                  textStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(),
                                        color: Color(0xFF1E293B),
                                        fontSize: responsiveVisibility(
                                          context: context,
                                          tablet: false,
                                          tabletLandscape: false,
                                          desktop: false,
                                        ) ? 13.0 : 14.0,
                                        letterSpacing: 0.0,
                                      ),
                                  unselectedTextStyle: FlutterFlowTheme.of(
                                          context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(),
                                        color: Color(0xFF64748B),
                                        fontSize: responsiveVisibility(
                                          context: context,
                                          tablet: false,
                                          tabletLandscape: false,
                                          desktop: false,
                                        ) ? 13.0 : 14.0,
                                        letterSpacing: 0.0,
                                      ),
                                  checkboxBorderRadius:
                                      BorderRadius.circular(4.0),
                                  initialized: _model
                                          .checkboxGroupEmployeeListValues !=
                                      null,
                                ),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ),
                SizedBox(height: 12.0),
                Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFFFEF3C7), Color(0xFFFDE68A)],
                        stops: [0.0, 1.0],
                        begin: AlignmentDirectional(0.0, -1.0),
                        end: AlignmentDirectional(0, 1.0),
                      ),
                      borderRadius: BorderRadius.circular(12.0),
                      border: Border.all(
                        color: Color(0xFFF59E0B),
                        width: 2.0,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  valueOrDefault<String>(
                                    '${valueOrDefault<String>(
                                      _model
                                          .checkboxGroupEmployeeListValues?.length
                                          ?.toString(),
                                      '0',
                                    )} Selected',
                                    '0',
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyLarge
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight: FontWeight.bold,
                                        ),
                                        color: Color(0xFFD97706),
                                        fontSize: responsiveVisibility(
                                          context: context,
                                          tablet: false,
                                          tabletLandscape: false,
                                          desktop: false,
                                        ) ? 15.0 : 18.0,
                                        letterSpacing: 0.0,
                                      ),
                                ),
                                Text(
                                  'Ready to process',
                                  style: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .override(
                                        font: GoogleFonts.inter(),
                                        color: Color(0xFF92400E),
                                        fontSize: 12.0,
                                        letterSpacing: 0.0,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          Builder(
                            builder: (context) => FFButtonWidget(
                              onPressed: () async {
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
                                        width: MediaQuery.sizeOf(context).width * (responsiveVisibility(
                                          context: context,
                                          tablet: false,
                                          tabletLandscape: false,
                                          desktop: false,
                                        ) ? 0.9 : 0.4),
                                        child:
                                            ComponentSelectedEmpInitiatePayrollMessageDialogueBoxWidget(
                                          companyName: widget!.companyName!,
                                        ),
                                      ),
                                    );
                                  },
                                );

                                Navigator.pop(context);
                              },
                              text: 'Process',
                              icon: Icon(
                                Icons.play_arrow_rounded,
                                size: 20.0,
                              ),
                              options: FFButtonOptions(
                                height: 44.0,
                                padding: EdgeInsets.symmetric(horizontal: responsiveVisibility(
                                  context: context,
                                  tablet: false,
                                  tabletLandscape: false,
                                  desktop: false,
                                ) ? 16.0 : 24.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color: Color(0xFF10B981),
                                textStyle:
                                    FlutterFlowTheme.of(context).titleSmall.override(
                                          font: GoogleFonts.interTight(
                                            fontWeight: FontWeight.w600,
                                          ),
                                          color: Colors.white,
                                          fontSize: responsiveVisibility(
                                            context: context,
                                            tablet: false,
                                            tabletLandscape: false,
                                            desktop: false,
                                          ) ? 14.0 : 16.0,
                                          letterSpacing: 0.0,
                                        ),
                                elevation: 3.0,
                                borderSide: BorderSide(
                                  color: Colors.transparent,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ].divide(SizedBox(height: 16.0)),
            ),
          ),
        ),
      ),
    );
  }
}
