import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/common_components/successful_update_component/successful_update_component_widget.dart';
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
import 'component_leave_policy_model.dart';
export 'component_leave_policy_model.dart';

/// Create a lucrative and colourful Leave Policy component having the
/// following
/// #Heading title “Add Leave Policy”
///  -Policy Name(textfield)
///  -Description(textfield)
///   Leave The (dropdown)
/// #Heading Applicability
/// In this section atfirst there should be a dropdown field that contains
/// options Company, Business Unit, Grade then another dropdown having
/// dropdown of multiselection whose options will depend on previous dropdown
/// selection
/// #Heading Advance Applicability
/// There should be a question I.e “What would you like to set your advance
/// applicability on?”
/// Should have dropdown to choose with options None, Employment Type,
/// Employee Other Status Id, Employee Status, Tenure, Sub Branch, Branch,
/// Region
class ComponentLeavePolicyWidget extends StatefulWidget {
  const ComponentLeavePolicyWidget({
    super.key,
    this.updatepolicyName,
    this.updatedescription,
    this.updateleaveType,
    this.updateapplicabilityType,
    this.updateapplicabilityOn,
    this.updateadvanceApplicabilityType,
    this.updateadvanceApplicabilityOn,
    this.updatefromDays,
    this.updatetoDays,
  });

  final String? updatepolicyName;
  final String? updatedescription;
  final String? updateleaveType;
  final String? updateapplicabilityType;
  final String? updateapplicabilityOn;
  final String? updateadvanceApplicabilityType;
  final String? updateadvanceApplicabilityOn;
  final String? updatefromDays;
  final String? updatetoDays;

  @override
  State<ComponentLeavePolicyWidget> createState() =>
      _ComponentLeavePolicyWidgetState();
}

class _ComponentLeavePolicyWidgetState
    extends State<ComponentLeavePolicyWidget> {
  late ComponentLeavePolicyModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ComponentLeavePolicyModel());

    _model.textFieldLeavePolicyNameTextController ??= TextEditingController(
        text: FFAppState().isUpdateYN == 1 ? widget!.updatepolicyName : '');
    _model.textFieldLeavePolicyNameFocusNode ??= FocusNode();

    _model.textFieldPolicyDescriptionTextController ??= TextEditingController(
        text: FFAppState().isUpdateYN == 1 ? widget!.updatedescription : '');
    _model.textFieldPolicyDescriptionFocusNode ??= FocusNode();

    _model.textFieldUpdateApplicabilityTextController ??= TextEditingController(
        text:
            FFAppState().isUpdateYN == 1 ? widget!.updateapplicabilityOn : '');
    _model.textFieldUpdateApplicabilityFocusNode ??= FocusNode();

    _model.textFieldUpdateAdvanceApplicabilityTextController ??=
        TextEditingController(
            text: FFAppState().isUpdateYN == 1
                ? widget!.updateadvanceApplicabilityOn
                : '');
    _model.textFieldUpdateAdvanceApplicabilityFocusNode ??= FocusNode();

    _model.textFieldFromDaysTextController ??= TextEditingController(
        text: FFAppState().isUpdateYN == 1 ? widget!.updatefromDays : '0');
    _model.textFieldFromDaysFocusNode ??= FocusNode();

    _model.textFieldToDaysTextController ??= TextEditingController(
        text: FFAppState().isUpdateYN == 1 ? widget!.updatetoDays : '0');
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
        color: Colors.transparent,
      ),
      child: Container(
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
        child: Form(
          key: _model.formKey,
          autovalidateMode: AutovalidateMode.disabled,
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(24.0, 24.0, 24.0, 24.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Add Leave Policy',
                    style: FlutterFlowTheme.of(context).headlineMedium.override(
                          font: GoogleFonts.interTight(
                            fontWeight: FlutterFlowTheme.of(context)
                                .headlineMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .headlineMedium
                                .fontStyle,
                          ),
                          color: Color(0xFF4B39EF),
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
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Policy Name',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: Color(0xFF14181B),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                          TextFormField(
                            controller:
                                _model.textFieldLeavePolicyNameTextController,
                            focusNode: _model.textFieldLeavePolicyNameFocusNode,
                            autofocus: false,
                            textInputAction: TextInputAction.next,
                            obscureText: false,
                            decoration: InputDecoration(
                              hintText: 'Enter policy name',
                              hintStyle: FlutterFlowTheme.of(context)
                                  .bodyLarge
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyLarge
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF14181B),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyLarge
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyLarge
                                        .fontStyle,
                                  ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0xFFE0E3E7),
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0xFFE0E3E7),
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0x00000000),
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0x00000000),
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              filled: true,
                              fillColor: Color(0xFFF1F4F8),
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: Color(0xFF14181B),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                            validator: _model
                                .textFieldLeavePolicyNameTextControllerValidator
                                .asValidator(context),
                          ),
                        ].divide(SizedBox(height: 8.0)),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Description',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: Color(0xFF14181B),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                          TextFormField(
                            controller:
                                _model.textFieldPolicyDescriptionTextController,
                            focusNode:
                                _model.textFieldPolicyDescriptionFocusNode,
                            autofocus: false,
                            textInputAction: TextInputAction.done,
                            obscureText: false,
                            decoration: InputDecoration(
                              hintText: 'Enter policy description',
                              hintStyle: FlutterFlowTheme.of(context)
                                  .bodyLarge
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyLarge
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF14181B),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyLarge
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyLarge
                                        .fontStyle,
                                  ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0xFFE0E3E7),
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0xFFE0E3E7),
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0x00000000),
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0x00000000),
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              filled: true,
                              fillColor: Color(0xFFF1F4F8),
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: Color(0xFF14181B),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                            maxLines: 5,
                            minLines: 3,
                            validator: _model
                                .textFieldPolicyDescriptionTextControllerValidator
                                .asValidator(context),
                          ),
                        ].divide(SizedBox(height: 8.0)),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Leave Type',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: Color(0xFF14181B),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                          Container(
                            width: double.infinity,
                            height: 56.0,
                            decoration: BoxDecoration(
                              color: Color(0xFFF1F4F8),
                              borderRadius: BorderRadius.circular(8.0),
                              border: Border.all(
                                color: Color(0xFFE0E3E7),
                                width: 1.0,
                              ),
                            ),
                            child: FutureBuilder<ApiCallResponse>(
                              future:
                                  _model.queryCacheLeaveTypeBasicConfigDropdown(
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
                                final dropDownLeaveTypeFetchLeaveTypeBasicConfigurationByCorpIdResponse =
                                    snapshot.data!;

                                return FlutterFlowDropDown<String>(
                                  multiSelectController: _model
                                          .dropDownLeaveTypeValueController ??=
                                      FormListFieldController<String>(null),
                                  options: VistoraApiGroup
                                              .fetchLeaveTypeBasicConfigurationByCorpIdCall
                                              .status(
                                            dropDownLeaveTypeFetchLeaveTypeBasicConfigurationByCorpIdResponse
                                                .jsonBody,
                                          ) ==
                                          true
                                      ? VistoraApiGroup
                                          .fetchLeaveTypeBasicConfigurationByCorpIdCall
                                          .leaveName(
                                          dropDownLeaveTypeFetchLeaveTypeBasicConfigurationByCorpIdResponse
                                              .jsonBody,
                                        )!
                                      : ['N/A'],
                                  width: 200.0,
                                  height: 40.0,
                                  searchHintTextStyle:
                                      FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF57636C),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                    shadows: [
                                      Shadow(
                                        color: Color(0xFF57636C),
                                        offset: Offset(2.0, 2.0),
                                        blurRadius: 2.0,
                                      )
                                    ],
                                  ),
                                  searchTextStyle: FlutterFlowTheme.of(context)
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
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                  textStyle: FlutterFlowTheme.of(context)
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
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                  hintText: 'Select...',
                                  searchHintText: 'Search...',
                                  searchCursorColor: Color(0xFF131313),
                                  icon: Icon(
                                    Icons.keyboard_arrow_down_rounded,
                                    color: Color(0xFF57636C),
                                    size: 24.0,
                                  ),
                                  fillColor: Colors.white,
                                  elevation: 2.0,
                                  borderColor: Color(0x00CFCECE),
                                  borderWidth: 1.0,
                                  borderRadius: 8.0,
                                  margin: EdgeInsetsDirectional.fromSTEB(
                                      12.0, 0.0, 12.0, 0.0),
                                  hidesUnderline: true,
                                  isOverButton: false,
                                  isSearchable: true,
                                  isMultiSelect: true,
                                  onMultiSelectChanged: (val) async {
                                    safeSetState(() =>
                                        _model.dropDownLeaveTypeValue = val);
                                    FFAppState()
                                            .MultiSelectDropDownLeavePolicyLeaveType =
                                        functions
                                            .getNamesBySelectionFromDropDown(
                                                _model.dropDownLeaveTypeValue
                                                    ?.toList())!;
                                    safeSetState(() {});
                                  },
                                );
                              },
                            ),
                          ),
                        ].divide(SizedBox(height: 8.0)),
                      ),
                    ].divide(SizedBox(height: 16.0)),
                  ),
                  Container(
                    width: double.infinity,
                    height: 2.0,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).tertiary,
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Applicability',
                        style:
                            FlutterFlowTheme.of(context).titleMedium.override(
                                  font: GoogleFonts.interTight(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                  ),
                                  color: Color(0xFF4B39EF),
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Applicability',
                                        style: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF57636C),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    8.0, 0.0, 8.0, 0.0),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  colors: [
                                                    Color(0xFFF2C485),
                                                    Color(0xFFD25939)
                                                  ],
                                                  stops: [0.0, 1.0],
                                                  begin: AlignmentDirectional(
                                                      0.0, -1.0),
                                                  end: AlignmentDirectional(
                                                      0, 1.0),
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(20.0),
                                              ),
                                              child: TextFormField(
                                                controller: _model
                                                    .textFieldUpdateApplicabilityTextController,
                                                focusNode: _model
                                                    .textFieldUpdateApplicabilityFocusNode,
                                                autofocus: false,
                                                readOnly: true,
                                                obscureText: false,
                                                decoration: InputDecoration(
                                                  isDense: true,
                                                  labelStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                  hintText: 'TextField',
                                                  hintStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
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
                                                  fillColor: Color(0xFFF2A665),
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
                                                      color: Color(0xFFF7F8F9),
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
                                                cursorColor: Color(0xFF14181B),
                                                validator: _model
                                                    .textFieldUpdateApplicabilityTextControllerValidator
                                                    .asValidator(context),
                                              ),
                                            ),
                                          ),
                                        ].divide(SizedBox(height: 6.0)),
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
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    iconColor:
                                        FlutterFlowTheme.of(context).info,
                                    color: Color(0xFF39D7EF),
                                    textStyle: FlutterFlowTheme.of(context)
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
                                          color:
                                              FlutterFlowTheme.of(context).info,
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
                                    elevation: 0.0,
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(18.0),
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
                                borderRadius: BorderRadius.circular(8.0),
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
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          5.0, 0.0, 5.0, 0.0),
                                      child: FlutterFlowDropDown<String>(
                                        controller: _model
                                                .dropDownApplicabilityValueController ??=
                                            FormFieldController<String>(
                                          _model.dropDownApplicabilityValue ??=
                                              FFAppState().isUpdateYN == 1
                                                  ? widget!
                                                      .updateapplicabilityType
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
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                _model
                                                    .dropDownApplicabilityValue!,
                                                style: TextStyle(
                                                  color: Color(0xFF14181B),
                                                ),
                                              ),
                                              duration:
                                                  Duration(milliseconds: 4000),
                                              backgroundColor:
                                                  FlutterFlowTheme.of(context)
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
                                              corpId: FFAppState().CorpId,
                                            );

                                            if ((_model.apiResultBusinessUnit
                                                    ?.succeeded ??
                                                true)) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    _model
                                                        .dropDownApplicabilityValue!,
                                                    style: TextStyle(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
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
                                            }
                                          }
                                          if (_model
                                                  .dropDownApplicabilityValue ==
                                              'Company') {
                                            _model.apiResultCompanyName =
                                                await VistoraApiGroup
                                                    .fetchCompanyDetailsByCorpIdCall
                                                    .call(
                                              corpId: FFAppState().CorpId,
                                            );

                                            if ((_model.apiResultCompanyName
                                                    ?.succeeded ??
                                                true)) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    _model
                                                        .dropDownApplicabilityValue!,
                                                    style: TextStyle(
                                                      color: Color(0xFF14181B),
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
                                            }
                                          }
                                          if (_model
                                                  .dropDownApplicabilityValue ==
                                              'Grade') {
                                            _model.apiResultGrade =
                                                await VistoraApiGroup
                                                    .fetchGradeByCorpIdCall
                                                    .call(
                                              corpId: FFAppState().CorpId,
                                            );

                                            if ((_model.apiResultGrade
                                                    ?.succeeded ??
                                                true)) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    _model
                                                        .dropDownApplicabilityValue!,
                                                    style: TextStyle(
                                                      color: Color(0xFF14181B),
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
                                            }
                                          }
                                          if (_model
                                                  .dropDownApplicabilityValue ==
                                              'Level') {
                                            _model.apiResultLevel =
                                                await VistoraApiGroup
                                                    .fetchAllLevelsByCorpIdCall
                                                    .call(
                                              corpId: FFAppState().CorpId,
                                            );

                                            if ((_model.apiResultLevel
                                                    ?.succeeded ??
                                                true)) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    _model
                                                        .dropDownApplicabilityValue!,
                                                    style: TextStyle(
                                                      color: Color(0xFF14181B),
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
                                            }
                                          }
                                          if (_model
                                                  .dropDownApplicabilityValue ==
                                              'Designation') {
                                            _model.apiResultDesignation =
                                                await VistoraApiGroup
                                                    .fetchAllDesignationByCorpIdCall
                                                    .call(
                                              corpId: FFAppState().CorpId,
                                            );

                                            if ((_model.apiResultDesignation
                                                    ?.succeeded ??
                                                true)) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    _model
                                                        .dropDownApplicabilityValue!,
                                                    style: TextStyle(
                                                      color: Color(0xFF14181B),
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
                                            }
                                          }
                                          if (_model
                                                  .dropDownApplicabilityValue ==
                                              'Department') {
                                            _model.apiResultDepartment =
                                                await VistoraApiGroup
                                                    .fetchDepartmentByCoprIdCall
                                                    .call(
                                              corpId: FFAppState().CorpId,
                                            );

                                            if ((_model.apiResultDepartment
                                                    ?.succeeded ??
                                                true)) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    _model
                                                        .dropDownApplicabilityValue!,
                                                    style: TextStyle(
                                                      color: Color(0xFF14181B),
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
                                            }
                                          }
                                          if (_model
                                                  .dropDownApplicabilityValue ==
                                              'Sub Department') {
                                            _model.apiResultSubDepartment =
                                                await VistoraApiGroup
                                                    .fetchSubDepartmentByCorpIdCall
                                                    .call(
                                              corpId: FFAppState().CorpId,
                                            );

                                            if ((_model.apiResultSubDepartment
                                                    ?.succeeded ??
                                                true)) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    _model
                                                        .dropDownApplicabilityValue!,
                                                    style: TextStyle(
                                                      color: Color(0xFF14181B),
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
                                            }
                                          }
                                          if (_model
                                                  .dropDownApplicabilityValue ==
                                              'Employee') {
                                            _model.apiResultEmployee =
                                                await VistoraApiGroup
                                                    .fetchEmployeeDetailsWithEmpCodeByCorpIdCall
                                                    .call(
                                              corpId: FFAppState().CorpId,
                                            );

                                            if ((_model.apiResultEmployee
                                                    ?.succeeded ??
                                                true)) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    _model
                                                        .dropDownApplicabilityValue!,
                                                    style: TextStyle(
                                                      color: Color(0xFF14181B),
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
                                            }
                                          }

                                          safeSetState(() {});
                                        },
                                        width: 200.0,
                                        height: 40.0,
                                        searchHintTextStyle: FlutterFlowTheme
                                                .of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF57636C),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                        searchTextStyle: FlutterFlowTheme.of(
                                                context)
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
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hintText: 'Select AnyOne',
                                        searchHintText: 'Search...',
                                        icon: Icon(
                                          Icons.keyboard_arrow_down_rounded,
                                          color: Color(0xFF57636C),
                                          size: 24.0,
                                        ),
                                        fillColor: Colors.white,
                                        elevation: 2.0,
                                        borderColor: Color(0x00ADABAB),
                                        borderWidth: 0.0,
                                        borderRadius: 8.0,
                                        margin: EdgeInsetsDirectional.fromSTEB(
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
                                color: Color(0xFFF1F4F8),
                                borderRadius: BorderRadius.circular(8.0),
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
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          5.0, 0.0, 5.0, 0.0),
                                      child: FlutterFlowDropDown<String>(
                                        multiSelectController: _model
                                                .dropDownApplicabilityTypesValueController ??=
                                            FormListFieldController<String>(
                                                null),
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
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hintText: 'Select one or more',
                                        icon: Icon(
                                          Icons.keyboard_arrow_down_rounded,
                                          color: Color(0xFF57636C),
                                          size: 24.0,
                                        ),
                                        fillColor: Colors.white,
                                        elevation: 2.0,
                                        borderColor: Color(0x00919090),
                                        borderWidth: 0.0,
                                        borderRadius: 8.0,
                                        margin: EdgeInsetsDirectional.fromSTEB(
                                            12.0, 0.0, 12.0, 0.0),
                                        hidesUnderline: true,
                                        isOverButton: false,
                                        isSearchable: false,
                                        isMultiSelect: true,
                                        onMultiSelectChanged: (val) async {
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
                                                ?.text = FFAppState()
                                                        .isUpdateYN ==
                                                    1
                                                ? widget!.updateapplicabilityOn!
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
                                  ),
                                ],
                              ),
                            ),
                          ].divide(SizedBox(height: 12.0)),
                        ),
                    ].divide(SizedBox(height: 16.0)),
                  ),
                  Container(
                    width: double.infinity,
                    height: 2.0,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondary,
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Advance Applicability (Optional)',
                        style:
                            FlutterFlowTheme.of(context).titleMedium.override(
                                  font: GoogleFonts.interTight(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Advance Applicability',
                                        style: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF57636C),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    8.0, 0.0, 8.0, 0.0),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  colors: [
                                                    Color(0xFFF2C485),
                                                    Color(0xFFD25939)
                                                  ],
                                                  stops: [0.0, 1.0],
                                                  begin: AlignmentDirectional(
                                                      0.0, -1.0),
                                                  end: AlignmentDirectional(
                                                      0, 1.0),
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(20.0),
                                              ),
                                              child: TextFormField(
                                                controller: _model
                                                    .textFieldUpdateAdvanceApplicabilityTextController,
                                                focusNode: _model
                                                    .textFieldUpdateAdvanceApplicabilityFocusNode,
                                                autofocus: false,
                                                readOnly: true,
                                                obscureText: false,
                                                decoration: InputDecoration(
                                                  isDense: true,
                                                  labelStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                  hintText: 'TextField',
                                                  hintStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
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
                                                  fillColor: Color(0xFFF2A665),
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
                                                      color: Color(0xFFF7F8F9),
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
                                                cursorColor: Color(0xFF14181B),
                                                validator: _model
                                                    .textFieldUpdateAdvanceApplicabilityTextControllerValidator
                                                    .asValidator(context),
                                              ),
                                            ),
                                          ),
                                        ].divide(SizedBox(height: 6.0)),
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
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    iconColor:
                                        FlutterFlowTheme.of(context).info,
                                    color: Color(0xFF39D7EF),
                                    textStyle: FlutterFlowTheme.of(context)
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
                                          color:
                                              FlutterFlowTheme.of(context).info,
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
                                    elevation: 0.0,
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(18.0),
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'What would you like to set your advance applicability on?',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF14181B),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                            Container(
                              width: double.infinity,
                              height: 50.0,
                              decoration: BoxDecoration(
                                color: Color(0xFFF1F4F8),
                                borderRadius: BorderRadius.circular(8.0),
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
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          5.0, 0.0, 5.0, 0.0),
                                      child: FlutterFlowDropDown<String>(
                                        controller: _model
                                                .dropDownAdvanceApplicabilityValueController ??=
                                            FormFieldController<String>(
                                          _model.dropDownAdvanceApplicabilityValue ??=
                                              FFAppState().isUpdateYN == 1
                                                  ? widget!
                                                      .updateadvanceApplicabilityType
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
                                              corpId: FFAppState().CorpId,
                                            );

                                            if ((_model.apiResultEmploymentType
                                                    ?.succeeded ??
                                                true)) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    _model
                                                        .dropDownAdvanceApplicabilityValue!,
                                                    style: TextStyle(
                                                      color: Color(0xFF14181B),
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
                                            }
                                          }
                                          if (_model
                                                  .dropDownAdvanceApplicabilityValue ==
                                              'Employment Status') {
                                            _model.apiResultEmploymentStatus =
                                                await VistoraApiGroup
                                                    .allEmploymentStatusCall
                                                    .call(
                                              corpId: FFAppState().CorpId,
                                            );

                                            if ((_model
                                                    .apiResultEmploymentStatus
                                                    ?.succeeded ??
                                                true)) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    _model
                                                        .dropDownAdvanceApplicabilityValue!,
                                                    style: TextStyle(
                                                      color: Color(0xFF14181B),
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
                                            }
                                          }
                                          if (_model
                                                  .dropDownAdvanceApplicabilityValue ==
                                              'Sub Branch') {
                                            _model.apiResultSubBranch =
                                                await VistoraApiGroup
                                                    .allSubBranchCall
                                                    .call(
                                              corpId: FFAppState().CorpId,
                                            );

                                            if ((_model.apiResultSubBranch
                                                    ?.succeeded ??
                                                true)) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    _model
                                                        .dropDownAdvanceApplicabilityValue!,
                                                    style: TextStyle(
                                                      color: Color(0xFF14181B),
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
                                            }
                                          }
                                          if (_model
                                                  .dropDownAdvanceApplicabilityValue ==
                                              'Branch') {
                                            _model.apiResultBranch =
                                                await VistoraApiGroup
                                                    .allBranchCall
                                                    .call(
                                              corpId: FFAppState().CorpId,
                                            );

                                            if ((_model.apiResultBranch
                                                    ?.succeeded ??
                                                true)) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    _model
                                                        .dropDownAdvanceApplicabilityValue!,
                                                    style: TextStyle(
                                                      color: Color(0xFF14181B),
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
                                            }
                                          }
                                          if (_model
                                                  .dropDownAdvanceApplicabilityValue ==
                                              'Region') {
                                            _model.apiResultRegion =
                                                await VistoraApiGroup
                                                    .allRegionCall
                                                    .call(
                                              corpId: FFAppState().CorpId,
                                            );

                                            if ((_model.apiResultRegion
                                                    ?.succeeded ??
                                                true)) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    _model
                                                        .dropDownAdvanceApplicabilityValue!,
                                                    style: TextStyle(
                                                      color: Color(0xFF14181B),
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
                                            }
                                          }

                                          safeSetState(() {});
                                        },
                                        width: 200.0,
                                        height: 40.0,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hintText: 'Select...',
                                        icon: Icon(
                                          Icons.keyboard_arrow_down_rounded,
                                          color: Color(0xFF57636C),
                                          size: 24.0,
                                        ),
                                        fillColor: Colors.white,
                                        elevation: 2.0,
                                        borderColor: Colors.transparent,
                                        borderWidth: 0.0,
                                        borderRadius: 8.0,
                                        margin: EdgeInsetsDirectional.fromSTEB(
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
                                color: Color(0xFFF1F4F8),
                                borderRadius: BorderRadius.circular(8.0),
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
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          5.0, 0.0, 5.0, 0.0),
                                      child: FlutterFlowDropDown<String>(
                                        multiSelectController: _model
                                                .dropDownAdvanceApplicabilityOptionValueController ??=
                                            FormListFieldController<String>(
                                                null),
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
                                              (VistoraApiGroup.allSubBranchCall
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
                                              (VistoraApiGroup.allBranchCall
                                                          .data(
                                                        (_model.apiResultBranch
                                                                ?.jsonBody ??
                                                            ''),
                                                      ) !=
                                                      null &&
                                                  (VistoraApiGroup.allBranchCall
                                                          .data(
                                                    (_model.apiResultBranch
                                                            ?.jsonBody ??
                                                        ''),
                                                  ))!
                                                      .isNotEmpty)) {
                                            return VistoraApiGroup.allBranchCall
                                                .branch(
                                              (_model.apiResultBranch
                                                      ?.jsonBody ??
                                                  ''),
                                            )!;
                                          } else if ((_model
                                                      .dropDownAdvanceApplicabilityValue ==
                                                  'Region') &&
                                              (VistoraApiGroup.allRegionCall
                                                          .data(
                                                        (_model.apiResultRegion
                                                                ?.jsonBody ??
                                                            ''),
                                                      ) !=
                                                      null &&
                                                  (VistoraApiGroup.allRegionCall
                                                          .data(
                                                    (_model.apiResultRegion
                                                            ?.jsonBody ??
                                                        ''),
                                                  ))!
                                                      .isNotEmpty)) {
                                            return VistoraApiGroup.allRegionCall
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
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hintText: 'Select one or more',
                                        icon: Icon(
                                          Icons.keyboard_arrow_down_rounded,
                                          color: Color(0xFF57636C),
                                          size: 24.0,
                                        ),
                                        fillColor: Colors.white,
                                        elevation: 2.0,
                                        borderColor: Colors.transparent,
                                        borderWidth: 0.0,
                                        borderRadius: 8.0,
                                        margin: EdgeInsetsDirectional.fromSTEB(
                                            12.0, 0.0, 12.0, 0.0),
                                        hidesUnderline: true,
                                        isOverButton: false,
                                        isSearchable: false,
                                        isMultiSelect: true,
                                        onMultiSelectChanged: (val) async {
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
                                            _model
                                                .textFieldUpdateAdvanceApplicabilityTextController
                                                ?.text = FFAppState()
                                                        .isUpdateYN ==
                                                    1
                                                ? widget!
                                                    .updateadvanceApplicabilityOn!
                                                : '';
                                          });
                                          safeSetState(() {
                                            _model.textFieldUpdateAdvanceApplicabilityTextController
                                                    ?.text =
                                                FFAppState()
                                                    .AutomationWorkflowAdvanceApplicabilityDropdownMultiselect;
                                          });
                                        },
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (_model.dropDownAdvanceApplicabilityValue ==
                                'Tenure')
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    10.0, 0.0, 10.0, 0.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Text(
                                      'From Days : ',
                                      textAlign: TextAlign.start,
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
                                    Expanded(
                                      child: TextFormField(
                                        controller: _model
                                            .textFieldFromDaysTextController,
                                        focusNode:
                                            _model.textFieldFromDaysFocusNode,
                                        autofocus: false,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          isDense: true,
                                          labelStyle: FlutterFlowTheme.of(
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
                                                color: Color(0xFF57636C),
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                          hintText: '0',
                                          hintStyle: FlutterFlowTheme.of(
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
                                                color: Color(0xFF57636C),
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFFA8A7A7),
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFFA8A7A7),
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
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
                                        keyboardType: const TextInputType
                                            .numberWithOptions(decimal: true),
                                        cursorColor: Color(0xFF14181B),
                                        validator: _model
                                            .textFieldFromDaysTextControllerValidator
                                            .asValidator(context),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          10.0, 0.0, 0.0, 0.0),
                                      child: Text(
                                        'To Days : ',
                                        textAlign: TextAlign.start,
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
                                    ),
                                    Expanded(
                                      child: TextFormField(
                                        controller: _model
                                            .textFieldToDaysTextController,
                                        focusNode:
                                            _model.textFieldToDaysFocusNode,
                                        autofocus: false,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          isDense: true,
                                          labelStyle: FlutterFlowTheme.of(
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
                                                color: Color(0xFF57636C),
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                          hintText: '0',
                                          hintStyle: FlutterFlowTheme.of(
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
                                                color: Color(0xFF57636C),
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFFA8A7A7),
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFFA8A7A7),
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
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
                                        cursorColor:
                                            FlutterFlowTheme.of(context)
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
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      FFButtonWidget(
                        onPressed: () async {
                          Navigator.pop(context);
                        },
                        text: 'Cancel',
                        options: FFButtonOptions(
                          width: 120.0,
                          height: 48.0,
                          padding: EdgeInsets.all(8.0),
                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          color: Color(0xFFF31B1B),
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
                                    color: Color(0xFFF4F4F5),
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
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                      if (FFAppState().isUpdateYN == 0)
                        Builder(
                          builder: (context) => FFButtonWidget(
                            onPressed: () async {
                              _model.apiResultasPuid = await VistoraApiGroup
                                  .generatePublicUidCall
                                  .call();

                              if ((_model.apiResultasPuid?.succeeded ?? true)) {
                                FFAppState().PublicUid = VistoraApiGroup
                                    .generatePublicUidCall
                                    .publicuid(
                                  (_model.apiResultasPuid?.jsonBody ?? ''),
                                )!;
                                safeSetState(() {});
                                if (_model.formKey.currentState == null ||
                                    !_model.formKey.currentState!.validate()) {
                                  return;
                                }
                                if (_model.dropDownLeaveTypeValue == null) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Dropdown field is required',
                                        style: TextStyle(
                                          color: Color(0xFF14181B),
                                        ),
                                      ),
                                      duration: Duration(milliseconds: 4000),
                                      backgroundColor: Color(0xFF39D2C0),
                                    ),
                                  );
                                  return;
                                }
                                if (_model.dropDownApplicabilityValue == null) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Dropdown field is required',
                                        style: TextStyle(
                                          color: Color(0xFF14181B),
                                        ),
                                      ),
                                      duration: Duration(milliseconds: 4000),
                                      backgroundColor: Color(0xFF39D2C0),
                                    ),
                                  );
                                  return;
                                }
                                if (_model.dropDownApplicabilityTypesValue ==
                                    null) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Dropdown field is required',
                                        style: TextStyle(
                                          color: Color(0xFF14181B),
                                        ),
                                      ),
                                      duration: Duration(milliseconds: 4000),
                                      backgroundColor:
                                          FlutterFlowTheme.of(context)
                                              .secondary,
                                    ),
                                  );
                                  return;
                                }
                                _model.apiResultkg7 = await VistoraApiGroup
                                    .addLeavePolicyCall
                                    .call(
                                  corpid: FFAppState().CorpId,
                                  puid: FFAppState().PublicUid,
                                  policyName: _model
                                      .textFieldLeavePolicyNameTextController
                                      .text,
                                  description: _model
                                      .textFieldPolicyDescriptionTextController
                                      .text,
                                  leaveType: FFAppState()
                                      .MultiSelectDropDownLeavePolicyLeaveType,
                                  applicabilityType:
                                      _model.dropDownApplicabilityValue,
                                  applicabilityOn: FFAppState()
                                      .AutomationWorkflowApplicabilityDropdownMultiSelect,
                                  advanceApplicabilityType:
                                      _model.dropDownAdvanceApplicabilityValue,
                                  advanceApplicabilityOn: FFAppState()
                                      .AutomationWorkflowAdvanceApplicabilityDropdownMultiselect,
                                  fromDays: _model
                                      .textFieldFromDaysTextController.text,
                                  toDays:
                                      _model.textFieldToDaysTextController.text,
                                );

                                if ((_model.apiResultkg7?.succeeded ?? true)) {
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
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0)
                                                .resolve(
                                                    Directionality.of(context)),
                                        child: ErrorMessageComponentWidget(),
                                      );
                                    },
                                  );
                                }

                                Navigator.pop(context);
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Some error occurred in generating code',
                                      style: TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                    duration: Duration(milliseconds: 4000),
                                    backgroundColor: Color(0xFFF9560D),
                                  ),
                                );
                              }

                              safeSetState(() {});
                            },
                            text: 'Save Policy',
                            options: FFButtonOptions(
                              width: 160.0,
                              height: 48.0,
                              padding: EdgeInsets.all(8.0),
                              iconPadding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 0.0),
                              color: Color(0xFF5CDC29),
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
                              if (_model.formKey.currentState == null ||
                                  !_model.formKey.currentState!.validate()) {
                                return;
                              }
                              if (_model.dropDownLeaveTypeValue == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Dropdown field is required',
                                      style: TextStyle(
                                        color: Color(0xFF14181B),
                                      ),
                                    ),
                                    duration: Duration(milliseconds: 4000),
                                    backgroundColor: Color(0xFF39D2C0),
                                  ),
                                );
                                return;
                              }
                              if (_model.dropDownApplicabilityValue == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Dropdown field is required',
                                      style: TextStyle(
                                        color: Color(0xFF14181B),
                                      ),
                                    ),
                                    duration: Duration(milliseconds: 4000),
                                    backgroundColor: Color(0xFF39D2C0),
                                  ),
                                );
                                return;
                              }
                              if (_model.dropDownApplicabilityTypesValue ==
                                  null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Dropdown field is required',
                                      style: TextStyle(
                                        color: Color(0xFF14181B),
                                      ),
                                    ),
                                    duration: Duration(milliseconds: 4000),
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).secondary,
                                  ),
                                );
                                return;
                              }
                              _model.apiResults2v = await VistoraApiGroup
                                  .updateLeavePolicyCall
                                  .call(
                                puid: FFAppState().PublicUid,
                                policyName: _model
                                    .textFieldLeavePolicyNameTextController
                                    .text,
                                description: _model
                                    .textFieldPolicyDescriptionTextController
                                    .text,
                                leaveType: FFAppState()
                                    .MultiSelectDropDownLeavePolicyLeaveType,
                                applicabilityType:
                                    _model.dropDownApplicabilityValue,
                                applicabilityOn: _model
                                    .textFieldUpdateApplicabilityTextController
                                    .text,
                                advanceApplicabilityType:
                                    _model.dropDownAdvanceApplicabilityValue,
                                advanceApplicabilityOn: _model
                                    .textFieldUpdateAdvanceApplicabilityTextController
                                    .text,
                                fromDays:
                                    _model.textFieldFromDaysTextController.text,
                                toDays:
                                    _model.textFieldToDaysTextController.text,
                              );

                              if ((_model.apiResults2v?.succeeded ?? true)) {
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
                                      alignment: AlignmentDirectional(0.0, 0.0)
                                          .resolve(Directionality.of(context)),
                                      child: ErrorMessageComponentWidget(),
                                    );
                                  },
                                );
                              }

                              Navigator.pop(context);

                              safeSetState(() {});
                            },
                            text: 'Update Policy',
                            icon: Icon(
                              Icons.update_rounded,
                              size: 15.0,
                            ),
                            options: FFButtonOptions(
                              height: 40.0,
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 0.0, 16.0, 0.0),
                              iconPadding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 0.0),
                              color: Color(0xFFF86921),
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
                ].divide(SizedBox(height: 20.0)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
