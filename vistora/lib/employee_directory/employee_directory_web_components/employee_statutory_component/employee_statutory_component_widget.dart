import '/backend/api_requests/api_calls.dart';
import '/common_components/component_update_alert/component_update_alert_widget.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/common_components/successful_update_component/successful_update_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'employee_statutory_component_model.dart';
export 'employee_statutory_component_model.dart';

/// Create a Employee Statutory component having following fields
///
/// 1.
///
/// Select Tax Regime (Label) having two radio buttons Old and New
/// 2. Is employee’s Aadhar and Pan numbers are linked? (Label) having two
/// radio buttons Yes & No
/// 3. CheckBox Provident Fund=> then under Provident Fund section having
/// textfields in a single row I.e PF Number, UAN, Employee PF Contribution
/// Limit and Employer PF contribution Limit
/// 4. Pension label having radio buttons Yes and No
/// 5. CheckBox Employee State Insurance => having textfields in the next line
/// and in a single row the textfields are Employee State Insurance No,
/// Dispensary Name, Employee Sate Insurance Sub Unit Code
/// 6. Checkbox Labour Welfare Fund
/// 7. Checkbox Professional Tax
/// 8. CheckBox Bonus
/// 9. Checkbox Gratuity
/// 10. Label=> Do you want to provision gratuity in CTC? => Radio button Yes
/// and No then at next line textfield Date of Joining
/// 11. CheckBox Voluntary Provident Fund and at next line having radio
/// buttons Amount and Percentage
class EmployeeStatutoryComponentWidget extends StatefulWidget {
  const EmployeeStatutoryComponentWidget({super.key});

  @override
  State<EmployeeStatutoryComponentWidget> createState() =>
      _EmployeeStatutoryComponentWidgetState();
}

class _EmployeeStatutoryComponentWidgetState
    extends State<EmployeeStatutoryComponentWidget> {
  late EmployeeStatutoryComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EmployeeStatutoryComponentModel());

    _model.textFieldPFNumberFocusNode ??= FocusNode();

    _model.textFieldUANFocusNode ??= FocusNode();

    _model.textFieldPensionNumberFocusNode ??= FocusNode();

    _model.textFieldEmployeeStateInsuranceNoFocusNode ??= FocusNode();

    _model.textFieldDispensaryNameFocusNode ??= FocusNode();

    _model.textFieldESISubUnitCodeFocusNode ??= FocusNode();

    _model.textFieldDateOfJoiningFocusNode ??= FocusNode();

    _model.textFieldVPFPercentageFocusNode ??= FocusNode();

    _model.textFieldVoluntaryProvidentFundDatePickerFocusNode ??= FocusNode();

    _model.textFieldVFPAmountFocusNode ??= FocusNode();

    _model.textFieldPanNoFocusNode ??= FocusNode();

    _model.textFieldEmployerContributionAmountFocusNode ??= FocusNode();

    _model.textFieldEmployerContributionPercentFocusNode ??= FocusNode();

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
        padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
        child: FutureBuilder<ApiCallResponse>(
          future: _model.queryCacheCheckStatutoryExistOrNot(
            requestFn: () =>
                VistoraEmployeeApiGroup.checkStatutoryByEmpCodeCorpIdCall.call(
              corpId: FFAppState().CorpId,
              empCode: FFAppState().EmpDetailsEmpCode,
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
            final containerCheckStatutoryByEmpCodeCorpIdResponse =
                snapshot.data!;

            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.0),
                border: Border.all(
                  color: Color(0xFFE0E3E7),
                  width: 1.0,
                ),
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
                child: FutureBuilder<ApiCallResponse>(
                  future: _model.queryCacheFetchEmployeeStatutoryDetails(
                    requestFn: () => VistoraEmployeeApiGroup
                        .fetchEmployeeStatutoryDetailsCall
                        .call(
                      corpId: FFAppState().CorpId,
                      empCode: FFAppState().EmpDetailsEmpCode,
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
                    final columnFetchEmployeeStatutoryDetailsResponse =
                        snapshot.data!;

                    return SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Select Tax Regime',
                                style: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF57636C),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontStyle,
                                    ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      FlutterFlowRadioButton(
                                        options: ['OLD', 'NEW'].toList(),
                                        onChanged: (val) => safeSetState(() {}),
                                        controller: _model
                                                .radioButtonTaxRegimeValueController ??=
                                            FormFieldController<String>(((bool
                                                        var1,
                                                    String? var2,
                                                    String var3) {
                                          return var1 == true && var3 != null
                                              ? var2
                                              : "";
                                        }(
                                                VistoraEmployeeApiGroup
                                                    .checkStatutoryByEmpCodeCorpIdCall
                                                    .status(
                                                  containerCheckStatutoryByEmpCodeCorpIdResponse
                                                      .jsonBody,
                                                )!,
                                                VistoraEmployeeApiGroup
                                                    .fetchEmployeeStatutoryDetailsCall
                                                    .taxRegime(
                                                  columnFetchEmployeeStatutoryDetailsResponse
                                                      .jsonBody,
                                                ),
                                                (VistoraEmployeeApiGroup
                                                                .fetchEmployeeStatutoryDetailsCall
                                                                .data(
                                                              columnFetchEmployeeStatutoryDetailsResponse
                                                                  .jsonBody,
                                                            ) !=
                                                            null &&
                                                        (VistoraEmployeeApiGroup
                                                                .fetchEmployeeStatutoryDetailsCall
                                                                .data(
                                                          columnFetchEmployeeStatutoryDetailsResponse
                                                              .jsonBody,
                                                        ))!
                                                            .isNotEmpty)
                                                    .toString()))!),
                                        optionHeight: 32.0,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        selectedTextStyle: FlutterFlowTheme.of(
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
                                        buttonPosition:
                                            RadioButtonPosition.left,
                                        direction: Axis.horizontal,
                                        radioButtonColor: Color(0xFF4B39EF),
                                        inactiveRadioButtonColor:
                                            Color(0xFF57636C),
                                        toggleable: false,
                                        horizontalAlignment:
                                            WrapAlignment.start,
                                        verticalAlignment:
                                            WrapCrossAlignment.start,
                                      ),
                                    ].divide(SizedBox(width: 8.0)),
                                  ),
                                ].divide(SizedBox(width: 16.0)),
                              ),
                            ].divide(SizedBox(height: 8.0)),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Is employee\'s Aadhar and Pan numbers are linked?',
                                style: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF57636C),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontStyle,
                                    ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  FlutterFlowRadioButton(
                                    options: ['YES', 'NO'].toList(),
                                    onChanged: (val) => safeSetState(() {}),
                                    controller: _model
                                            .radioButtonAdhaarPanLinkedYNValueController ??=
                                        FormFieldController<String>((bool
                                                    var1,
                                                int? var2,
                                                String var3) {
                                      return (var1 == true && var3 != null)
                                          ? (var2 == 1 ? "YES" : "NO")
                                          : "NO";
                                    }(
                                            VistoraEmployeeApiGroup
                                                .checkStatutoryByEmpCodeCorpIdCall
                                                .status(
                                              containerCheckStatutoryByEmpCodeCorpIdResponse
                                                  .jsonBody,
                                            )!,
                                            VistoraEmployeeApiGroup
                                                .fetchEmployeeStatutoryDetailsCall
                                                .adhaarPanLinkedYN(
                                              columnFetchEmployeeStatutoryDetailsResponse
                                                  .jsonBody,
                                            ),
                                            (VistoraEmployeeApiGroup
                                                            .fetchEmployeeStatutoryDetailsCall
                                                            .data(
                                                          columnFetchEmployeeStatutoryDetailsResponse
                                                              .jsonBody,
                                                        ) !=
                                                        null &&
                                                    (VistoraEmployeeApiGroup
                                                            .fetchEmployeeStatutoryDetailsCall
                                                            .data(
                                                      columnFetchEmployeeStatutoryDetailsResponse
                                                          .jsonBody,
                                                    ))!
                                                        .isNotEmpty)
                                                .toString())),
                                    optionHeight: 32.0,
                                    textStyle: FlutterFlowTheme.of(context)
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
                                    selectedTextStyle:
                                        FlutterFlowTheme.of(context)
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
                                    buttonPosition: RadioButtonPosition.left,
                                    direction: Axis.horizontal,
                                    radioButtonColor: Color(0xFF4B39EF),
                                    inactiveRadioButtonColor: Color(0xFF57636C),
                                    toggleable: false,
                                    horizontalAlignment: WrapAlignment.start,
                                    verticalAlignment: WrapCrossAlignment.start,
                                  ),
                                ].divide(SizedBox(width: 16.0)),
                              ),
                            ].divide(SizedBox(height: 8.0)),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Theme(
                                    data: ThemeData(
                                      checkboxTheme: CheckboxThemeData(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.only(
                                            bottomLeft: Radius.circular(0.0),
                                            bottomRight: Radius.circular(0.0),
                                            topLeft: Radius.circular(0.0),
                                            topRight: Radius.circular(0.0),
                                          ),
                                        ),
                                      ),
                                      unselectedWidgetColor: Color(0x4D39D2C0),
                                    ),
                                    child: Checkbox(
                                      value: _model
                                              .checkboxProvidentFundValue ??=
                                          (VistoraEmployeeApiGroup
                                                      .checkStatutoryByEmpCodeCorpIdCall
                                                      .status(
                                                    containerCheckStatutoryByEmpCodeCorpIdResponse
                                                        .jsonBody,
                                                  ) ==
                                                  true) &&
                                              (VistoraEmployeeApiGroup
                                                      .fetchEmployeeStatutoryDetailsCall
                                                      .providentFundYN(
                                                    columnFetchEmployeeStatutoryDetailsResponse
                                                        .jsonBody,
                                                  ) ==
                                                  1),
                                      onChanged: (newValue) async {
                                        safeSetState(() =>
                                            _model.checkboxProvidentFundValue =
                                                newValue!);
                                      },
                                      side: (Color(0x4D39D2C0) != null)
                                          ? BorderSide(
                                              width: 2,
                                              color: Color(0x4D39D2C0)!,
                                            )
                                          : null,
                                      activeColor:
                                          FlutterFlowTheme.of(context).primary,
                                    ),
                                  ),
                                  Text(
                                    'Provident Fund',
                                    style: FlutterFlowTheme.of(context)
                                        .labelLarge
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelLarge
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelLarge
                                                    .fontStyle,
                                          ),
                                          color: Color(0xFF57636C),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelLarge
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelLarge
                                                  .fontStyle,
                                        ),
                                  ),
                                  if (_model.checkboxProvidentFundValue == true)
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.2,
                                              child: TextFormField(
                                                controller: _model
                                                        .textFieldPFNumberTextController ??=
                                                    TextEditingController(
                                                  text: (VistoraEmployeeApiGroup
                                                                      .fetchEmployeeStatutoryDetailsCall
                                                                      .data(
                                                                    columnFetchEmployeeStatutoryDetailsResponse
                                                                        .jsonBody,
                                                                  ) !=
                                                                  null &&
                                                              (VistoraEmployeeApiGroup
                                                                      .fetchEmployeeStatutoryDetailsCall
                                                                      .data(
                                                                columnFetchEmployeeStatutoryDetailsResponse
                                                                    .jsonBody,
                                                              ))!
                                                                  .isNotEmpty) !=
                                                          null
                                                      ? VistoraEmployeeApiGroup
                                                          .fetchEmployeeStatutoryDetailsCall
                                                          .employerPanNumber(
                                                          columnFetchEmployeeStatutoryDetailsResponse
                                                              .jsonBody,
                                                        )
                                                      : '',
                                                ),
                                                focusNode: _model
                                                    .textFieldPFNumberFocusNode,
                                                autofocus: false,
                                                obscureText: false,
                                                decoration: InputDecoration(
                                                  labelText: 'PF Number',
                                                  labelStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                        color:
                                                            Color(0xFF14181B),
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
                                                  hintStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                        color:
                                                            Color(0xFF14181B),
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
                                                  enabledBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0xFFE0E3E7),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0xFFE0E3E7),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  errorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  focusedErrorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  filled: true,
                                                ),
                                                style: FlutterFlowTheme.of(
                                                        context)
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
                                                validator: _model
                                                    .textFieldPFNumberTextControllerValidator
                                                    .asValidator(context),
                                              ),
                                            ),
                                            Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.2,
                                              child: TextFormField(
                                                controller: _model
                                                        .textFieldUANTextController ??=
                                                    TextEditingController(
                                                  text: (VistoraEmployeeApiGroup
                                                                      .fetchEmployeeStatutoryDetailsCall
                                                                      .data(
                                                                    columnFetchEmployeeStatutoryDetailsResponse
                                                                        .jsonBody,
                                                                  ) !=
                                                                  null &&
                                                              (VistoraEmployeeApiGroup
                                                                      .fetchEmployeeStatutoryDetailsCall
                                                                      .data(
                                                                columnFetchEmployeeStatutoryDetailsResponse
                                                                    .jsonBody,
                                                              ))!
                                                                  .isNotEmpty) !=
                                                          null
                                                      ? VistoraEmployeeApiGroup
                                                          .fetchEmployeeStatutoryDetailsCall
                                                          .uan(
                                                          columnFetchEmployeeStatutoryDetailsResponse
                                                              .jsonBody,
                                                        )
                                                      : '',
                                                ),
                                                focusNode: _model
                                                    .textFieldUANFocusNode,
                                                autofocus: false,
                                                obscureText: false,
                                                decoration: InputDecoration(
                                                  labelText: 'UAN',
                                                  labelStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                        color:
                                                            Color(0xFF14181B),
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
                                                  hintStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                        color:
                                                            Color(0xFF14181B),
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
                                                  enabledBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0xFFE0E3E7),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0xFFE0E3E7),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  errorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  focusedErrorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  filled: true,
                                                ),
                                                style: FlutterFlowTheme.of(
                                                        context)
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
                                                validator: _model
                                                    .textFieldUANTextControllerValidator
                                                    .asValidator(context),
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 12.0)),
                                        ),
                                      ].divide(SizedBox(height: 8.0)),
                                    ),
                                ].divide(SizedBox(width: 8.0)),
                              ),
                            ].divide(SizedBox(height: 8.0)),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Theme(
                                    data: ThemeData(
                                      checkboxTheme: CheckboxThemeData(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.only(
                                            bottomLeft: Radius.circular(0.0),
                                            bottomRight: Radius.circular(0.0),
                                            topLeft: Radius.circular(0.0),
                                            topRight: Radius.circular(0.0),
                                          ),
                                        ),
                                      ),
                                      unselectedWidgetColor: Color(0x4D39D2C0),
                                    ),
                                    child: Checkbox(
                                      value: _model
                                              .checkboxPensionNumberValue ??=
                                          (VistoraEmployeeApiGroup
                                                      .checkStatutoryByEmpCodeCorpIdCall
                                                      .status(
                                                    containerCheckStatutoryByEmpCodeCorpIdResponse
                                                        .jsonBody,
                                                  ) ==
                                                  true) &&
                                              (VistoraEmployeeApiGroup
                                                      .fetchEmployeeStatutoryDetailsCall
                                                      .pensionYN(
                                                    columnFetchEmployeeStatutoryDetailsResponse
                                                        .jsonBody,
                                                  ) ==
                                                  1),
                                      onChanged: (newValue) async {
                                        safeSetState(() =>
                                            _model.checkboxPensionNumberValue =
                                                newValue!);
                                      },
                                      side: (Color(0x4D39D2C0) != null)
                                          ? BorderSide(
                                              width: 2,
                                              color: Color(0x4D39D2C0)!,
                                            )
                                          : null,
                                      activeColor: Color(0xFF4B39EF),
                                      checkColor: Colors.white,
                                    ),
                                  ),
                                  Text(
                                    'Pension',
                                    style: FlutterFlowTheme.of(context)
                                        .labelLarge
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelLarge
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelLarge
                                                    .fontStyle,
                                          ),
                                          color: Color(0xFF57636C),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelLarge
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelLarge
                                                  .fontStyle,
                                        ),
                                  ),
                                  if (_model.checkboxPensionNumberValue == true)
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.3,
                                        child: TextFormField(
                                          controller: _model
                                                  .textFieldPensionNumberTextController ??=
                                              TextEditingController(
                                            text: (VistoraEmployeeApiGroup
                                                                .fetchEmployeeStatutoryDetailsCall
                                                                .data(
                                                              columnFetchEmployeeStatutoryDetailsResponse
                                                                  .jsonBody,
                                                            ) !=
                                                            null &&
                                                        (VistoraEmployeeApiGroup
                                                                .fetchEmployeeStatutoryDetailsCall
                                                                .data(
                                                          columnFetchEmployeeStatutoryDetailsResponse
                                                              .jsonBody,
                                                        ))!
                                                            .isNotEmpty) !=
                                                    null
                                                ? VistoraEmployeeApiGroup
                                                    .fetchEmployeeStatutoryDetailsCall
                                                    .pensionNo(
                                                    columnFetchEmployeeStatutoryDetailsResponse
                                                        .jsonBody,
                                                  )
                                                : '',
                                          ),
                                          focusNode: _model
                                              .textFieldPensionNumberFocusNode,
                                          autofocus: false,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            labelText: 'Pension Number',
                                            labelStyle:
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
                                          ),
                                          style: FlutterFlowTheme.of(context)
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
                                                    FlutterFlowTheme.of(context)
                                                        .bodyLarge
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyLarge
                                                        .fontStyle,
                                              ),
                                          validator: _model
                                              .textFieldPensionNumberTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                ].divide(SizedBox(width: 8.0)),
                              ),
                            ].divide(SizedBox(height: 8.0)),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Theme(
                                    data: ThemeData(
                                      checkboxTheme: CheckboxThemeData(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.only(
                                            bottomLeft: Radius.circular(0.0),
                                            bottomRight: Radius.circular(0.0),
                                            topLeft: Radius.circular(0.0),
                                            topRight: Radius.circular(0.0),
                                          ),
                                        ),
                                      ),
                                      unselectedWidgetColor:
                                          FlutterFlowTheme.of(context).accent2,
                                    ),
                                    child: Checkbox(
                                      value: _model
                                              .checkboxEmpStateInsuranceValue ??=
                                          (VistoraEmployeeApiGroup
                                                      .checkStatutoryByEmpCodeCorpIdCall
                                                      .status(
                                                    containerCheckStatutoryByEmpCodeCorpIdResponse
                                                        .jsonBody,
                                                  ) ==
                                                  true) &&
                                              (VistoraEmployeeApiGroup
                                                      .fetchEmployeeStatutoryDetailsCall
                                                      .empStateInsuranceYN(
                                                    columnFetchEmployeeStatutoryDetailsResponse
                                                        .jsonBody,
                                                  ) ==
                                                  1),
                                      onChanged: (newValue) async {
                                        safeSetState(() => _model
                                                .checkboxEmpStateInsuranceValue =
                                            newValue!);
                                      },
                                      side: (FlutterFlowTheme.of(context)
                                                  .accent2 !=
                                              null)
                                          ? BorderSide(
                                              width: 2,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .accent2!,
                                            )
                                          : null,
                                      activeColor:
                                          FlutterFlowTheme.of(context).primary,
                                    ),
                                  ),
                                  Text(
                                    'Employee State Insurance',
                                    style: FlutterFlowTheme.of(context)
                                        .labelLarge
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelLarge
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelLarge
                                                    .fontStyle,
                                          ),
                                          color: Color(0xFF57636C),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelLarge
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelLarge
                                                  .fontStyle,
                                        ),
                                  ),
                                  if (_model.checkboxEmpStateInsuranceValue ==
                                      true)
                                    Flexible(
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Expanded(
                                            child: Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.2,
                                              child: TextFormField(
                                                controller: _model
                                                        .textFieldEmployeeStateInsuranceNoTextController ??=
                                                    TextEditingController(
                                                  text: (VistoraEmployeeApiGroup
                                                                      .fetchEmployeeStatutoryDetailsCall
                                                                      .data(
                                                                    columnFetchEmployeeStatutoryDetailsResponse
                                                                        .jsonBody,
                                                                  ) !=
                                                                  null &&
                                                              (VistoraEmployeeApiGroup
                                                                      .fetchEmployeeStatutoryDetailsCall
                                                                      .data(
                                                                columnFetchEmployeeStatutoryDetailsResponse
                                                                    .jsonBody,
                                                              ))!
                                                                  .isNotEmpty) !=
                                                          null
                                                      ? VistoraEmployeeApiGroup
                                                          .fetchEmployeeStatutoryDetailsCall
                                                          .empStateInsNo(
                                                          columnFetchEmployeeStatutoryDetailsResponse
                                                              .jsonBody,
                                                        )
                                                      : '',
                                                ),
                                                focusNode: _model
                                                    .textFieldEmployeeStateInsuranceNoFocusNode,
                                                autofocus: false,
                                                obscureText: false,
                                                decoration: InputDecoration(
                                                  labelText:
                                                      'Employee State Insurance No',
                                                  labelStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                        color:
                                                            Color(0xFF14181B),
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
                                                  hintStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                        color:
                                                            Color(0xFF14181B),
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
                                                  enabledBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0xFFE0E3E7),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0xFFE0E3E7),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  errorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  focusedErrorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  filled: true,
                                                ),
                                                style: FlutterFlowTheme.of(
                                                        context)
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
                                                validator: _model
                                                    .textFieldEmployeeStateInsuranceNoTextControllerValidator
                                                    .asValidator(context),
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.2,
                                              child: TextFormField(
                                                controller: _model
                                                        .textFieldDispensaryNameTextController ??=
                                                    TextEditingController(
                                                  text: (VistoraEmployeeApiGroup
                                                                      .fetchEmployeeStatutoryDetailsCall
                                                                      .data(
                                                                    columnFetchEmployeeStatutoryDetailsResponse
                                                                        .jsonBody,
                                                                  ) !=
                                                                  null &&
                                                              (VistoraEmployeeApiGroup
                                                                      .fetchEmployeeStatutoryDetailsCall
                                                                      .data(
                                                                columnFetchEmployeeStatutoryDetailsResponse
                                                                    .jsonBody,
                                                              ))!
                                                                  .isNotEmpty) !=
                                                          null
                                                      ? VistoraEmployeeApiGroup
                                                          .fetchEmployeeStatutoryDetailsCall
                                                          .empStateInsDispensaryName(
                                                          columnFetchEmployeeStatutoryDetailsResponse
                                                              .jsonBody,
                                                        )
                                                      : '',
                                                ),
                                                focusNode: _model
                                                    .textFieldDispensaryNameFocusNode,
                                                autofocus: false,
                                                obscureText: false,
                                                decoration: InputDecoration(
                                                  labelText: 'Dispensary Name',
                                                  labelStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                        color:
                                                            Color(0xFF14181B),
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
                                                  hintStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                        color:
                                                            Color(0xFF14181B),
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
                                                  enabledBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0xFFE0E3E7),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0xFFE0E3E7),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  errorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  focusedErrorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  filled: true,
                                                ),
                                                style: FlutterFlowTheme.of(
                                                        context)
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
                                                validator: _model
                                                    .textFieldDispensaryNameTextControllerValidator
                                                    .asValidator(context),
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.2,
                                              child: TextFormField(
                                                controller: _model
                                                        .textFieldESISubUnitCodeTextController ??=
                                                    TextEditingController(
                                                  text: (VistoraEmployeeApiGroup
                                                                      .fetchEmployeeStatutoryDetailsCall
                                                                      .data(
                                                                    columnFetchEmployeeStatutoryDetailsResponse
                                                                        .jsonBody,
                                                                  ) !=
                                                                  null &&
                                                              (VistoraEmployeeApiGroup
                                                                      .fetchEmployeeStatutoryDetailsCall
                                                                      .data(
                                                                columnFetchEmployeeStatutoryDetailsResponse
                                                                    .jsonBody,
                                                              ))!
                                                                  .isNotEmpty) !=
                                                          null
                                                      ? VistoraEmployeeApiGroup
                                                          .fetchEmployeeStatutoryDetailsCall
                                                          .eSISubUnitCode(
                                                          columnFetchEmployeeStatutoryDetailsResponse
                                                              .jsonBody,
                                                        )
                                                      : '',
                                                ),
                                                focusNode: _model
                                                    .textFieldESISubUnitCodeFocusNode,
                                                autofocus: false,
                                                obscureText: false,
                                                decoration: InputDecoration(
                                                  labelText:
                                                      'ESI Sub Unit Code',
                                                  labelStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                        color:
                                                            Color(0xFF14181B),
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
                                                  hintStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                        color:
                                                            Color(0xFF14181B),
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
                                                  enabledBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0xFFE0E3E7),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0xFFE0E3E7),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  errorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  focusedErrorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  filled: true,
                                                ),
                                                style: FlutterFlowTheme.of(
                                                        context)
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
                                                validator: _model
                                                    .textFieldESISubUnitCodeTextControllerValidator
                                                    .asValidator(context),
                                              ),
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 12.0)),
                                      ),
                                    ),
                                ].divide(SizedBox(width: 8.0)),
                              ),
                            ].divide(SizedBox(height: 8.0)),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Theme(
                                data: ThemeData(
                                  checkboxTheme: CheckboxThemeData(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.only(
                                        bottomLeft: Radius.circular(0.0),
                                        bottomRight: Radius.circular(0.0),
                                        topLeft: Radius.circular(0.0),
                                        topRight: Radius.circular(0.0),
                                      ),
                                    ),
                                  ),
                                  unselectedWidgetColor:
                                      FlutterFlowTheme.of(context).accent2,
                                ),
                                child: Checkbox(
                                  value: _model
                                          .checkboxLabourWelfareFundValue ??=
                                      (VistoraEmployeeApiGroup
                                                  .checkStatutoryByEmpCodeCorpIdCall
                                                  .status(
                                                containerCheckStatutoryByEmpCodeCorpIdResponse
                                                    .jsonBody,
                                              ) ==
                                              true) &&
                                          (VistoraEmployeeApiGroup
                                                  .fetchEmployeeStatutoryDetailsCall
                                                  .labourWelfareFundYN(
                                                columnFetchEmployeeStatutoryDetailsResponse
                                                    .jsonBody,
                                              ) ==
                                              1),
                                  onChanged: (newValue) async {
                                    safeSetState(() =>
                                        _model.checkboxLabourWelfareFundValue =
                                            newValue!);
                                  },
                                  side: (FlutterFlowTheme.of(context).accent2 !=
                                          null)
                                      ? BorderSide(
                                          width: 2,
                                          color: FlutterFlowTheme.of(context)
                                              .accent2!,
                                        )
                                      : null,
                                  activeColor:
                                      FlutterFlowTheme.of(context).primary,
                                ),
                              ),
                              Text(
                                'Labour Welfare Fund',
                                style: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF57636C),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontStyle,
                                    ),
                              ),
                            ].divide(SizedBox(width: 8.0)),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Theme(
                                data: ThemeData(
                                  checkboxTheme: CheckboxThemeData(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.only(
                                        bottomLeft: Radius.circular(0.0),
                                        bottomRight: Radius.circular(0.0),
                                        topLeft: Radius.circular(0.0),
                                        topRight: Radius.circular(0.0),
                                      ),
                                    ),
                                  ),
                                  unselectedWidgetColor:
                                      FlutterFlowTheme.of(context).accent2,
                                ),
                                child: Checkbox(
                                  value: _model.checkboxProfessionalTaxValue ??=
                                      (VistoraEmployeeApiGroup
                                                  .checkStatutoryByEmpCodeCorpIdCall
                                                  .status(
                                                containerCheckStatutoryByEmpCodeCorpIdResponse
                                                    .jsonBody,
                                              ) ==
                                              true) &&
                                          (VistoraEmployeeApiGroup
                                                  .fetchEmployeeStatutoryDetailsCall
                                                  .ptyn(
                                                columnFetchEmployeeStatutoryDetailsResponse
                                                    .jsonBody,
                                              ) ==
                                              1),
                                  onChanged: (newValue) async {
                                    safeSetState(() =>
                                        _model.checkboxProfessionalTaxValue =
                                            newValue!);
                                  },
                                  side: (FlutterFlowTheme.of(context).accent2 !=
                                          null)
                                      ? BorderSide(
                                          width: 2,
                                          color: FlutterFlowTheme.of(context)
                                              .accent2!,
                                        )
                                      : null,
                                  activeColor:
                                      FlutterFlowTheme.of(context).primary,
                                ),
                              ),
                              Text(
                                'Professional Tax',
                                style: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF57636C),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontStyle,
                                    ),
                              ),
                            ].divide(SizedBox(width: 8.0)),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Theme(
                                data: ThemeData(
                                  checkboxTheme: CheckboxThemeData(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.only(
                                        bottomLeft: Radius.circular(0.0),
                                        bottomRight: Radius.circular(0.0),
                                        topLeft: Radius.circular(0.0),
                                        topRight: Radius.circular(0.0),
                                      ),
                                    ),
                                  ),
                                  unselectedWidgetColor:
                                      FlutterFlowTheme.of(context).accent2,
                                ),
                                child: Checkbox(
                                  value: _model
                                      .checkboxBonusValue ??= (VistoraEmployeeApiGroup
                                              .checkStatutoryByEmpCodeCorpIdCall
                                              .status(
                                            containerCheckStatutoryByEmpCodeCorpIdResponse
                                                .jsonBody,
                                          ) ==
                                          true) &&
                                      (VistoraEmployeeApiGroup
                                              .fetchEmployeeStatutoryDetailsCall
                                              .bonusYN(
                                            columnFetchEmployeeStatutoryDetailsResponse
                                                .jsonBody,
                                          ) ==
                                          1),
                                  onChanged: (newValue) async {
                                    safeSetState(() =>
                                        _model.checkboxBonusValue = newValue!);
                                  },
                                  side: (FlutterFlowTheme.of(context).accent2 !=
                                          null)
                                      ? BorderSide(
                                          width: 2,
                                          color: FlutterFlowTheme.of(context)
                                              .accent2!,
                                        )
                                      : null,
                                  activeColor:
                                      FlutterFlowTheme.of(context).primary,
                                ),
                              ),
                              Text(
                                'Bonus',
                                style: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF57636C),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontStyle,
                                    ),
                              ),
                            ].divide(SizedBox(width: 8.0)),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Theme(
                                data: ThemeData(
                                  checkboxTheme: CheckboxThemeData(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.only(
                                        bottomLeft: Radius.circular(0.0),
                                        bottomRight: Radius.circular(0.0),
                                        topLeft: Radius.circular(0.0),
                                        topRight: Radius.circular(0.0),
                                      ),
                                    ),
                                  ),
                                  unselectedWidgetColor:
                                      FlutterFlowTheme.of(context).accent2,
                                ),
                                child: Checkbox(
                                  value: _model.checkboxGratuityValue ??=
                                      (VistoraEmployeeApiGroup
                                                  .checkStatutoryByEmpCodeCorpIdCall
                                                  .status(
                                                containerCheckStatutoryByEmpCodeCorpIdResponse
                                                    .jsonBody,
                                              ) ==
                                              true) &&
                                          (VistoraEmployeeApiGroup
                                                  .fetchEmployeeStatutoryDetailsCall
                                                  .gratuityYN(
                                                columnFetchEmployeeStatutoryDetailsResponse
                                                    .jsonBody,
                                              ) ==
                                              1),
                                  onChanged: (newValue) async {
                                    safeSetState(() => _model
                                        .checkboxGratuityValue = newValue!);
                                  },
                                  side: (FlutterFlowTheme.of(context).accent2 !=
                                          null)
                                      ? BorderSide(
                                          width: 2,
                                          color: FlutterFlowTheme.of(context)
                                              .accent2!,
                                        )
                                      : null,
                                  activeColor:
                                      FlutterFlowTheme.of(context).primary,
                                ),
                              ),
                              Text(
                                'Gratuity',
                                style: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF57636C),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontStyle,
                                    ),
                              ),
                            ].divide(SizedBox(width: 8.0)),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Do you want to provision gratuity in CTC?',
                                style: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF57636C),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontStyle,
                                    ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  FlutterFlowRadioButton(
                                    options: ['YES', 'NO'].toList(),
                                    onChanged: (val) => safeSetState(() {}),
                                    controller: _model
                                            .radioButtonProvisionOfGratuityInCTCValueController ??=
                                        FormFieldController<String>((bool var1,
                                                int? var2, String var3) {
                                      return (var1 == true && var3 != null)
                                          ? (var2 == 1 ? "YES" : "NO")
                                          : "NO";
                                    }(
                                            VistoraEmployeeApiGroup
                                                .checkStatutoryByEmpCodeCorpIdCall
                                                .status(
                                              containerCheckStatutoryByEmpCodeCorpIdResponse
                                                  .jsonBody,
                                            )!,
                                            VistoraEmployeeApiGroup
                                                .fetchEmployeeStatutoryDetailsCall
                                                .gratuityInCtcYN(
                                              columnFetchEmployeeStatutoryDetailsResponse
                                                  .jsonBody,
                                            ),
                                            (VistoraEmployeeApiGroup
                                                            .fetchEmployeeStatutoryDetailsCall
                                                            .data(
                                                          columnFetchEmployeeStatutoryDetailsResponse
                                                              .jsonBody,
                                                        ) !=
                                                        null &&
                                                    (VistoraEmployeeApiGroup
                                                            .fetchEmployeeStatutoryDetailsCall
                                                            .data(
                                                      columnFetchEmployeeStatutoryDetailsResponse
                                                          .jsonBody,
                                                    ))!
                                                        .isNotEmpty)
                                                .toString())),
                                    optionHeight: 32.0,
                                    textStyle: FlutterFlowTheme.of(context)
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
                                    selectedTextStyle:
                                        FlutterFlowTheme.of(context)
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
                                    buttonPosition: RadioButtonPosition.left,
                                    direction: Axis.horizontal,
                                    radioButtonColor: Color(0xFF4B39EF),
                                    inactiveRadioButtonColor: Color(0xFF57636C),
                                    toggleable: false,
                                    horizontalAlignment: WrapAlignment.start,
                                    verticalAlignment: WrapCrossAlignment.start,
                                  ),
                                  if (_model
                                          .radioButtonProvisionOfGratuityInCTCValue ==
                                      'YES')
                                    Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.2,
                                      child: TextFormField(
                                        controller: _model
                                                .textFieldDateOfJoiningTextController ??=
                                            TextEditingController(
                                          text: (VistoraEmployeeApiGroup
                                                              .fetchEmployeeStatutoryDetailsCall
                                                              .data(
                                                            columnFetchEmployeeStatutoryDetailsResponse
                                                                .jsonBody,
                                                          ) !=
                                                          null &&
                                                      (VistoraEmployeeApiGroup
                                                              .fetchEmployeeStatutoryDetailsCall
                                                              .data(
                                                        columnFetchEmployeeStatutoryDetailsResponse
                                                            .jsonBody,
                                                      ))!
                                                          .isNotEmpty) !=
                                                  null
                                              ? VistoraEmployeeApiGroup
                                                  .fetchEmployeeStatutoryDetailsCall
                                                  .dateOfJoin(
                                                  columnFetchEmployeeStatutoryDetailsResponse
                                                      .jsonBody,
                                                )
                                              : '',
                                        ),
                                        focusNode: _model
                                            .textFieldDateOfJoiningFocusNode,
                                        autofocus: false,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText: 'Date of Joining',
                                          labelStyle: FlutterFlowTheme.of(
                                                  context)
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
                                                color: Color(0xFF222425),
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyLarge
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyLarge
                                                        .fontStyle,
                                              ),
                                          hintStyle: FlutterFlowTheme.of(
                                                  context)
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
                                                    FlutterFlowTheme.of(context)
                                                        .bodyLarge
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyLarge
                                                        .fontStyle,
                                              ),
                                          errorStyle: FlutterFlowTheme.of(
                                                  context)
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
                                                color: Color(0xFF3F3E3E),
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyLarge
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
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
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyLarge
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyLarge
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyLarge
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF14181B),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyLarge
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyLarge
                                                      .fontStyle,
                                            ),
                                        keyboardType: TextInputType.datetime,
                                        validator: _model
                                            .textFieldDateOfJoiningTextControllerValidator
                                            .asValidator(context),
                                      ),
                                    ),
                                ].divide(SizedBox(width: 16.0)),
                              ),
                            ].divide(SizedBox(height: 8.0)),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Theme(
                                    data: ThemeData(
                                      checkboxTheme: CheckboxThemeData(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.only(
                                            bottomLeft: Radius.circular(0.0),
                                            bottomRight: Radius.circular(0.0),
                                            topLeft: Radius.circular(0.0),
                                            topRight: Radius.circular(0.0),
                                          ),
                                        ),
                                      ),
                                      unselectedWidgetColor:
                                          FlutterFlowTheme.of(context).accent2,
                                    ),
                                    child: Checkbox(
                                      value: _model.checkboxVPFValue ??=
                                          (VistoraEmployeeApiGroup
                                                      .checkStatutoryByEmpCodeCorpIdCall
                                                      .status(
                                                    containerCheckStatutoryByEmpCodeCorpIdResponse
                                                        .jsonBody,
                                                  ) ==
                                                  true) &&
                                              (VistoraEmployeeApiGroup
                                                      .fetchEmployeeStatutoryDetailsCall
                                                      .voluntaryPfYN(
                                                    columnFetchEmployeeStatutoryDetailsResponse
                                                        .jsonBody,
                                                  ) ==
                                                  1),
                                      onChanged: (newValue) async {
                                        safeSetState(() => _model
                                            .checkboxVPFValue = newValue!);
                                        if (newValue!) {
                                          FFAppState()
                                              .EmployeeDetailsVoluntaryProvidentFundCheckBoxIsEnabled = 1;
                                          safeSetState(() {});
                                        } else {
                                          FFAppState()
                                              .EmployeeDetailsVoluntaryProvidentFundCheckBoxIsEnabled = 0;
                                          safeSetState(() {});
                                        }
                                      },
                                      side: (FlutterFlowTheme.of(context)
                                                  .accent2 !=
                                              null)
                                          ? BorderSide(
                                              width: 2,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .accent2!,
                                            )
                                          : null,
                                      activeColor:
                                          FlutterFlowTheme.of(context).primary,
                                    ),
                                  ),
                                  Text(
                                    'Voluntary Provident Fund',
                                    style: FlutterFlowTheme.of(context)
                                        .labelLarge
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelLarge
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelLarge
                                                    .fontStyle,
                                          ),
                                          color: Color(0xFF57636C),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelLarge
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelLarge
                                                  .fontStyle,
                                        ),
                                  ),
                                ].divide(SizedBox(width: 8.0)),
                              ),
                              if (FFAppState()
                                      .EmployeeDetailsVoluntaryProvidentFundCheckBoxIsEnabled ==
                                  1)
                                Column(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        FlutterFlowRadioButton(
                                          options:
                                              ['Amount', 'Percentage'].toList(),
                                          onChanged: (val) =>
                                              safeSetState(() {}),
                                          controller: _model
                                                  .radioButtonVFPValueController ??=
                                              FormFieldController<String>(null),
                                          optionHeight: 32.0,
                                          textStyle: FlutterFlowTheme.of(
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
                                          selectedTextStyle: FlutterFlowTheme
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
                                          buttonPosition:
                                              RadioButtonPosition.left,
                                          direction: Axis.horizontal,
                                          radioButtonColor: Color(0xFF4B39EF),
                                          inactiveRadioButtonColor:
                                              Color(0xFF57636C),
                                          toggleable: false,
                                          horizontalAlignment:
                                              WrapAlignment.start,
                                          verticalAlignment:
                                              WrapCrossAlignment.start,
                                        ),
                                      ].divide(SizedBox(width: 16.0)),
                                    ),
                                    if (_model.radioButtonVFPValue ==
                                        'Percentage')
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Expanded(
                                            child: TextFormField(
                                              controller: _model
                                                      .textFieldVPFPercentageTextController ??=
                                                  TextEditingController(
                                                text: (VistoraEmployeeApiGroup
                                                                    .fetchEmployeeStatutoryDetailsCall
                                                                    .data(
                                                                  columnFetchEmployeeStatutoryDetailsResponse
                                                                      .jsonBody,
                                                                ) !=
                                                                null &&
                                                            (VistoraEmployeeApiGroup
                                                                    .fetchEmployeeStatutoryDetailsCall
                                                                    .data(
                                                              columnFetchEmployeeStatutoryDetailsResponse
                                                                  .jsonBody,
                                                            ))!
                                                                .isNotEmpty) !=
                                                        null
                                                    ? VistoraEmployeeApiGroup
                                                        .fetchEmployeeStatutoryDetailsCall
                                                        .voluntaryPFPercent(
                                                        columnFetchEmployeeStatutoryDetailsResponse
                                                            .jsonBody,
                                                      )
                                                    : '',
                                              ),
                                              focusNode: _model
                                                  .textFieldVPFPercentageFocusNode,
                                              autofocus: false,
                                              obscureText: false,
                                              decoration: InputDecoration(
                                                labelText: 'Percentage %',
                                                labelStyle: FlutterFlowTheme.of(
                                                        context)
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
                                                hintStyle: FlutterFlowTheme.of(
                                                        context)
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
                                                enabledBorder:
                                                    OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: Color(0xFFE0E3E7),
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                focusedBorder:
                                                    OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: Color(0xFFE0E3E7),
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                errorBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: Color(0x00000000),
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                focusedErrorBorder:
                                                    OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: Color(0x00000000),
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                filled: true,
                                              ),
                                              style:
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
                                                        color:
                                                            Color(0xFF14181B),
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
                                              keyboardType: const TextInputType
                                                  .numberWithOptions(
                                                  decimal: true),
                                              validator: _model
                                                  .textFieldVPFPercentageTextControllerValidator
                                                  .asValidator(context),
                                            ),
                                          ),
                                          Expanded(
                                            child: TextFormField(
                                              controller: _model
                                                      .textFieldVoluntaryProvidentFundDatePickerTextController ??=
                                                  TextEditingController(
                                                text: (VistoraEmployeeApiGroup
                                                                    .fetchEmployeeStatutoryDetailsCall
                                                                    .data(
                                                                  columnFetchEmployeeStatutoryDetailsResponse
                                                                      .jsonBody,
                                                                ) !=
                                                                null &&
                                                            (VistoraEmployeeApiGroup
                                                                    .fetchEmployeeStatutoryDetailsCall
                                                                    .data(
                                                              columnFetchEmployeeStatutoryDetailsResponse
                                                                  .jsonBody,
                                                            ))!
                                                                .isNotEmpty) !=
                                                        null
                                                    ? VistoraEmployeeApiGroup
                                                        .fetchEmployeeStatutoryDetailsCall
                                                        .voluntaryPFEffectiveDate(
                                                        columnFetchEmployeeStatutoryDetailsResponse
                                                            .jsonBody,
                                                      )
                                                    : '',
                                              ),
                                              focusNode: _model
                                                  .textFieldVoluntaryProvidentFundDatePickerFocusNode,
                                              autofocus: false,
                                              readOnly: true,
                                              obscureText: false,
                                              decoration: InputDecoration(
                                                labelText:
                                                    'Voluntary Provident Fund Effective Date',
                                                labelStyle: FlutterFlowTheme.of(
                                                        context)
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
                                                hintStyle: FlutterFlowTheme.of(
                                                        context)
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
                                                enabledBorder:
                                                    OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: Color(0xFFE0E3E7),
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                focusedBorder:
                                                    OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: Color(0xFFE0E3E7),
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                errorBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: Color(0x00000000),
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                focusedErrorBorder:
                                                    OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: Color(0x00000000),
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                filled: true,
                                              ),
                                              style:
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
                                                        color:
                                                            Color(0xFF14181B),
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
                                              validator: _model
                                                  .textFieldVoluntaryProvidentFundDatePickerTextControllerValidator
                                                  .asValidator(context),
                                            ),
                                          ),
                                          FlutterFlowIconButton(
                                            borderRadius: 8.0,
                                            buttonSize: 40.0,
                                            fillColor: Color(0xFFEFB039),
                                            icon: Icon(
                                              Icons.calendar_month,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .info,
                                              size: 24.0,
                                            ),
                                            onPressed: () async {
                                              final _datePickedDate =
                                                  await showDatePicker(
                                                context: context,
                                                initialDate:
                                                    getCurrentTimestamp,
                                                firstDate: DateTime(1900),
                                                lastDate: DateTime(2050),
                                                builder: (context, child) {
                                                  return wrapInMaterialDatePickerTheme(
                                                    context,
                                                    child!,
                                                    headerBackgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .primary,
                                                    headerForegroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .info,
                                                    headerTextStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .headlineLarge
                                                            .override(
                                                              font: GoogleFonts
                                                                  .interTight(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .headlineLarge
                                                                    .fontStyle,
                                                              ),
                                                              fontSize: 32.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle: FlutterFlowTheme
                                                                      .of(context)
                                                                  .headlineLarge
                                                                  .fontStyle,
                                                            ),
                                                    pickerBackgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryBackground,
                                                    pickerForegroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .primaryText,
                                                    selectedDateTimeBackgroundColor:
                                                        Color(0xFF4B39EF),
                                                    selectedDateTimeForegroundColor:
                                                        Colors.white,
                                                    actionButtonForegroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .primaryText,
                                                    iconSize: 24.0,
                                                  );
                                                },
                                              );

                                              if (_datePickedDate != null) {
                                                safeSetState(() {
                                                  _model.datePicked = DateTime(
                                                    _datePickedDate.year,
                                                    _datePickedDate.month,
                                                    _datePickedDate.day,
                                                  );
                                                });
                                              } else if (_model.datePicked !=
                                                  null) {
                                                safeSetState(() {
                                                  _model.datePicked =
                                                      getCurrentTimestamp;
                                                });
                                              }
                                              safeSetState(() {
                                                _model.textFieldVoluntaryProvidentFundDatePickerTextController
                                                        ?.text =
                                                    dateTimeFormat("d/M/y",
                                                        _model.datePicked);
                                              });
                                            },
                                          ),
                                        ].divide(SizedBox(width: 12.0)),
                                      ),
                                    if (_model.radioButtonVFPValue == 'Amount')
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Flexible(
                                            child: Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.25,
                                              decoration: BoxDecoration(),
                                              child: Visibility(
                                                visible: _model
                                                        .radioButtonVFPValue ==
                                                    'Amount',
                                                child: TextFormField(
                                                  controller: _model
                                                          .textFieldVFPAmountTextController ??=
                                                      TextEditingController(
                                                    text: (VistoraEmployeeApiGroup
                                                                        .fetchEmployeeStatutoryDetailsCall
                                                                        .data(
                                                                      columnFetchEmployeeStatutoryDetailsResponse
                                                                          .jsonBody,
                                                                    ) !=
                                                                    null &&
                                                                (VistoraEmployeeApiGroup
                                                                        .fetchEmployeeStatutoryDetailsCall
                                                                        .data(
                                                                  columnFetchEmployeeStatutoryDetailsResponse
                                                                      .jsonBody,
                                                                ))!
                                                                    .isNotEmpty) !=
                                                            null
                                                        ? VistoraEmployeeApiGroup
                                                            .fetchEmployeeStatutoryDetailsCall
                                                            .voluntaryPFAmount(
                                                            columnFetchEmployeeStatutoryDetailsResponse
                                                                .jsonBody,
                                                          )
                                                        : '',
                                                  ),
                                                  focusNode: _model
                                                      .textFieldVFPAmountFocusNode,
                                                  autofocus: false,
                                                  obscureText: false,
                                                  decoration: InputDecoration(
                                                    labelText: 'Amount',
                                                    labelStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .bodyLarge
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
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
                                                          color:
                                                              Color(0xFF14181B),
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
                                                    hintStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .bodyLarge
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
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
                                                          color:
                                                              Color(0xFF14181B),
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
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            Color(0xFFE0E3E7),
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
                                                            Color(0xFFE0E3E7),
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
                                                            Color(0x00000000),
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
                                                            Color(0x00000000),
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    filled: true,
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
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
                                                        color:
                                                            Color(0xFF14181B),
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
                                                  keyboardType:
                                                      const TextInputType
                                                          .numberWithOptions(
                                                          decimal: true),
                                                  validator: _model
                                                      .textFieldVFPAmountTextControllerValidator
                                                      .asValidator(context),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 12.0)),
                                      ),
                                  ],
                                ),
                            ].divide(SizedBox(height: 8.0)),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Theme(
                                    data: ThemeData(
                                      checkboxTheme: CheckboxThemeData(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.only(
                                            bottomLeft: Radius.circular(0.0),
                                            bottomRight: Radius.circular(0.0),
                                            topLeft: Radius.circular(0.0),
                                            topRight: Radius.circular(0.0),
                                          ),
                                        ),
                                      ),
                                      unselectedWidgetColor:
                                          FlutterFlowTheme.of(context).accent2,
                                    ),
                                    child: Checkbox(
                                      value: _model
                                              .checkboxEmployerContributionValue ??=
                                          (VistoraEmployeeApiGroup
                                                      .checkStatutoryByEmpCodeCorpIdCall
                                                      .status(
                                                    containerCheckStatutoryByEmpCodeCorpIdResponse
                                                        .jsonBody,
                                                  ) ==
                                                  true) &&
                                              (VistoraEmployeeApiGroup
                                                      .fetchEmployeeStatutoryDetailsCall
                                                      .employerCtbnToNPSYN(
                                                    columnFetchEmployeeStatutoryDetailsResponse
                                                        .jsonBody,
                                                  ) ==
                                                  1),
                                      onChanged: (newValue) async {
                                        safeSetState(() => _model
                                                .checkboxEmployerContributionValue =
                                            newValue!);
                                        if (newValue!) {
                                          FFAppState()
                                              .EmployeeDetailsEmployerContributionCheckBoxIsEnabled = 1;
                                          safeSetState(() {});
                                        } else {
                                          FFAppState()
                                              .EmployeeDetailsEmployerContributionCheckBoxIsEnabled = 0;
                                          safeSetState(() {});
                                        }
                                      },
                                      side: (FlutterFlowTheme.of(context)
                                                  .accent2 !=
                                              null)
                                          ? BorderSide(
                                              width: 2,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .accent2!,
                                            )
                                          : null,
                                      activeColor:
                                          FlutterFlowTheme.of(context).primary,
                                    ),
                                  ),
                                  Text(
                                    'Employer Contribution to NPS',
                                    style: FlutterFlowTheme.of(context)
                                        .labelLarge
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelLarge
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelLarge
                                                    .fontStyle,
                                          ),
                                          color: Color(0xFF57636C),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelLarge
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelLarge
                                                  .fontStyle,
                                        ),
                                  ),
                                ].divide(SizedBox(width: 8.0)),
                              ),
                              if (FFAppState()
                                      .EmployeeDetailsEmployerContributionCheckBoxIsEnabled ==
                                  1)
                                Column(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        FlutterFlowRadioButton(
                                          options:
                                              ['Amount', 'Percentage'].toList(),
                                          onChanged: (val) =>
                                              safeSetState(() {}),
                                          controller: _model
                                                  .radioButtonEmployerContributionAmountOrPercentValueController ??=
                                              FormFieldController<String>(null),
                                          optionHeight: 32.0,
                                          textStyle: FlutterFlowTheme.of(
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
                                          selectedTextStyle: FlutterFlowTheme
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
                                          buttonPosition:
                                              RadioButtonPosition.left,
                                          direction: Axis.horizontal,
                                          radioButtonColor: Color(0xFF4B39EF),
                                          inactiveRadioButtonColor:
                                              Color(0xFF57636C),
                                          toggleable: false,
                                          horizontalAlignment:
                                              WrapAlignment.start,
                                          verticalAlignment:
                                              WrapCrossAlignment.start,
                                        ),
                                      ].divide(SizedBox(width: 16.0)),
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Expanded(
                                          child: TextFormField(
                                            controller: _model
                                                    .textFieldPanNoTextController ??=
                                                TextEditingController(
                                              text: (VistoraEmployeeApiGroup
                                                                  .fetchEmployeeStatutoryDetailsCall
                                                                  .data(
                                                                columnFetchEmployeeStatutoryDetailsResponse
                                                                    .jsonBody,
                                                              ) !=
                                                              null &&
                                                          (VistoraEmployeeApiGroup
                                                                  .fetchEmployeeStatutoryDetailsCall
                                                                  .data(
                                                            columnFetchEmployeeStatutoryDetailsResponse
                                                                .jsonBody,
                                                          ))!
                                                              .isNotEmpty) !=
                                                      null
                                                  ? VistoraEmployeeApiGroup
                                                      .fetchEmployeeStatutoryDetailsCall
                                                      .employerPanNumber(
                                                      columnFetchEmployeeStatutoryDetailsResponse
                                                          .jsonBody,
                                                    )
                                                  : '',
                                            ),
                                            focusNode:
                                                _model.textFieldPanNoFocusNode,
                                            autofocus: false,
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText: 'PAN Number',
                                              labelStyle:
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
                                                        color:
                                                            Color(0xFF14181B),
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
                                                        color:
                                                            Color(0xFF14181B),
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
                                            ),
                                            style: FlutterFlowTheme.of(context)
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
                                            keyboardType: const TextInputType
                                                .numberWithOptions(
                                                decimal: true),
                                            validator: _model
                                                .textFieldPanNoTextControllerValidator
                                                .asValidator(context),
                                          ),
                                        ),
                                        if (_model
                                                .radioButtonEmployerContributionAmountOrPercentValue ==
                                            'Amount')
                                          Expanded(
                                            child: TextFormField(
                                              controller: _model
                                                      .textFieldEmployerContributionAmountTextController ??=
                                                  TextEditingController(
                                                text: (VistoraEmployeeApiGroup
                                                                    .fetchEmployeeStatutoryDetailsCall
                                                                    .data(
                                                                  columnFetchEmployeeStatutoryDetailsResponse
                                                                      .jsonBody,
                                                                ) !=
                                                                null &&
                                                            (VistoraEmployeeApiGroup
                                                                    .fetchEmployeeStatutoryDetailsCall
                                                                    .data(
                                                              columnFetchEmployeeStatutoryDetailsResponse
                                                                  .jsonBody,
                                                            ))!
                                                                .isNotEmpty) !=
                                                        null
                                                    ? VistoraEmployeeApiGroup
                                                        .fetchEmployeeStatutoryDetailsCall
                                                        .employerAmount(
                                                        columnFetchEmployeeStatutoryDetailsResponse
                                                            .jsonBody,
                                                      )
                                                    : '',
                                              ),
                                              focusNode: _model
                                                  .textFieldEmployerContributionAmountFocusNode,
                                              autofocus: false,
                                              obscureText: false,
                                              decoration: InputDecoration(
                                                labelText: 'Amount',
                                                labelStyle: FlutterFlowTheme.of(
                                                        context)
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
                                                hintStyle: FlutterFlowTheme.of(
                                                        context)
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
                                                enabledBorder:
                                                    OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: Color(0xFFE0E3E7),
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                focusedBorder:
                                                    OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: Color(0xFFE0E3E7),
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                errorBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: Color(0x00000000),
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                focusedErrorBorder:
                                                    OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: Color(0x00000000),
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                filled: true,
                                              ),
                                              style:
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
                                                        color:
                                                            Color(0xFF14181B),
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
                                              keyboardType: const TextInputType
                                                  .numberWithOptions(
                                                  decimal: true),
                                              validator: _model
                                                  .textFieldEmployerContributionAmountTextControllerValidator
                                                  .asValidator(context),
                                            ),
                                          ),
                                        if (_model
                                                .radioButtonEmployerContributionAmountOrPercentValue ==
                                            'Percentage')
                                          Expanded(
                                            child: TextFormField(
                                              controller: _model
                                                      .textFieldEmployerContributionPercentTextController ??=
                                                  TextEditingController(
                                                text: (VistoraEmployeeApiGroup
                                                                    .fetchEmployeeStatutoryDetailsCall
                                                                    .data(
                                                                  columnFetchEmployeeStatutoryDetailsResponse
                                                                      .jsonBody,
                                                                ) !=
                                                                null &&
                                                            (VistoraEmployeeApiGroup
                                                                    .fetchEmployeeStatutoryDetailsCall
                                                                    .data(
                                                              columnFetchEmployeeStatutoryDetailsResponse
                                                                  .jsonBody,
                                                            ))!
                                                                .isNotEmpty) !=
                                                        null
                                                    ? VistoraEmployeeApiGroup
                                                        .fetchEmployeeStatutoryDetailsCall
                                                        .employerPercentage(
                                                        columnFetchEmployeeStatutoryDetailsResponse
                                                            .jsonBody,
                                                      )
                                                    : '',
                                              ),
                                              focusNode: _model
                                                  .textFieldEmployerContributionPercentFocusNode,
                                              autofocus: false,
                                              obscureText: false,
                                              decoration: InputDecoration(
                                                labelText: 'Percentage%',
                                                labelStyle: FlutterFlowTheme.of(
                                                        context)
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
                                                hintStyle: FlutterFlowTheme.of(
                                                        context)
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
                                                enabledBorder:
                                                    OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: Color(0xFFE0E3E7),
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                focusedBorder:
                                                    OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: Color(0xFFE0E3E7),
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                errorBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: Color(0x00000000),
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                focusedErrorBorder:
                                                    OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: Color(0x00000000),
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                filled: true,
                                              ),
                                              style:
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
                                                        color:
                                                            Color(0xFF14181B),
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
                                              keyboardType: const TextInputType
                                                  .numberWithOptions(
                                                  decimal: true),
                                              validator: _model
                                                  .textFieldEmployerContributionPercentTextControllerValidator
                                                  .asValidator(context),
                                            ),
                                          ),
                                      ].divide(SizedBox(width: 12.0)),
                                    ),
                                  ],
                                ),
                            ].divide(SizedBox(height: 8.0)),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Theme(
                                data: ThemeData(
                                  checkboxTheme: CheckboxThemeData(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.only(
                                        bottomLeft: Radius.circular(0.0),
                                        bottomRight: Radius.circular(0.0),
                                        topLeft: Radius.circular(0.0),
                                        topRight: Radius.circular(0.0),
                                      ),
                                    ),
                                  ),
                                  unselectedWidgetColor: Color(0x4D39D2C0),
                                ),
                                child: Checkbox(
                                  value: _model.checkboxBankPaymentValue ??=
                                      false,
                                  onChanged: (newValue) async {
                                    safeSetState(() => _model
                                        .checkboxBankPaymentValue = newValue!);
                                  },
                                  side: (Color(0x4D39D2C0) != null)
                                      ? BorderSide(
                                          width: 2,
                                          color: Color(0x4D39D2C0)!,
                                        )
                                      : null,
                                  activeColor: Color(0xFF4B39EF),
                                  checkColor: FlutterFlowTheme.of(context).info,
                                ),
                              ),
                              Text(
                                'Bank Payment',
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
                            ].divide(SizedBox(width: 8.0)),
                          ),
                          if (_model.checkboxBankPaymentValue == true)
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: Color(0xFF93FCFA),
                                    borderRadius: BorderRadius.circular(10.0),
                                    border: Border.all(
                                      color: Color(0xFF5A5A5A),
                                      width: 1.0,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(20.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Align(
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: Text(
                                            'Salary Payment Mode',
                                            textAlign: TextAlign.center,
                                            style: FlutterFlowTheme.of(context)
                                                .labelLarge
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelLarge
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelLarge
                                                            .fontStyle,
                                                  ),
                                                  color: Colors.black,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelLarge
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelLarge
                                                          .fontStyle,
                                                ),
                                          ),
                                        ),
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            FlutterFlowRadioButton(
                                              options: [
                                                'Cash',
                                                'Cheque',
                                                'Online'
                                              ].toList(),
                                              onChanged: (val) =>
                                                  safeSetState(() {}),
                                              controller: _model
                                                      .radioButtonSalaryPaymentModeValueController ??=
                                                  FormFieldController<
                                                      String>(((bool var1,
                                                          String? var2,
                                                          String var3) {
                                                return var1 == true &&
                                                        var3 != null
                                                    ? var2
                                                    : "";
                                              }(
                                                      VistoraEmployeeApiGroup
                                                          .checkStatutoryByEmpCodeCorpIdCall
                                                          .status(
                                                        containerCheckStatutoryByEmpCodeCorpIdResponse
                                                            .jsonBody,
                                                      )!,
                                                      VistoraEmployeeApiGroup
                                                          .fetchEmployeeStatutoryDetailsCall
                                                          .salaryMode(
                                                        columnFetchEmployeeStatutoryDetailsResponse
                                                            .jsonBody,
                                                      ),
                                                      (VistoraEmployeeApiGroup
                                                                      .fetchEmployeeStatutoryDetailsCall
                                                                      .data(
                                                                    columnFetchEmployeeStatutoryDetailsResponse
                                                                        .jsonBody,
                                                                  ) !=
                                                                  null &&
                                                              (VistoraEmployeeApiGroup
                                                                      .fetchEmployeeStatutoryDetailsCall
                                                                      .data(
                                                                columnFetchEmployeeStatutoryDetailsResponse
                                                                    .jsonBody,
                                                              ))!
                                                                  .isNotEmpty)
                                                          .toString()))!),
                                              optionHeight: 32.0,
                                              textStyle:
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
                                              selectedTextStyle:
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
                                              buttonPosition:
                                                  RadioButtonPosition.left,
                                              direction: Axis.horizontal,
                                              radioButtonColor:
                                                  Color(0xFF4B39EF),
                                              inactiveRadioButtonColor:
                                                  Color(0xFF57636C),
                                              toggleable: false,
                                              horizontalAlignment:
                                                  WrapAlignment.start,
                                              verticalAlignment:
                                                  WrapCrossAlignment.start,
                                            ),
                                          ].divide(SizedBox(width: 16.0)),
                                        ),
                                        if (_model
                                                .radioButtonSalaryPaymentModeValue ==
                                            'Online')
                                          FutureBuilder<ApiCallResponse>(
                                            future: VistoraApiGroup
                                                .fetchBankNamesCall
                                                .call(
                                              corpId: FFAppState().CorpId,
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
                                              final dropDownSalaryBankFetchBankNamesResponse =
                                                  snapshot.data!;

                                              return FlutterFlowDropDown<
                                                  String>(
                                                controller: _model
                                                        .dropDownSalaryBankValueController ??=
                                                    FormFieldController<String>(
                                                  _model.dropDownSalaryBankValue ??=
                                                      (VistoraEmployeeApiGroup
                                                                          .fetchEmployeeStatutoryDetailsCall
                                                                          .data(
                                                                        columnFetchEmployeeStatutoryDetailsResponse
                                                                            .jsonBody,
                                                                      ) !=
                                                                      null &&
                                                                  (VistoraEmployeeApiGroup
                                                                          .fetchEmployeeStatutoryDetailsCall
                                                                          .data(
                                                                    columnFetchEmployeeStatutoryDetailsResponse
                                                                        .jsonBody,
                                                                  ))!
                                                                      .isNotEmpty) !=
                                                              null
                                                          ? VistoraEmployeeApiGroup
                                                              .fetchEmployeeStatutoryDetailsCall
                                                              .salaryBank(
                                                              columnFetchEmployeeStatutoryDetailsResponse
                                                                  .jsonBody,
                                                            )
                                                          : '',
                                                ),
                                                options: VistoraApiGroup
                                                                .fetchBankNamesCall
                                                                .data(
                                                              dropDownSalaryBankFetchBankNamesResponse
                                                                  .jsonBody,
                                                            ) !=
                                                            null &&
                                                        (VistoraApiGroup
                                                                .fetchBankNamesCall
                                                                .data(
                                                          dropDownSalaryBankFetchBankNamesResponse
                                                              .jsonBody,
                                                        ))!
                                                            .isNotEmpty
                                                    ? (getJsonField(
                                                        dropDownSalaryBankFetchBankNamesResponse
                                                            .jsonBody,
                                                        r'''$.data[:].bank_name''',
                                                        true,
                                                      ) as List?)!
                                                        .map<String>(
                                                            (e) => e.toString())
                                                        .toList()
                                                        .cast<String>()
                                                    : ['No Data'],
                                                onChanged: (val) =>
                                                    safeSetState(() => _model
                                                            .dropDownSalaryBankValue =
                                                        val),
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
                                                hintText: 'Select Bank',
                                                icon: Icon(
                                                  Icons
                                                      .keyboard_arrow_down_rounded,
                                                  color: Color(0xFF57636C),
                                                  size: 24.0,
                                                ),
                                                fillColor: Colors.white,
                                                elevation: 2.0,
                                                borderColor: Color(0xFFE0E3E7),
                                                borderWidth: 0.9,
                                                borderRadius: 8.0,
                                                margin: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 0.0, 12.0, 0.0),
                                                hidesUnderline: true,
                                                isOverButton: false,
                                                isSearchable: false,
                                                isMultiSelect: false,
                                              );
                                            },
                                          ),
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xFFFEE394),
                                        Color(0xFFEFEDEC)
                                      ],
                                      stops: [0.0, 1.0],
                                      begin: AlignmentDirectional(0.0, -1.0),
                                      end: AlignmentDirectional(0, 1.0),
                                    ),
                                    borderRadius: BorderRadius.circular(10.0),
                                    border: Border.all(
                                      color: Color(0xFF515151),
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(20.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Align(
                                          alignment:
                                              AlignmentDirectional(-1.0, 0.0),
                                          child: Text(
                                            'Reimbursement Payment Mode',
                                            textAlign: TextAlign.start,
                                            style: FlutterFlowTheme.of(context)
                                                .labelLarge
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelLarge
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelLarge
                                                            .fontStyle,
                                                  ),
                                                  color: Colors.black,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelLarge
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelLarge
                                                          .fontStyle,
                                                ),
                                          ),
                                        ),
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            FlutterFlowRadioButton(
                                              options: [
                                                'Cash',
                                                'Cheque',
                                                'Online'
                                              ].toList(),
                                              onChanged: (val) =>
                                                  safeSetState(() {}),
                                              controller: _model
                                                      .radioButtonReimbursePaymentModeValueController ??=
                                                  FormFieldController<
                                                      String>(((bool var1,
                                                          String? var2,
                                                          String var3) {
                                                return var1 == true &&
                                                        var3 != null
                                                    ? var2
                                                    : "";
                                              }(
                                                      VistoraEmployeeApiGroup
                                                          .checkStatutoryByEmpCodeCorpIdCall
                                                          .status(
                                                        containerCheckStatutoryByEmpCodeCorpIdResponse
                                                            .jsonBody,
                                                      )!,
                                                      VistoraEmployeeApiGroup
                                                          .fetchEmployeeStatutoryDetailsCall
                                                          .reimbursementMode(
                                                        columnFetchEmployeeStatutoryDetailsResponse
                                                            .jsonBody,
                                                      ),
                                                      (VistoraEmployeeApiGroup
                                                                      .fetchEmployeeStatutoryDetailsCall
                                                                      .data(
                                                                    columnFetchEmployeeStatutoryDetailsResponse
                                                                        .jsonBody,
                                                                  ) !=
                                                                  null &&
                                                              (VistoraEmployeeApiGroup
                                                                      .fetchEmployeeStatutoryDetailsCall
                                                                      .data(
                                                                columnFetchEmployeeStatutoryDetailsResponse
                                                                    .jsonBody,
                                                              ))!
                                                                  .isNotEmpty)
                                                          .toString()))!),
                                              optionHeight: 32.0,
                                              textStyle:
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
                                              selectedTextStyle:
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
                                              buttonPosition:
                                                  RadioButtonPosition.left,
                                              direction: Axis.horizontal,
                                              radioButtonColor:
                                                  Color(0xFF4B39EF),
                                              inactiveRadioButtonColor:
                                                  Color(0xFF57636C),
                                              toggleable: false,
                                              horizontalAlignment:
                                                  WrapAlignment.start,
                                              verticalAlignment:
                                                  WrapCrossAlignment.start,
                                            ),
                                          ].divide(SizedBox(width: 16.0)),
                                        ),
                                        if (_model
                                                .radioButtonReimbursePaymentModeValue ==
                                            'Online')
                                          FutureBuilder<ApiCallResponse>(
                                            future: VistoraApiGroup
                                                .fetchBankNamesCall
                                                .call(
                                              corpId: FFAppState().CorpId,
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
                                              final dropDownReimburseBankFetchBankNamesResponse =
                                                  snapshot.data!;

                                              return FlutterFlowDropDown<
                                                  String>(
                                                controller: _model
                                                        .dropDownReimburseBankValueController ??=
                                                    FormFieldController<String>(
                                                  _model
                                                      .dropDownReimburseBankValue ??= (VistoraEmployeeApiGroup
                                                                      .fetchEmployeeStatutoryDetailsCall
                                                                      .data(
                                                                    columnFetchEmployeeStatutoryDetailsResponse
                                                                        .jsonBody,
                                                                  ) !=
                                                                  null &&
                                                              (VistoraEmployeeApiGroup
                                                                      .fetchEmployeeStatutoryDetailsCall
                                                                      .data(
                                                                columnFetchEmployeeStatutoryDetailsResponse
                                                                    .jsonBody,
                                                              ))!
                                                                  .isNotEmpty) !=
                                                          null
                                                      ? VistoraEmployeeApiGroup
                                                          .fetchEmployeeStatutoryDetailsCall
                                                          .reimbursementBank(
                                                          columnFetchEmployeeStatutoryDetailsResponse
                                                              .jsonBody,
                                                        )
                                                      : '',
                                                ),
                                                options: VistoraApiGroup
                                                                .fetchBankNamesCall
                                                                .data(
                                                              dropDownReimburseBankFetchBankNamesResponse
                                                                  .jsonBody,
                                                            ) !=
                                                            null &&
                                                        (VistoraApiGroup
                                                                .fetchBankNamesCall
                                                                .data(
                                                          dropDownReimburseBankFetchBankNamesResponse
                                                              .jsonBody,
                                                        ))!
                                                            .isNotEmpty
                                                    ? (getJsonField(
                                                        dropDownReimburseBankFetchBankNamesResponse
                                                            .jsonBody,
                                                        r'''$.data[:].bank_name''',
                                                        true,
                                                      ) as List?)!
                                                        .map<String>(
                                                            (e) => e.toString())
                                                        .toList()
                                                        .cast<String>()
                                                    : ['No Data'],
                                                onChanged: (val) =>
                                                    safeSetState(() => _model
                                                            .dropDownReimburseBankValue =
                                                        val),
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
                                                hintText: 'Select Bank',
                                                icon: Icon(
                                                  Icons
                                                      .keyboard_arrow_down_rounded,
                                                  color: Color(0xFF57636C),
                                                  size: 24.0,
                                                ),
                                                fillColor: Colors.white,
                                                elevation: 2.0,
                                                borderColor: Color(0xFFE0E3E7),
                                                borderWidth: 0.9,
                                                borderRadius: 8.0,
                                                margin: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 0.0, 12.0, 0.0),
                                                hidesUnderline: true,
                                                isOverButton: false,
                                                isSearchable: false,
                                                isMultiSelect: false,
                                              );
                                            },
                                          ),
                                      ],
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 30.0)),
                            ),
                          FutureBuilder<ApiCallResponse>(
                            future: VistoraEmployeeApiGroup
                                .checkStatutoryByEmpCodeCorpIdCall
                                .call(
                              corpId: FFAppState().CorpId,
                              empCode: FFAppState().EmpDetailsEmpCode,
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
                              final rowCheckStatutoryByEmpCodeCorpIdResponse =
                                  snapshot.data!;

                              return Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Align(
                                    alignment: AlignmentDirectional(1.0, 0.0),
                                    child: FutureBuilder<ApiCallResponse>(
                                      future: VistoraEmployeeApiGroup
                                          .checkEmploymentEmpCodeDataCall
                                          .call(
                                        corpId: FFAppState().CorpId,
                                        empCode: FFAppState().EmpDetailsEmpCode,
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
                                                    AlwaysStoppedAnimation<
                                                        Color>(
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                                ),
                                              ),
                                            ),
                                          );
                                        }
                                        final containerCheckEmploymentEmpCodeDataResponse =
                                            snapshot.data!;

                                        return Container(
                                          decoration: BoxDecoration(),
                                          child: Visibility(
                                            visible: (VistoraEmployeeApiGroup
                                                        .checkEmploymentEmpCodeDataCall
                                                        .status(
                                                      containerCheckEmploymentEmpCodeDataResponse
                                                          .jsonBody,
                                                    )!) ==
                                                    true &&
                                                (VistoraEmployeeApiGroup
                                                        .checkStatutoryByEmpCodeCorpIdCall
                                                        .status(
                                                      rowCheckStatutoryByEmpCodeCorpIdResponse
                                                          .jsonBody,
                                                    )!) ==
                                                    false,
                                            child: Builder(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  _model.apiResultsvp =
                                                      await VistoraEmployeeApiGroup
                                                          .addEmployeeStatutoryCall
                                                          .call(
                                                    corpId: FFAppState().CorpId,
                                                    empCode: FFAppState()
                                                        .EmpDetailsEmpCode,
                                                    taxRegime: _model
                                                        .radioButtonTaxRegimeValue,
                                                    providentFundYN: (bool
                                                        var1) {
                                                      return var1 == true
                                                          ? 1
                                                          : 0;
                                                    }(_model
                                                        .checkboxProvidentFundValue!),
                                                    adhaarPanLinkedYN: (String
                                                        var1) {
                                                      return var1 == "YES"
                                                          ? 1
                                                          : 0;
                                                    }(_model
                                                        .radioButtonAdhaarPanLinkedYNValue!),
                                                    pFNo: _model
                                                        .textFieldPFNumberTextController
                                                        .text,
                                                    uan: _model
                                                        .textFieldUANTextController
                                                        .text,
                                                    pensionYN: (bool var1) {
                                                      return var1 == true
                                                          ? 1
                                                          : 0;
                                                    }(_model
                                                        .checkboxPensionNumberValue!),
                                                    empStateInsuranceYN: (bool
                                                        var1) {
                                                      return var1 == true
                                                          ? 1
                                                          : 0;
                                                    }(_model
                                                        .checkboxEmpStateInsuranceValue!),
                                                    empStateInsNo: _model
                                                        .textFieldEmployeeStateInsuranceNoTextController
                                                        .text,
                                                    empStateInsDispensaryName:
                                                        _model
                                                            .textFieldDispensaryNameTextController
                                                            .text,
                                                    eSISubUnitCode: _model
                                                        .textFieldESISubUnitCodeTextController
                                                        .text,
                                                    labourWelfareFundYN: (bool
                                                        var1) {
                                                      return var1 == true
                                                          ? 1
                                                          : 0;
                                                    }(_model
                                                        .checkboxLabourWelfareFundValue!),
                                                    ptyn: (bool var1) {
                                                      return var1 == true
                                                          ? 1
                                                          : 0;
                                                    }(_model
                                                        .checkboxProfessionalTaxValue!),
                                                    bonusYN: (bool var1) {
                                                      return var1 == true
                                                          ? 1
                                                          : 0;
                                                    }(_model
                                                        .checkboxBonusValue!),
                                                    gratuityYN: (bool var1) {
                                                      return var1 == true
                                                          ? 1
                                                          : 0;
                                                    }(_model
                                                        .checkboxGratuityValue!),
                                                    gratuityInCtcYN: (String
                                                        var1) {
                                                      return var1 == "YES"
                                                          ? 1
                                                          : 0;
                                                    }((_model.radioButtonProvisionOfGratuityInCTCValue !=
                                                                null &&
                                                            _model.radioButtonProvisionOfGratuityInCTCValue !=
                                                                '')
                                                        .toString()),
                                                    dateOfJoin: _model
                                                        .textFieldDateOfJoiningTextController
                                                        .text,
                                                    voluntaryPfYN: (bool var1) {
                                                      return var1 == true
                                                          ? 1
                                                          : 0;
                                                    }(_model.checkboxVPFValue!),
                                                    voluntaryPFAmount: _model
                                                        .textFieldVFPAmountTextController
                                                        .text,
                                                    voluntaryPFPercent: _model
                                                        .textFieldVPFPercentageTextController
                                                        .text,
                                                    voluntaryPFEffectiveDate: _model
                                                        .textFieldVoluntaryProvidentFundDatePickerTextController
                                                        .text,
                                                    employerCtbnToNPSYN: (bool
                                                        var1) {
                                                      return var1 == true
                                                          ? 1
                                                          : 0;
                                                    }(_model
                                                        .checkboxEmployerContributionValue!),
                                                    employerAmount: _model
                                                        .textFieldEmployerContributionAmountTextController
                                                        .text,
                                                    employerPercentage: _model
                                                        .textFieldEmployerContributionPercentTextController
                                                        .text,
                                                    employerPanNumber: _model
                                                        .textFieldPanNoTextController
                                                        .text,
                                                    salaryMode: _model
                                                        .radioButtonSalaryPaymentModeValue,
                                                    salaryBank: _model
                                                        .dropDownSalaryBankValue,
                                                    reimbursementMode: _model
                                                        .radioButtonReimbursePaymentModeValue,
                                                    reimbursementBank: _model
                                                        .dropDownReimburseBankValue,
                                                    draftYN: 0,
                                                    pensionNo: _model
                                                        .textFieldPensionNumberTextController
                                                        .text,
                                                  );

                                                  if ((_model.apiResultsvp
                                                          ?.succeeded ??
                                                      true)) {
                                                    await showDialog(
                                                      context: context,
                                                      builder: (dialogContext) {
                                                        return Dialog(
                                                          elevation: 0,
                                                          insetPadding:
                                                              EdgeInsets.zero,
                                                          backgroundColor:
                                                              Colors
                                                                  .transparent,
                                                          alignment: AlignmentDirectional(
                                                                  0.0, 0.0)
                                                              .resolve(
                                                                  Directionality.of(
                                                                      context)),
                                                          child: Container(
                                                            width: MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .width *
                                                                0.4,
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
                                                          insetPadding:
                                                              EdgeInsets.zero,
                                                          backgroundColor:
                                                              Colors
                                                                  .transparent,
                                                          alignment: AlignmentDirectional(
                                                                  0.0, 0.0)
                                                              .resolve(
                                                                  Directionality.of(
                                                                      context)),
                                                          child:
                                                              ErrorMessageComponentWidget(),
                                                        );
                                                      },
                                                    );
                                                  }

                                                  _model
                                                      .clearQueryCacheFetchEmployeeStatutoryDetailsCache();

                                                  safeSetState(() {});
                                                },
                                                text: 'Add',
                                                icon: Icon(
                                                  Icons.add,
                                                  size: 40.0,
                                                ),
                                                options: FFButtonOptions(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          0.111,
                                                  height:
                                                      MediaQuery.sizeOf(context)
                                                              .height *
                                                          0.05,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconAlignment:
                                                      IconAlignment.end,
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  iconColor: Color(0xFFF6F5F5),
                                                  color: Color(0xFF5BD2C0),
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .headlineSmall
                                                      .override(
                                                        font: GoogleFonts
                                                            .interTight(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .headlineSmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .headlineSmall
                                                                  .fontStyle,
                                                        ),
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .headlineSmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .headlineSmall
                                                                .fontStyle,
                                                      ),
                                                  elevation: 0.0,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                  hoverColor: Color(0xFFEEEA94),
                                                ),
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  Container(
                                    decoration: BoxDecoration(),
                                    child: Visibility(
                                      visible: VistoraEmployeeApiGroup
                                              .checkStatutoryByEmpCodeCorpIdCall
                                              .status(
                                            rowCheckStatutoryByEmpCodeCorpIdResponse
                                                .jsonBody,
                                          ) ==
                                          true,
                                      child: Builder(
                                        builder: (context) => FFButtonWidget(
                                          onPressed: () async {
                                            await showDialog(
                                              context: context,
                                              builder: (dialogContext) {
                                                return Dialog(
                                                  elevation: 0,
                                                  insetPadding: EdgeInsets.zero,
                                                  backgroundColor:
                                                      Colors.transparent,
                                                  alignment:
                                                      AlignmentDirectional(
                                                              0.0, 0.0)
                                                          .resolve(
                                                              Directionality.of(
                                                                  context)),
                                                  child: Container(
                                                    width: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        0.4,
                                                    child:
                                                        ComponentUpdateAlertWidget(),
                                                  ),
                                                );
                                              },
                                            );

                                            if (FFAppState().IsUserWantUpdate ==
                                                1) {
                                              _model.apiResultr21 =
                                                  await VistoraEmployeeApiGroup
                                                      .updateEmployeeStatutoryCall
                                                      .call(
                                                corpId: FFAppState().CorpId,
                                                empCode: FFAppState()
                                                    .EmpDetailsEmpCode,
                                                id: VistoraEmployeeApiGroup
                                                    .fetchEmployeeStatutoryDetailsCall
                                                    .id(
                                                  columnFetchEmployeeStatutoryDetailsResponse
                                                      .jsonBody,
                                                ),
                                                taxRegime: _model
                                                    .radioButtonTaxRegimeValue,
                                                adhaarPanLinkedYN: (String
                                                    var1) {
                                                  return var1 == "YES" ? 1 : 0;
                                                }(_model
                                                    .radioButtonAdhaarPanLinkedYNValue!),
                                                providentFundYN: (bool var1) {
                                                  return var1 == true ? 1 : 0;
                                                }(_model
                                                    .checkboxProvidentFundValue!),
                                                pFNo: _model
                                                    .textFieldPFNumberTextController
                                                    .text,
                                                uan: _model
                                                    .textFieldUANTextController
                                                    .text,
                                                pensionYN: (bool var1) {
                                                  return var1 == true ? 1 : 0;
                                                }(_model
                                                    .checkboxPensionNumberValue!),
                                                empStateInsuranceYN: (bool
                                                    var1) {
                                                  return var1 == true ? 1 : 0;
                                                }(_model
                                                    .checkboxEmpStateInsuranceValue!),
                                                empStateInsNo: _model
                                                    .textFieldEmployeeStateInsuranceNoTextController
                                                    .text,
                                                empStateInsDispensaryName: _model
                                                    .textFieldDispensaryNameTextController
                                                    .text,
                                                eSISubUnitCode: _model
                                                    .textFieldESISubUnitCodeTextController
                                                    .text,
                                                labourWelfareFundYN: (bool
                                                    var1) {
                                                  return var1 == true ? 1 : 0;
                                                }(_model
                                                    .checkboxLabourWelfareFundValue!),
                                                ptyn: (bool var1) {
                                                  return var1 == true ? 1 : 0;
                                                }(_model
                                                    .checkboxProfessionalTaxValue!),
                                                bonusYN: (bool var1) {
                                                  return var1 == true ? 1 : 0;
                                                }(_model.checkboxBonusValue!),
                                                gratuityYN: (bool var1) {
                                                  return var1 == true ? 1 : 0;
                                                }(_model
                                                    .checkboxGratuityValue!),
                                                gratuityInCtcYN: (String var1) {
                                                  return var1 == "YES" ? 1 : 0;
                                                }(_model
                                                    .radioButtonProvisionOfGratuityInCTCValue!),
                                                dateOfJoin: _model
                                                    .textFieldDateOfJoiningTextController
                                                    .text,
                                                voluntaryPfYN: (bool var1) {
                                                  return var1 == true ? 1 : 0;
                                                }(_model.checkboxVPFValue!),
                                                voluntaryPFAmount: _model
                                                    .textFieldVFPAmountTextController
                                                    .text,
                                                voluntaryPFPercent: _model
                                                    .textFieldVPFPercentageTextController
                                                    .text,
                                                voluntaryPFEffectiveDate: _model
                                                    .textFieldVoluntaryProvidentFundDatePickerTextController
                                                    .text,
                                                employerCtbnToNPSYN: (bool
                                                    var1) {
                                                  return var1 == true ? 1 : 0;
                                                }(_model
                                                    .checkboxEmployerContributionValue!),
                                                employerAmount: _model
                                                    .textFieldEmployerContributionAmountTextController
                                                    .text,
                                                employerPercentage: _model
                                                    .textFieldEmployerContributionPercentTextController
                                                    .text,
                                                employerPanNumber: _model
                                                    .textFieldPanNoTextController
                                                    .text,
                                                salaryMode: _model
                                                    .radioButtonSalaryPaymentModeValue,
                                                salaryBank: _model
                                                    .dropDownSalaryBankValue,
                                                reimbursementMode: _model
                                                    .radioButtonReimbursePaymentModeValue,
                                                reimbursementBank: _model
                                                    .dropDownReimburseBankValue,
                                                draftYN: 0,
                                                pensionNo: _model
                                                    .textFieldPensionNumberTextController
                                                    .text,
                                              );

                                              if ((_model.apiResultr21
                                                      ?.succeeded ??
                                                  true)) {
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
                                                      child: Container(
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                0.4,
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
                                                      child: Container(
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                0.35,
                                                        child:
                                                            ErrorMessageComponentWidget(),
                                                      ),
                                                    );
                                                  },
                                                );
                                              }

                                              _model
                                                  .clearQueryCacheFetchEmployeeStatutoryDetailsCache();
                                            }

                                            safeSetState(() {});
                                          },
                                          text: 'Update',
                                          icon: Icon(
                                            Icons.update_rounded,
                                            size: 40.0,
                                          ),
                                          options: FFButtonOptions(
                                            width: MediaQuery.sizeOf(context)
                                                    .width *
                                                0.111,
                                            height: MediaQuery.sizeOf(context)
                                                    .height *
                                                0.05,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconAlignment: IconAlignment.end,
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            iconColor: Color(0xFFF6F5F5),
                                            color: Color(0xFFD8A63A),
                                            textStyle: FlutterFlowTheme.of(
                                                    context)
                                                .headlineSmall
                                                .override(
                                                  font: GoogleFonts.interTight(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .headlineSmall
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .headlineSmall
                                                            .fontStyle,
                                                  ),
                                                  color: Colors.white,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .headlineSmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .headlineSmall
                                                          .fontStyle,
                                                ),
                                            elevation: 0.0,
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                            hoverColor: Color(0xFFEEEA94),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ].divide(SizedBox(height: 16.0)),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
