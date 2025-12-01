import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/common_components/successful_update_component/successful_update_component_widget.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'pay_component_model.dart';
export 'pay_component_model.dart';

/// Create a vibrant and visually appealing FlutterFlow component that
/// captures the following details in a structured, user-friendly layout.
///
/// The UI should be colorful, modern, and intuitive.
///
/// 📝 Detail Section
/// Component Name – TextField
/// Component Type – Dropdown
/// Pay Type – Choice Chips: Addition, Deduction
/// Payment Interval – Choice Chips: Monthly, Yearly
/// Select whichever is applicable – Label
/// Checkbox: Set this component as part of CTC
/// Checkbox: Set this component as part of Gross
/// Checkbox: Include this component in salary payment
/// Nature of Payment – Choice Chips: Fixed, Salary
/// Who can request this variable type? – Label
/// Checkbox: Employee
/// Checkbox: Manager
/// Checkbox: HR
/// Is attachment mandatory for variable request? – Choice Chips: Yes, No
/// Prorate as per paid days? – Choice Chips: Yes, No
/// Arrear applicable? – Choice Chips: Yes, No
/// Process in joining month? – Choice Chips: Yes, No
/// Process in settlement month? – Choice Chips: Yes, No
/// 📋 Statutory Section
/// Applicable Statutory Settings – Label
/// Checkbox: Provident Fund
/// Checkbox: Professional Tax
/// Checkbox: Employee State Insurance
/// Checkbox: Include for ESI applicability check
/// Checkbox: Bonus
/// Checkbox: Include for Bonus applicability check
/// Checkbox: Labour Welfare Fund
/// Checkbox: Gratuity
/// Checkbox: Leave Encashment
/// Round-Off Configuration – Dropdown: Nearest, None, Ceiling
/// Show on Salary Slip? – Choice Chips: Yes, No
/// Show on Salary Register? – Choice Chips: Yes, No
/// Show Rate on Salary Slip? – Choice Chips: Yes, No
/// Salary Register Sort Order – TextField
/// 💰 Tax Section
/// Tax Configuration – Dropdown
/// Non-Taxable Limit – TextField
/// Tax Computation Method – Choice Chips: Proportionally, Pay Month
/// Map Income to Section – Dropdown
/// Include in FBP Basket? – Choice Chips: Yes, No
class PayComponentWidget extends StatefulWidget {
  const PayComponentWidget({super.key});

  @override
  State<PayComponentWidget> createState() => _PayComponentWidgetState();
}

class _PayComponentWidgetState extends State<PayComponentWidget> {
  late PayComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PayComponentModel());

    _model.textFieldcomponentNameFocusNode ??= FocusNode();

    _model.textFieldsalaryRegisterSortOrderFocusNode ??= FocusNode();

    _model.textFieldnonTaxableLimitFocusNode ??= FocusNode();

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
        padding: EdgeInsetsDirectional.fromSTEB(20.0, 20.0, 20.0, 20.0),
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
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(24.0, 24.0, 24.0, 24.0),
            child: FutureBuilder<ApiCallResponse>(
              future: VistoraApiGroup.fetchPayComponentByPuidCall.call(
                puid: FFAppState().PublicUid,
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
                final columnFetchPayComponentByPuidResponse = snapshot.data!;

                return SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Component Configuration',
                        style: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .override(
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
                      Form(
                        key: _model.formKey,
                        autovalidateMode: AutovalidateMode.disabled,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 0.0, 16.0, 0.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Color(0xCCFFFFFF),
                                  borderRadius: BorderRadius.circular(12.0),
                                  border: Border.all(
                                    color: Color(0xFF4B39EF),
                                    width: 1.0,
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(16.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        '📝 Detail Section',
                                        style: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .override(
                                              font: GoogleFonts.interTight(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .titleMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF4B39EF),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Component Name',
                                            style: FlutterFlowTheme.of(context)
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
                                          ),
                                          TextFormField(
                                            controller: _model
                                                    .textFieldcomponentNameTextController ??=
                                                TextEditingController(
                                              text: (FFAppState().isUpdateYN ==
                                                          1) &&
                                                      (VistoraApiGroup
                                                              .fetchPayComponentByPuidCall
                                                              .status(
                                                            columnFetchPayComponentByPuidResponse
                                                                .jsonBody,
                                                          ) ==
                                                          'true')
                                                  ? VistoraApiGroup
                                                      .fetchPayComponentByPuidCall
                                                      .componentName(
                                                      columnFetchPayComponentByPuidResponse
                                                          .jsonBody,
                                                    )
                                                  : '',
                                            ),
                                            focusNode: _model
                                                .textFieldcomponentNameFocusNode,
                                            autofocus: false,
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              hintText: 'Enter component name',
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
                                                  color: Color(0xFFF12E2E),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              focusedErrorBorder:
                                                  OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: Color(0xFFF12E2E),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              filled: true,
                                              fillColor: Colors.white,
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
                                            validator: _model
                                                .textFieldcomponentNameTextControllerValidator
                                                .asValidator(context),
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                'Component Type',
                                                style: FlutterFlowTheme.of(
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
                                              ),
                                              FFButtonWidget(
                                                onPressed: () {
                                                  print(
                                                      'ButtonAddComponent pressed ...');
                                                },
                                                text: 'Add',
                                                options: FFButtonOptions(
                                                  height: 40.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: Color(0xFFF88B2A),
                                                  textStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .override(
                                                            font: GoogleFonts
                                                                .interTight(
                                                              fontWeight:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontWeight,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontStyle,
                                                            ),
                                                            color: Colors.white,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .fontStyle,
                                                          ),
                                                  elevation: 0.0,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                              ),
                                            ],
                                          ),
                                          Container(
                                            width: double.infinity,
                                            height: 50.0,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              border: Border.all(
                                                color: Color(0xFFE0E3E7),
                                                width: 1.0,
                                              ),
                                            ),
                                            child:
                                                FutureBuilder<ApiCallResponse>(
                                              future: _model
                                                  .queryCacheComponentType(
                                                requestFn: () => VistoraApiGroup
                                                    .fetchComponentTypeCall
                                                    .call(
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
                                                final dropDowncomponentTypeFetchComponentTypeResponse =
                                                    snapshot.data!;

                                                return FlutterFlowDropDown<
                                                    String>(
                                                  controller: _model
                                                          .dropDowncomponentTypeValueController ??=
                                                      FormFieldController<
                                                          String>(
                                                    _model.dropDowncomponentTypeValue ??=
                                                        (FFAppState().isUpdateYN ==
                                                                    1) &&
                                                                (VistoraApiGroup
                                                                        .fetchPayComponentByPuidCall
                                                                        .status(
                                                                      columnFetchPayComponentByPuidResponse
                                                                          .jsonBody,
                                                                    ) ==
                                                                    'true')
                                                            ? VistoraApiGroup
                                                                .fetchPayComponentByPuidCall
                                                                .componentType(
                                                                columnFetchPayComponentByPuidResponse
                                                                    .jsonBody,
                                                              )
                                                            : '',
                                                  ),
                                                  options: (VistoraApiGroup
                                                                      .fetchComponentTypeCall
                                                                      .data(
                                                                    dropDowncomponentTypeFetchComponentTypeResponse
                                                                        .jsonBody,
                                                                  ) !=
                                                                  null &&
                                                              (VistoraApiGroup
                                                                      .fetchComponentTypeCall
                                                                      .data(
                                                                dropDowncomponentTypeFetchComponentTypeResponse
                                                                    .jsonBody,
                                                              ))!
                                                                  .isNotEmpty) ==
                                                          true
                                                      ? VistoraApiGroup
                                                          .fetchComponentTypeCall
                                                          .componentType(
                                                          dropDowncomponentTypeFetchComponentTypeResponse
                                                              .jsonBody,
                                                        )!
                                                      : ['No Data'],
                                                  onChanged: (val) =>
                                                      safeSetState(() => _model
                                                              .dropDowncomponentTypeValue =
                                                          val),
                                                  width: 200.0,
                                                  height: 40.0,
                                                  textStyle: FlutterFlowTheme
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
                                                  hintText:
                                                      'Select Component Type',
                                                  icon: Icon(
                                                    Icons
                                                        .keyboard_arrow_down_rounded,
                                                    color: Color(0xFF57636C),
                                                    size: 24.0,
                                                  ),
                                                  fillColor: Colors.white,
                                                  elevation: 2.0,
                                                  borderColor:
                                                      Colors.transparent,
                                                  borderWidth: 0.0,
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
                                          ),
                                          Text(
                                            'Pay Type',
                                            style: FlutterFlowTheme.of(context)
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
                                          ),
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('Addition'),
                                              ChipData('Deduction'),
                                              ChipData('Benefits'),
                                              ChipData('Addition & Deduction')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipspayTypeValue =
                                                    val?.firstOrNull),
                                            selectedChipStyle: ChipStyle(
                                              backgroundColor:
                                                  Color(0xFF4B39EF),
                                              textStyle:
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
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
                                              iconColor: Color(0xFF14181B),
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            unselectedChipStyle: ChipStyle(
                                              backgroundColor: Colors.white,
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF57636C),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                              iconColor: Color(0xFF14181B),
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            chipSpacing: 12.0,
                                            multiselect: false,
                                            initialized: _model
                                                    .choiceChipspayTypeValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipspayTypeValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchPayComponentByPuidCall
                                                                .status(
                                                              columnFetchPayComponentByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            'true')
                                                    ? VistoraApiGroup
                                                        .fetchPayComponentByPuidCall
                                                        .payType(
                                                        columnFetchPayComponentByPuidResponse
                                                            .jsonBody,
                                                      )!
                                                    : 'Addition'
                                              ],
                                            ),
                                            wrapped: false,
                                          ),
                                          Text(
                                            'Payment Interval',
                                            style: FlutterFlowTheme.of(context)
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
                                          ),
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('Monthly'),
                                              ChipData('Yearly')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipspaymentIntervalValue =
                                                    val?.firstOrNull),
                                            selectedChipStyle: ChipStyle(
                                              backgroundColor:
                                                  Color(0xFF39D2C0),
                                              textStyle:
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
                                                        color: Colors.white,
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
                                              iconColor: Color(0xFF14181B),
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            unselectedChipStyle: ChipStyle(
                                              backgroundColor: Colors.white,
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF57636C),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                              iconColor: Color(0xFF14181B),
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            chipSpacing: 12.0,
                                            multiselect: false,
                                            initialized: _model
                                                    .choiceChipspaymentIntervalValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipspaymentIntervalValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchPayComponentByPuidCall
                                                                .status(
                                                              columnFetchPayComponentByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            'true')
                                                    ? VistoraApiGroup
                                                        .fetchPayComponentByPuidCall
                                                        .paymentInterval(
                                                        columnFetchPayComponentByPuidResponse
                                                            .jsonBody,
                                                      )!
                                                    : 'Monthly'
                                              ],
                                            ),
                                            wrapped: false,
                                          ),
                                          Text(
                                            'Select whichever is applicable',
                                            style: FlutterFlowTheme.of(context)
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
                                                  color: Color(0xFF4B39EF),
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
                                          ),
                                          Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Theme(
                                                    data: ThemeData(
                                                      checkboxTheme:
                                                          CheckboxThemeData(
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      4.0),
                                                        ),
                                                      ),
                                                      unselectedWidgetColor:
                                                          Color(0x4D39D2C0),
                                                    ),
                                                    child: Checkbox(
                                                      value: _model
                                                              .checkboxisPartOfCtcYnValue ??=
                                                          (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentByPuidCall
                                                                      .status(
                                                                    columnFetchPayComponentByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  'true') &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentByPuidCall
                                                                      .isPartOfCtcYn(
                                                                    columnFetchPayComponentByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  1),
                                                      onChanged:
                                                          (newValue) async {
                                                        safeSetState(() => _model
                                                                .checkboxisPartOfCtcYnValue =
                                                            newValue!);
                                                      },
                                                      side:
                                                          (Color(0x4D39D2C0) !=
                                                                  null)
                                                              ? BorderSide(
                                                                  width: 2,
                                                                  color: Color(
                                                                      0x4D39D2C0)!,
                                                                )
                                                              : null,
                                                      activeColor:
                                                          Color(0xFF4B39EF),
                                                      checkColor: Colors.white,
                                                    ),
                                                  ),
                                                  Text(
                                                    'Set this component as part of CTC',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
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
                                                  ),
                                                ].divide(SizedBox(width: 12.0)),
                                              ),
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Theme(
                                                    data: ThemeData(
                                                      checkboxTheme:
                                                          CheckboxThemeData(
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            bottomLeft:
                                                                Radius.circular(
                                                                    0.0),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    0.0),
                                                            topLeft:
                                                                Radius.circular(
                                                                    0.0),
                                                            topRight:
                                                                Radius.circular(
                                                                    0.0),
                                                          ),
                                                        ),
                                                      ),
                                                      unselectedWidgetColor:
                                                          Color(0x4D39D2C0),
                                                    ),
                                                    child: Checkbox(
                                                      value: _model
                                                              .checkboxisPartOfGrossYnValue ??=
                                                          (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentByPuidCall
                                                                      .status(
                                                                    columnFetchPayComponentByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  'true') &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentByPuidCall
                                                                      .isPartOfGrossYn(
                                                                    columnFetchPayComponentByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  1),
                                                      onChanged:
                                                          (newValue) async {
                                                        safeSetState(() => _model
                                                                .checkboxisPartOfGrossYnValue =
                                                            newValue!);
                                                      },
                                                      side:
                                                          (Color(0x4D39D2C0) !=
                                                                  null)
                                                              ? BorderSide(
                                                                  width: 2,
                                                                  color: Color(
                                                                      0x4D39D2C0)!,
                                                                )
                                                              : null,
                                                      activeColor:
                                                          Color(0xFF4B39EF),
                                                    ),
                                                  ),
                                                  Text(
                                                    'Set this component as part of Gross',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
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
                                                  ),
                                                ].divide(SizedBox(width: 12.0)),
                                              ),
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Theme(
                                                    data: ThemeData(
                                                      checkboxTheme:
                                                          CheckboxThemeData(
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            bottomLeft:
                                                                Radius.circular(
                                                                    0.0),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    0.0),
                                                            topLeft:
                                                                Radius.circular(
                                                                    0.0),
                                                            topRight:
                                                                Radius.circular(
                                                                    0.0),
                                                          ),
                                                        ),
                                                      ),
                                                      unselectedWidgetColor:
                                                          Color(0x4D39D2C0),
                                                    ),
                                                    child: Checkbox(
                                                      value: _model
                                                              .checkboxisIncludedInSalaryYnValue ??=
                                                          (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentByPuidCall
                                                                      .status(
                                                                    columnFetchPayComponentByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  'true') &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentByPuidCall
                                                                      .isIncludedInSalaryYn(
                                                                    columnFetchPayComponentByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  1),
                                                      onChanged:
                                                          (newValue) async {
                                                        safeSetState(() => _model
                                                                .checkboxisIncludedInSalaryYnValue =
                                                            newValue!);
                                                      },
                                                      side:
                                                          (Color(0x4D39D2C0) !=
                                                                  null)
                                                              ? BorderSide(
                                                                  width: 2,
                                                                  color: Color(
                                                                      0x4D39D2C0)!,
                                                                )
                                                              : null,
                                                      activeColor:
                                                          Color(0xFF4B39EF),
                                                    ),
                                                  ),
                                                  Text(
                                                    'Include this component in salary payment',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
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
                                                  ),
                                                ].divide(SizedBox(width: 12.0)),
                                              ),
                                            ].divide(SizedBox(height: 8.0)),
                                          ),
                                          Text(
                                            'Nature of Payment',
                                            style: FlutterFlowTheme.of(context)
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
                                          ),
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('Fixed'),
                                              ChipData('Variable')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipspaymentNatureValue =
                                                    val?.firstOrNull),
                                            selectedChipStyle: ChipStyle(
                                              backgroundColor:
                                                  Color(0xFFF2A787),
                                              textStyle:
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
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
                                              iconColor: Color(0xFF14181B),
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            unselectedChipStyle: ChipStyle(
                                              backgroundColor: Colors.white,
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF57636C),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                              iconColor: Color(0xFF14181B),
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            chipSpacing: 12.0,
                                            multiselect: false,
                                            initialized: _model
                                                    .choiceChipspaymentNatureValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipspaymentNatureValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchPayComponentByPuidCall
                                                                .status(
                                                              columnFetchPayComponentByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            'true')
                                                    ? VistoraApiGroup
                                                        .fetchPayComponentByPuidCall
                                                        .paymentNature(
                                                        columnFetchPayComponentByPuidResponse
                                                            .jsonBody,
                                                      )!
                                                    : 'Fixed'
                                              ],
                                            ),
                                            wrapped: false,
                                          ),
                                          if (_model
                                                  .choiceChipspaymentNatureValue ==
                                              'Variable')
                                            Text(
                                              'Who can request this variable type?',
                                              style:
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
                                                        color:
                                                            Color(0xFF4B39EF),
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
                                            ),
                                          if (_model
                                                  .choiceChipspaymentNatureValue ==
                                              'Variable')
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Theme(
                                                      data: ThemeData(
                                                        checkboxTheme:
                                                            CheckboxThemeData(
                                                          shape:
                                                              RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .only(
                                                              bottomLeft: Radius
                                                                  .circular(
                                                                      0.0),
                                                              bottomRight:
                                                                  Radius
                                                                      .circular(
                                                                          0.0),
                                                              topLeft: Radius
                                                                  .circular(
                                                                      0.0),
                                                              topRight: Radius
                                                                  .circular(
                                                                      0.0),
                                                            ),
                                                          ),
                                                        ),
                                                        unselectedWidgetColor:
                                                            Color(0x4D39D2C0),
                                                      ),
                                                      child: Checkbox(
                                                        value: _model
                                                                .checkboxrqstVariableTypeEmpYnValue ??=
                                                            (FFAppState()
                                                                        .isUpdateYN ==
                                                                    1) &&
                                                                (VistoraApiGroup
                                                                        .fetchPayComponentByPuidCall
                                                                        .status(
                                                                      columnFetchPayComponentByPuidResponse
                                                                          .jsonBody,
                                                                    ) ==
                                                                    'true') &&
                                                                (VistoraApiGroup
                                                                        .fetchPayComponentByPuidCall
                                                                        .rqstVariableTypeEmpYn(
                                                                      columnFetchPayComponentByPuidResponse
                                                                          .jsonBody,
                                                                    ) ==
                                                                    1),
                                                        onChanged:
                                                            (newValue) async {
                                                          safeSetState(() =>
                                                              _model.checkboxrqstVariableTypeEmpYnValue =
                                                                  newValue!);
                                                        },
                                                        side:
                                                            (Color(0x4D39D2C0) !=
                                                                    null)
                                                                ? BorderSide(
                                                                    width: 2,
                                                                    color: Color(
                                                                        0x4D39D2C0)!,
                                                                  )
                                                                : null,
                                                        activeColor:
                                                            Color(0xFF4B39EF),
                                                      ),
                                                    ),
                                                    Text(
                                                      'Employee',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: Color(
                                                                    0xFF14181B),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                  ],
                                                ),
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Theme(
                                                      data: ThemeData(
                                                        checkboxTheme:
                                                            CheckboxThemeData(
                                                          shape:
                                                              RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .only(
                                                              bottomLeft: Radius
                                                                  .circular(
                                                                      0.0),
                                                              bottomRight:
                                                                  Radius
                                                                      .circular(
                                                                          0.0),
                                                              topLeft: Radius
                                                                  .circular(
                                                                      0.0),
                                                              topRight: Radius
                                                                  .circular(
                                                                      0.0),
                                                            ),
                                                          ),
                                                        ),
                                                        unselectedWidgetColor:
                                                            Color(0x4D39D2C0),
                                                      ),
                                                      child: Checkbox(
                                                        value: _model
                                                                .checkboxrqstVariableTypeManagerYnValue ??=
                                                            (FFAppState()
                                                                        .isUpdateYN ==
                                                                    1) &&
                                                                (VistoraApiGroup
                                                                        .fetchPayComponentByPuidCall
                                                                        .status(
                                                                      columnFetchPayComponentByPuidResponse
                                                                          .jsonBody,
                                                                    ) ==
                                                                    'true') &&
                                                                (VistoraApiGroup
                                                                        .fetchPayComponentByPuidCall
                                                                        .rqstVariableTypeManagerYn(
                                                                      columnFetchPayComponentByPuidResponse
                                                                          .jsonBody,
                                                                    ) ==
                                                                    1),
                                                        onChanged:
                                                            (newValue) async {
                                                          safeSetState(() =>
                                                              _model.checkboxrqstVariableTypeManagerYnValue =
                                                                  newValue!);
                                                        },
                                                        side:
                                                            (Color(0x4D39D2C0) !=
                                                                    null)
                                                                ? BorderSide(
                                                                    width: 2,
                                                                    color: Color(
                                                                        0x4D39D2C0)!,
                                                                  )
                                                                : null,
                                                        activeColor:
                                                            Color(0xFF4B39EF),
                                                      ),
                                                    ),
                                                    Text(
                                                      'Manager',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: Color(
                                                                    0xFF14181B),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                  ],
                                                ),
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Theme(
                                                      data: ThemeData(
                                                        checkboxTheme:
                                                            CheckboxThemeData(
                                                          shape:
                                                              RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .only(
                                                              bottomLeft: Radius
                                                                  .circular(
                                                                      0.0),
                                                              bottomRight:
                                                                  Radius
                                                                      .circular(
                                                                          0.0),
                                                              topLeft: Radius
                                                                  .circular(
                                                                      0.0),
                                                              topRight: Radius
                                                                  .circular(
                                                                      0.0),
                                                            ),
                                                          ),
                                                        ),
                                                        unselectedWidgetColor:
                                                            Color(0x4D39D2C0),
                                                      ),
                                                      child: Checkbox(
                                                        value: _model
                                                                .checkboxrqstVariableTypeHrYnValue ??=
                                                            (FFAppState()
                                                                        .isUpdateYN ==
                                                                    1) &&
                                                                (VistoraApiGroup
                                                                        .fetchPayComponentByPuidCall
                                                                        .status(
                                                                      columnFetchPayComponentByPuidResponse
                                                                          .jsonBody,
                                                                    ) ==
                                                                    'true') &&
                                                                (VistoraApiGroup
                                                                        .fetchPayComponentByPuidCall
                                                                        .rqstVariableTypeHrYn(
                                                                      columnFetchPayComponentByPuidResponse
                                                                          .jsonBody,
                                                                    ) ==
                                                                    1),
                                                        onChanged:
                                                            (newValue) async {
                                                          safeSetState(() =>
                                                              _model.checkboxrqstVariableTypeHrYnValue =
                                                                  newValue!);
                                                        },
                                                        side:
                                                            (Color(0x4D39D2C0) !=
                                                                    null)
                                                                ? BorderSide(
                                                                    width: 2,
                                                                    color: Color(
                                                                        0x4D39D2C0)!,
                                                                  )
                                                                : null,
                                                        activeColor:
                                                            Color(0xFF4B39EF),
                                                      ),
                                                    ),
                                                    Text(
                                                      'HR',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: Color(
                                                                    0xFF14181B),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          if (_model
                                                  .choiceChipspaymentNatureValue ==
                                              'Variable')
                                            Text(
                                              'Is attachment mandatory for variable request?',
                                              style:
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
                                            ),
                                          if (_model
                                                  .choiceChipspaymentNatureValue ==
                                              'Variable')
                                            FlutterFlowChoiceChips(
                                              options: [
                                                ChipData('Yes'),
                                                ChipData('No')
                                              ],
                                              onChanged: (val) => safeSetState(
                                                  () => _model
                                                          .choiceChipsisVariableAttachmentRequiredYnValue =
                                                      val?.firstOrNull),
                                              selectedChipStyle: ChipStyle(
                                                backgroundColor:
                                                    Color(0xFF249689),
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
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .info,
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
                                                iconColor: Color(0xFF14181B),
                                                iconSize: 18.0,
                                                elevation: 4.0,
                                                borderRadius:
                                                    BorderRadius.circular(20.0),
                                              ),
                                              unselectedChipStyle: ChipStyle(
                                                backgroundColor: Colors.white,
                                                textStyle: FlutterFlowTheme.of(
                                                        context)
                                                    .bodySmall
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFF57636C),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodySmall
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodySmall
                                                              .fontStyle,
                                                    ),
                                                iconColor: Color(0xFF14181B),
                                                iconSize: 18.0,
                                                elevation: 4.0,
                                                borderRadius:
                                                    BorderRadius.circular(20.0),
                                              ),
                                              chipSpacing: 12.0,
                                              multiselect: false,
                                              initialized: _model
                                                      .choiceChipsisVariableAttachmentRequiredYnValue !=
                                                  null,
                                              alignment: WrapAlignment.start,
                                              controller: _model
                                                      .choiceChipsisVariableAttachmentRequiredYnValueController ??=
                                                  FormFieldController<
                                                      List<String>>(
                                                [
                                                  (FFAppState().isUpdateYN ==
                                                              1) &&
                                                          (VistoraApiGroup
                                                                  .fetchPayComponentByPuidCall
                                                                  .status(
                                                                columnFetchPayComponentByPuidResponse
                                                                    .jsonBody,
                                                              ) ==
                                                              'true') &&
                                                          (VistoraApiGroup
                                                                  .fetchPayComponentByPuidCall
                                                                  .isVariableAttachmentRequiredYn(
                                                                columnFetchPayComponentByPuidResponse
                                                                    .jsonBody,
                                                              ) ==
                                                              1)
                                                      ? 'Yes'
                                                      : 'No'
                                                ],
                                              ),
                                              wrapped: false,
                                            ),
                                          Text(
                                            'Prorate as per paid days?',
                                            style: FlutterFlowTheme.of(context)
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
                                          ),
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('Yes'),
                                              ChipData('No')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipsisProratedByPaidDaysYnValue =
                                                    val?.firstOrNull),
                                            selectedChipStyle: ChipStyle(
                                              backgroundColor:
                                                  Color(0xFFF9CF58),
                                              textStyle:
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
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
                                              iconColor: Color(0xFF14181B),
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            unselectedChipStyle: ChipStyle(
                                              backgroundColor: Colors.white,
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF57636C),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                              iconColor: Color(0xFF14181B),
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            chipSpacing: 12.0,
                                            multiselect: false,
                                            initialized: _model
                                                    .choiceChipsisProratedByPaidDaysYnValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipsisProratedByPaidDaysYnValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchPayComponentByPuidCall
                                                                .status(
                                                              columnFetchPayComponentByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            'true') &&
                                                        (VistoraApiGroup
                                                                .fetchPayComponentByPuidCall
                                                                .isProratedByPaidDaysYn(
                                                              columnFetchPayComponentByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            1)
                                                    ? 'Yes'
                                                    : 'No'
                                              ],
                                            ),
                                            wrapped: false,
                                          ),
                                          Text(
                                            'Arrear applicable?',
                                            style: FlutterFlowTheme.of(context)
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
                                          ),
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('Yes'),
                                              ChipData('No')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipsarrearApplicableYnValue =
                                                    val?.firstOrNull),
                                            selectedChipStyle: ChipStyle(
                                              backgroundColor:
                                                  Color(0xFFFF5963),
                                              textStyle:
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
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
                                              iconColor: Color(0xFF14181B),
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            unselectedChipStyle: ChipStyle(
                                              backgroundColor: Colors.white,
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF57636C),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                              iconColor: Color(0xFF14181B),
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            chipSpacing: 12.0,
                                            multiselect: false,
                                            initialized: _model
                                                    .choiceChipsarrearApplicableYnValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipsarrearApplicableYnValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchPayComponentByPuidCall
                                                                .status(
                                                              columnFetchPayComponentByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            'true') &&
                                                        (VistoraApiGroup
                                                                .fetchPayComponentByPuidCall
                                                                .arrearApplicableYn(
                                                              columnFetchPayComponentByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            1)
                                                    ? 'Yes'
                                                    : 'No'
                                              ],
                                            ),
                                            wrapped: false,
                                          ),
                                          Text(
                                            'Process in joining month?',
                                            style: FlutterFlowTheme.of(context)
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
                                          ),
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('Yes'),
                                              ChipData('No')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipsprocessInJoiningMonthYnValue =
                                                    val?.firstOrNull),
                                            selectedChipStyle: ChipStyle(
                                              backgroundColor:
                                                  Color(0xFF4B39EF),
                                              textStyle:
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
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
                                              iconColor: Color(0xFF14181B),
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            unselectedChipStyle: ChipStyle(
                                              backgroundColor: Colors.white,
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF57636C),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                              iconColor: Color(0xFF14181B),
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            chipSpacing: 12.0,
                                            multiselect: false,
                                            initialized: _model
                                                    .choiceChipsprocessInJoiningMonthYnValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipsprocessInJoiningMonthYnValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchPayComponentByPuidCall
                                                                .status(
                                                              columnFetchPayComponentByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            'true') &&
                                                        (VistoraApiGroup
                                                                .fetchPayComponentByPuidCall
                                                                .processInJoiningMonthYn(
                                                              columnFetchPayComponentByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            1)
                                                    ? 'Yes'
                                                    : 'No'
                                              ],
                                            ),
                                            wrapped: false,
                                          ),
                                          Text(
                                            'Process in settlement month?',
                                            style: FlutterFlowTheme.of(context)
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
                                          ),
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('Yes'),
                                              ChipData('No')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipsprocessInSettlementMonthYnValue =
                                                    val?.firstOrNull),
                                            selectedChipStyle: ChipStyle(
                                              backgroundColor:
                                                  Color(0xFF39D2C0),
                                              textStyle:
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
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
                                              iconColor: Color(0xFF14181B),
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            unselectedChipStyle: ChipStyle(
                                              backgroundColor: Colors.white,
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF57636C),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                              iconColor: Color(0xFF14181B),
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            chipSpacing: 12.0,
                                            multiselect: false,
                                            initialized: _model
                                                    .choiceChipsprocessInSettlementMonthYnValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipsprocessInSettlementMonthYnValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchPayComponentByPuidCall
                                                                .status(
                                                              columnFetchPayComponentByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            'true') &&
                                                        (VistoraApiGroup
                                                                .fetchPayComponentByPuidCall
                                                                .processInSettlementMonthYn(
                                                              columnFetchPayComponentByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            1)
                                                    ? 'Yes'
                                                    : 'No'
                                              ],
                                            ),
                                            wrapped: false,
                                          ),
                                        ].divide(SizedBox(height: 12.0)),
                                      ),
                                    ].divide(SizedBox(height: 16.0)),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 0.0, 16.0, 0.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context).accent2,
                                  borderRadius: BorderRadius.circular(12.0),
                                  border: Border.all(
                                    color: Color(0xFF39D2C0),
                                    width: 1.0,
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(16.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        '📋 Statutory Section',
                                        style: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .override(
                                              font: GoogleFonts.interTight(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .titleMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF57636C),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Applicable Statutory Settings',
                                            style: FlutterFlowTheme.of(context)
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
                                                  color: Color(0xFF4B39EF),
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
                                          ),
                                          Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Theme(
                                                    data: ThemeData(
                                                      checkboxTheme:
                                                          CheckboxThemeData(
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            bottomLeft:
                                                                Radius.circular(
                                                                    0.0),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    0.0),
                                                            topLeft:
                                                                Radius.circular(
                                                                    0.0),
                                                            topRight:
                                                                Radius.circular(
                                                                    0.0),
                                                          ),
                                                        ),
                                                      ),
                                                      unselectedWidgetColor:
                                                          Color(0x4D39D2C0),
                                                    ),
                                                    child: Checkbox(
                                                      value: _model
                                                              .checkboxpfYnValue ??=
                                                          (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentByPuidCall
                                                                      .status(
                                                                    columnFetchPayComponentByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  'true') &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentByPuidCall
                                                                      .pfYn(
                                                                    columnFetchPayComponentByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  1),
                                                      onChanged:
                                                          (newValue) async {
                                                        safeSetState(() => _model
                                                                .checkboxpfYnValue =
                                                            newValue!);
                                                      },
                                                      side:
                                                          (Color(0x4D39D2C0) !=
                                                                  null)
                                                              ? BorderSide(
                                                                  width: 2,
                                                                  color: Color(
                                                                      0x4D39D2C0)!,
                                                                )
                                                              : null,
                                                      activeColor:
                                                          Color(0xFF4B39EF),
                                                    ),
                                                  ),
                                                  Text(
                                                    'Provident Fund',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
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
                                                  ),
                                                ].divide(SizedBox(width: 12.0)),
                                              ),
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Theme(
                                                    data: ThemeData(
                                                      checkboxTheme:
                                                          CheckboxThemeData(
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            bottomLeft:
                                                                Radius.circular(
                                                                    0.0),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    0.0),
                                                            topLeft:
                                                                Radius.circular(
                                                                    0.0),
                                                            topRight:
                                                                Radius.circular(
                                                                    0.0),
                                                          ),
                                                        ),
                                                      ),
                                                      unselectedWidgetColor:
                                                          Color(0x4D39D2C0),
                                                    ),
                                                    child: Checkbox(
                                                      value: _model
                                                              .checkboxptYnValue ??=
                                                          (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentByPuidCall
                                                                      .status(
                                                                    columnFetchPayComponentByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  'true') &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentByPuidCall
                                                                      .ptYn(
                                                                    columnFetchPayComponentByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  1),
                                                      onChanged:
                                                          (newValue) async {
                                                        safeSetState(() => _model
                                                                .checkboxptYnValue =
                                                            newValue!);
                                                      },
                                                      side:
                                                          (Color(0x4D39D2C0) !=
                                                                  null)
                                                              ? BorderSide(
                                                                  width: 2,
                                                                  color: Color(
                                                                      0x4D39D2C0)!,
                                                                )
                                                              : null,
                                                      activeColor:
                                                          Color(0xFF4B39EF),
                                                    ),
                                                  ),
                                                  Text(
                                                    'Professional Tax',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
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
                                                  ),
                                                ].divide(SizedBox(width: 12.0)),
                                              ),
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Theme(
                                                    data: ThemeData(
                                                      checkboxTheme:
                                                          CheckboxThemeData(
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            bottomLeft:
                                                                Radius.circular(
                                                                    0.0),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    0.0),
                                                            topLeft:
                                                                Radius.circular(
                                                                    0.0),
                                                            topRight:
                                                                Radius.circular(
                                                                    0.0),
                                                          ),
                                                        ),
                                                      ),
                                                      unselectedWidgetColor:
                                                          Color(0x4D39D2C0),
                                                    ),
                                                    child: Checkbox(
                                                      value: _model
                                                              .checkboxemployeeStateInsuranceYnValue ??=
                                                          (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentByPuidCall
                                                                      .status(
                                                                    columnFetchPayComponentByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  'true') &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentByPuidCall
                                                                      .employeeStateInsuranceYn(
                                                                    columnFetchPayComponentByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  1),
                                                      onChanged:
                                                          (newValue) async {
                                                        safeSetState(() => _model
                                                                .checkboxemployeeStateInsuranceYnValue =
                                                            newValue!);
                                                      },
                                                      side:
                                                          (Color(0x4D39D2C0) !=
                                                                  null)
                                                              ? BorderSide(
                                                                  width: 2,
                                                                  color: Color(
                                                                      0x4D39D2C0)!,
                                                                )
                                                              : null,
                                                      activeColor:
                                                          Color(0xFF4B39EF),
                                                    ),
                                                  ),
                                                  Text(
                                                    'Employee State Insurance',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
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
                                                  ),
                                                ].divide(SizedBox(width: 12.0)),
                                              ),
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Theme(
                                                    data: ThemeData(
                                                      checkboxTheme:
                                                          CheckboxThemeData(
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            bottomLeft:
                                                                Radius.circular(
                                                                    0.0),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    0.0),
                                                            topLeft:
                                                                Radius.circular(
                                                                    0.0),
                                                            topRight:
                                                                Radius.circular(
                                                                    0.0),
                                                          ),
                                                        ),
                                                      ),
                                                      unselectedWidgetColor:
                                                          Color(0x4D39D2C0),
                                                    ),
                                                    child: Checkbox(
                                                      value: _model
                                                              .checkboxisIncludedForEsiCheckValue ??=
                                                          (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentByPuidCall
                                                                      .status(
                                                                    columnFetchPayComponentByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  'true') &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentByPuidCall
                                                                      .isIncludedForEsiCheck(
                                                                    columnFetchPayComponentByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  1),
                                                      onChanged:
                                                          (newValue) async {
                                                        safeSetState(() => _model
                                                                .checkboxisIncludedForEsiCheckValue =
                                                            newValue!);
                                                      },
                                                      side:
                                                          (Color(0x4D39D2C0) !=
                                                                  null)
                                                              ? BorderSide(
                                                                  width: 2,
                                                                  color: Color(
                                                                      0x4D39D2C0)!,
                                                                )
                                                              : null,
                                                      activeColor:
                                                          Color(0xFF4B39EF),
                                                    ),
                                                  ),
                                                  Text(
                                                    'Include for ESI applicability check',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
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
                                                  ),
                                                ].divide(SizedBox(width: 12.0)),
                                              ),
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Theme(
                                                    data: ThemeData(
                                                      checkboxTheme:
                                                          CheckboxThemeData(
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            bottomLeft:
                                                                Radius.circular(
                                                                    0.0),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    0.0),
                                                            topLeft:
                                                                Radius.circular(
                                                                    0.0),
                                                            topRight:
                                                                Radius.circular(
                                                                    0.0),
                                                          ),
                                                        ),
                                                      ),
                                                      unselectedWidgetColor:
                                                          Color(0x4D39D2C0),
                                                    ),
                                                    child: Checkbox(
                                                      value: _model
                                                              .checkboxbonusYnValue ??=
                                                          (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentByPuidCall
                                                                      .status(
                                                                    columnFetchPayComponentByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  'true') &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentByPuidCall
                                                                      .bonusYn(
                                                                    columnFetchPayComponentByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  1),
                                                      onChanged:
                                                          (newValue) async {
                                                        safeSetState(() => _model
                                                                .checkboxbonusYnValue =
                                                            newValue!);
                                                      },
                                                      side:
                                                          (Color(0x4D39D2C0) !=
                                                                  null)
                                                              ? BorderSide(
                                                                  width: 2,
                                                                  color: Color(
                                                                      0x4D39D2C0)!,
                                                                )
                                                              : null,
                                                      activeColor:
                                                          Color(0xFF4B39EF),
                                                    ),
                                                  ),
                                                  Text(
                                                    'Bonus',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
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
                                                              Color(0xFF57636C),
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
                                                  ),
                                                ].divide(SizedBox(width: 12.0)),
                                              ),
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Theme(
                                                    data: ThemeData(
                                                      checkboxTheme:
                                                          CheckboxThemeData(
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            bottomLeft:
                                                                Radius.circular(
                                                                    0.0),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    0.0),
                                                            topLeft:
                                                                Radius.circular(
                                                                    0.0),
                                                            topRight:
                                                                Radius.circular(
                                                                    0.0),
                                                          ),
                                                        ),
                                                      ),
                                                      unselectedWidgetColor:
                                                          Color(0x4D39D2C0),
                                                    ),
                                                    child: Checkbox(
                                                      value: _model
                                                              .checkboxisIncludedForBonusCheckValue ??=
                                                          (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentByPuidCall
                                                                      .status(
                                                                    columnFetchPayComponentByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  'true') &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentByPuidCall
                                                                      .isIncludedForBonusCheck(
                                                                    columnFetchPayComponentByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  1),
                                                      onChanged:
                                                          (newValue) async {
                                                        safeSetState(() => _model
                                                                .checkboxisIncludedForBonusCheckValue =
                                                            newValue!);
                                                      },
                                                      side:
                                                          (Color(0x4D39D2C0) !=
                                                                  null)
                                                              ? BorderSide(
                                                                  width: 2,
                                                                  color: Color(
                                                                      0x4D39D2C0)!,
                                                                )
                                                              : null,
                                                      activeColor:
                                                          Color(0xFF4B39EF),
                                                    ),
                                                  ),
                                                  Text(
                                                    'Include for Bonus applicability check',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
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
                                                              Color(0xFF57636C),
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
                                                  ),
                                                ].divide(SizedBox(width: 12.0)),
                                              ),
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Theme(
                                                    data: ThemeData(
                                                      checkboxTheme:
                                                          CheckboxThemeData(
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            bottomLeft:
                                                                Radius.circular(
                                                                    0.0),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    0.0),
                                                            topLeft:
                                                                Radius.circular(
                                                                    0.0),
                                                            topRight:
                                                                Radius.circular(
                                                                    0.0),
                                                          ),
                                                        ),
                                                      ),
                                                      unselectedWidgetColor:
                                                          Color(0x4D39D2C0),
                                                    ),
                                                    child: Checkbox(
                                                      value: _model
                                                              .checkboxlabourWelfareFundYnValue ??=
                                                          (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentByPuidCall
                                                                      .status(
                                                                    columnFetchPayComponentByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  'true') &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentByPuidCall
                                                                      .labourWelfareFundYn(
                                                                    columnFetchPayComponentByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  1),
                                                      onChanged:
                                                          (newValue) async {
                                                        safeSetState(() => _model
                                                                .checkboxlabourWelfareFundYnValue =
                                                            newValue!);
                                                      },
                                                      side:
                                                          (Color(0x4D39D2C0) !=
                                                                  null)
                                                              ? BorderSide(
                                                                  width: 2,
                                                                  color: Color(
                                                                      0x4D39D2C0)!,
                                                                )
                                                              : null,
                                                      activeColor:
                                                          Color(0xFF4B39EF),
                                                    ),
                                                  ),
                                                  Text(
                                                    'Labour Welfare Fund',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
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
                                                              Color(0xFF57636C),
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
                                                  ),
                                                ].divide(SizedBox(width: 12.0)),
                                              ),
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Theme(
                                                    data: ThemeData(
                                                      checkboxTheme:
                                                          CheckboxThemeData(
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            bottomLeft:
                                                                Radius.circular(
                                                                    0.0),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    0.0),
                                                            topLeft:
                                                                Radius.circular(
                                                                    0.0),
                                                            topRight:
                                                                Radius.circular(
                                                                    0.0),
                                                          ),
                                                        ),
                                                      ),
                                                      unselectedWidgetColor:
                                                          Color(0x4D39D2C0),
                                                    ),
                                                    child: Checkbox(
                                                      value: _model
                                                              .checkboxgratuityYnValue ??=
                                                          (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentByPuidCall
                                                                      .status(
                                                                    columnFetchPayComponentByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  'true') &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentByPuidCall
                                                                      .gratuityYn(
                                                                    columnFetchPayComponentByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  1),
                                                      onChanged:
                                                          (newValue) async {
                                                        safeSetState(() => _model
                                                                .checkboxgratuityYnValue =
                                                            newValue!);
                                                      },
                                                      side:
                                                          (Color(0x4D39D2C0) !=
                                                                  null)
                                                              ? BorderSide(
                                                                  width: 2,
                                                                  color: Color(
                                                                      0x4D39D2C0)!,
                                                                )
                                                              : null,
                                                      activeColor:
                                                          Color(0xFF4B39EF),
                                                    ),
                                                  ),
                                                  Text(
                                                    'Gratuity',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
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
                                                              Color(0xFF57636C),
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
                                                  ),
                                                ].divide(SizedBox(width: 12.0)),
                                              ),
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Theme(
                                                    data: ThemeData(
                                                      checkboxTheme:
                                                          CheckboxThemeData(
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            bottomLeft:
                                                                Radius.circular(
                                                                    0.0),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    0.0),
                                                            topLeft:
                                                                Radius.circular(
                                                                    0.0),
                                                            topRight:
                                                                Radius.circular(
                                                                    0.0),
                                                          ),
                                                        ),
                                                      ),
                                                      unselectedWidgetColor:
                                                          Color(0x4D39D2C0),
                                                    ),
                                                    child: Checkbox(
                                                      value: _model
                                                              .checkboxleaveEncashmentYnValue ??=
                                                          (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentByPuidCall
                                                                      .status(
                                                                    columnFetchPayComponentByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  'true') &&
                                                              (VistoraApiGroup
                                                                      .fetchPayComponentByPuidCall
                                                                      .leaveEncashmentYn(
                                                                    columnFetchPayComponentByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  1),
                                                      onChanged:
                                                          (newValue) async {
                                                        safeSetState(() => _model
                                                                .checkboxleaveEncashmentYnValue =
                                                            newValue!);
                                                      },
                                                      side:
                                                          (Color(0x4D39D2C0) !=
                                                                  null)
                                                              ? BorderSide(
                                                                  width: 2,
                                                                  color: Color(
                                                                      0x4D39D2C0)!,
                                                                )
                                                              : null,
                                                      activeColor:
                                                          Color(0xFF4B39EF),
                                                    ),
                                                  ),
                                                  Text(
                                                    'Leave Encashment',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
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
                                                              Color(0xFF57636C),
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
                                                  ),
                                                ].divide(SizedBox(width: 12.0)),
                                              ),
                                            ].divide(SizedBox(height: 8.0)),
                                          ),
                                          Text(
                                            'Round-Off Configuration',
                                            style: FlutterFlowTheme.of(context)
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
                                          ),
                                          Container(
                                            width: double.infinity,
                                            height: 50.0,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              border: Border.all(
                                                color: Color(0xFFE0E3E7),
                                                width: 1.0,
                                              ),
                                            ),
                                            child: FlutterFlowDropDown<String>(
                                              controller: _model
                                                      .dropDownroundOffConfigurationValueController ??=
                                                  FormFieldController<String>(
                                                _model.dropDownroundOffConfigurationValue ??=
                                                    (FFAppState().isUpdateYN ==
                                                                1) &&
                                                            (VistoraApiGroup
                                                                    .fetchPayComponentByPuidCall
                                                                    .status(
                                                                  columnFetchPayComponentByPuidResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                'true')
                                                        ? VistoraApiGroup
                                                            .fetchPayComponentByPuidCall
                                                            .roundOffConfiguration(
                                                            columnFetchPayComponentByPuidResponse
                                                                .jsonBody,
                                                          )
                                                        : 'None',
                                              ),
                                              options: [
                                                'None',
                                                'Nearest',
                                                'Ceiling'
                                              ],
                                              onChanged: (val) => safeSetState(
                                                  () => _model
                                                          .dropDownroundOffConfigurationValue =
                                                      val),
                                              width: 200.0,
                                              height: 40.0,
                                              textStyle:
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
                                              hintText:
                                                  'Select Round-Off Method',
                                              icon: Icon(
                                                Icons
                                                    .keyboard_arrow_down_rounded,
                                                color: Color(0xFF57636C),
                                                size: 24.0,
                                              ),
                                              fillColor: Colors.white,
                                              elevation: 2.0,
                                              borderColor: Colors.transparent,
                                              borderWidth: 0.0,
                                              borderRadius: 8.0,
                                              margin: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      12.0, 0.0, 12.0, 0.0),
                                              hidesUnderline: true,
                                              isOverButton: false,
                                              isSearchable: false,
                                              isMultiSelect: false,
                                            ),
                                          ),
                                          Text(
                                            'Show on Salary Slip?',
                                            style: FlutterFlowTheme.of(context)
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
                                          ),
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('Yes'),
                                              ChipData('No')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipsisShownOnSalarySlipValue =
                                                    val?.firstOrNull),
                                            selectedChipStyle: ChipStyle(
                                              backgroundColor:
                                                  Color(0xFF249689),
                                              textStyle:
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
                                                        color: Colors.white,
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
                                              iconColor: Color(0xFF14181B),
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            unselectedChipStyle: ChipStyle(
                                              backgroundColor: Colors.white,
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF57636C),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                              iconColor: Color(0xFF14181B),
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            chipSpacing: 12.0,
                                            multiselect: false,
                                            initialized: _model
                                                    .choiceChipsisShownOnSalarySlipValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipsisShownOnSalarySlipValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchPayComponentByPuidCall
                                                                .status(
                                                              columnFetchPayComponentByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            'true')
                                                    ? VistoraApiGroup
                                                        .fetchPayComponentByPuidCall
                                                        .isShownOnSalarySlip(
                                                        columnFetchPayComponentByPuidResponse
                                                            .jsonBody,
                                                      )!
                                                    : 'Yes'
                                              ],
                                            ),
                                            wrapped: false,
                                          ),
                                          Text(
                                            'Show on Salary Register?',
                                            style: FlutterFlowTheme.of(context)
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
                                          ),
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('Yes'),
                                              ChipData('No')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipsisShownOnSalaryRegisterValue =
                                                    val?.firstOrNull),
                                            selectedChipStyle: ChipStyle(
                                              backgroundColor:
                                                  Color(0xFF249689),
                                              textStyle:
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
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
                                              iconColor: Color(0xFF14181B),
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            unselectedChipStyle: ChipStyle(
                                              backgroundColor: Colors.white,
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF57636C),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                              iconColor: Color(0xFF14181B),
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            chipSpacing: 12.0,
                                            multiselect: false,
                                            initialized: _model
                                                    .choiceChipsisShownOnSalaryRegisterValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipsisShownOnSalaryRegisterValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchPayComponentByPuidCall
                                                                .status(
                                                              columnFetchPayComponentByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            'true')
                                                    ? VistoraApiGroup
                                                        .fetchPayComponentByPuidCall
                                                        .isShownOnSalaryRegister(
                                                        columnFetchPayComponentByPuidResponse
                                                            .jsonBody,
                                                      )!
                                                    : 'Yes'
                                              ],
                                            ),
                                            wrapped: false,
                                          ),
                                          Text(
                                            'Show Rate on Salary Slip?',
                                            style: FlutterFlowTheme.of(context)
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
                                          ),
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('Yes'),
                                              ChipData('No')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipsisShownRateOnSalarySlipValue =
                                                    val?.firstOrNull),
                                            selectedChipStyle: ChipStyle(
                                              backgroundColor:
                                                  Color(0xFF249689),
                                              textStyle:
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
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
                                              iconColor: Color(0xFF14181B),
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            unselectedChipStyle: ChipStyle(
                                              backgroundColor: Colors.white,
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF57636C),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                              iconColor: Color(0xFF14181B),
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            chipSpacing: 12.0,
                                            multiselect: false,
                                            initialized: _model
                                                    .choiceChipsisShownRateOnSalarySlipValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipsisShownRateOnSalarySlipValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                FFAppState().isUpdateYN == 1
                                                    ? VistoraApiGroup
                                                        .fetchPayComponentByPuidCall
                                                        .isShownRateOnSalarySlip(
                                                        columnFetchPayComponentByPuidResponse
                                                            .jsonBody,
                                                      )!
                                                    : 'Yes'
                                              ],
                                            ),
                                            wrapped: false,
                                          ),
                                          Text(
                                            'Salary Register Sort Order',
                                            style: FlutterFlowTheme.of(context)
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
                                          ),
                                          TextFormField(
                                            controller: _model
                                                    .textFieldsalaryRegisterSortOrderTextController ??=
                                                TextEditingController(
                                              text: (FFAppState().isUpdateYN ==
                                                          1) &&
                                                      (VistoraApiGroup
                                                              .fetchPayComponentByPuidCall
                                                              .status(
                                                            columnFetchPayComponentByPuidResponse
                                                                .jsonBody,
                                                          ) ==
                                                          'true')
                                                  ? VistoraApiGroup
                                                      .fetchPayComponentByPuidCall
                                                      .salaryRegisterSortOrder(
                                                      columnFetchPayComponentByPuidResponse
                                                          .jsonBody,
                                                    )
                                                  : '0',
                                            ),
                                            focusNode: _model
                                                .textFieldsalaryRegisterSortOrderFocusNode,
                                            autofocus: false,
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              hintText: 'Enter sort order',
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
                                                  color: Color(0xFFFF2424),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              focusedErrorBorder:
                                                  OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: Color(0xFFFF2424),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              filled: true,
                                              fillColor: Colors.white,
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
                                            validator: _model
                                                .textFieldsalaryRegisterSortOrderTextControllerValidator
                                                .asValidator(context),
                                          ),
                                        ].divide(SizedBox(height: 12.0)),
                                      ),
                                    ].divide(SizedBox(height: 16.0)),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 0.0, 16.0, 0.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Color(0x4DEE8B60),
                                  borderRadius: BorderRadius.circular(12.0),
                                  border: Border.all(
                                    color: Color(0xFFF2A787),
                                    width: 1.0,
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(16.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        '💰 Tax Section',
                                        style: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .override(
                                              font: GoogleFonts.interTight(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .titleMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFFF2A787),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Tax Configuration',
                                            style: FlutterFlowTheme.of(context)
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
                                          ),
                                          Container(
                                            width: double.infinity,
                                            height: 50.0,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              border: Border.all(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .alternate,
                                                width: 1.0,
                                              ),
                                            ),
                                            child: FlutterFlowDropDown<String>(
                                              controller: _model
                                                      .dropDowntaxConfigurationTypeValueController ??=
                                                  FormFieldController<String>(
                                                _model.dropDowntaxConfigurationTypeValue ??=
                                                    (FFAppState().isUpdateYN ==
                                                                1) &&
                                                            (VistoraApiGroup
                                                                    .fetchPayComponentByPuidCall
                                                                    .status(
                                                                  columnFetchPayComponentByPuidResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                'true')
                                                        ? VistoraApiGroup
                                                            .fetchPayComponentByPuidCall
                                                            .taxConfigurationType(
                                                            columnFetchPayComponentByPuidResponse
                                                                .jsonBody,
                                                          )
                                                        : 'N/A',
                                              ),
                                              options: [
                                                'Taxable',
                                                'Non Taxable',
                                                'Partially Taxable',
                                                'N/A'
                                              ],
                                              onChanged: (val) => safeSetState(
                                                  () => _model
                                                          .dropDowntaxConfigurationTypeValue =
                                                      val),
                                              width: 200.0,
                                              height: 40.0,
                                              textStyle:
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
                                              hintText:
                                                  'Select Tax Configuration',
                                              icon: Icon(
                                                Icons
                                                    .keyboard_arrow_down_rounded,
                                                color: Color(0xFF57636C),
                                                size: 24.0,
                                              ),
                                              fillColor: Colors.white,
                                              elevation: 2.0,
                                              borderColor: Colors.transparent,
                                              borderWidth: 0.0,
                                              borderRadius: 8.0,
                                              margin: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      12.0, 0.0, 12.0, 0.0),
                                              hidesUnderline: true,
                                              isOverButton: false,
                                              isSearchable: false,
                                              isMultiSelect: false,
                                            ),
                                          ),
                                          if (_model
                                                  .dropDowntaxConfigurationTypeValue ==
                                              'Partially Taxable')
                                            Text(
                                              'Non-Taxable Limit',
                                              style:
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
                                            ),
                                          if ((_model.dropDowntaxConfigurationTypeValue ==
                                                  'Partially Taxable') &&
                                              (_model.dropDowntaxConfigurationTypeValue ==
                                                  'Non Taxable'))
                                            TextFormField(
                                              controller: _model
                                                      .textFieldnonTaxableLimitTextController ??=
                                                  TextEditingController(
                                                text: (FFAppState()
                                                                .isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchPayComponentByPuidCall
                                                                .status(
                                                              columnFetchPayComponentByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            'true')
                                                    ? VistoraApiGroup
                                                        .fetchPayComponentByPuidCall
                                                        .nonTaxableLimit(
                                                        columnFetchPayComponentByPuidResponse
                                                            .jsonBody,
                                                      )
                                                    : '0',
                                              ),
                                              focusNode: _model
                                                  .textFieldnonTaxableLimitFocusNode,
                                              autofocus: false,
                                              obscureText: false,
                                              decoration: InputDecoration(
                                                hintText:
                                                    'Enter non-taxable limit',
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
                                                    color: Color(0x00000000),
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
                                                fillColor: Colors.white,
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
                                                  .textFieldnonTaxableLimitTextControllerValidator
                                                  .asValidator(context),
                                            ),
                                          if ((_model.dropDowntaxConfigurationTypeValue ==
                                                  'Partially Taxable') ||
                                              (_model.dropDowntaxConfigurationTypeValue ==
                                                  'Taxable'))
                                            Text(
                                              'Tax Computation Method',
                                              style:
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
                                            ),
                                          if ((_model.dropDowntaxConfigurationTypeValue ==
                                                  'Partially Taxable') ||
                                              (_model.dropDowntaxConfigurationTypeValue ==
                                                  'Taxable'))
                                            FlutterFlowChoiceChips(
                                              options: [
                                                ChipData('Proportionally'),
                                                ChipData('Pay Month')
                                              ],
                                              onChanged: (val) => safeSetState(
                                                  () => _model
                                                          .choiceChipstaxComputationMethodTypeValue =
                                                      val?.firstOrNull),
                                              selectedChipStyle: ChipStyle(
                                                backgroundColor:
                                                    Color(0xFFF2A787),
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
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .info,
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
                                                iconColor: Color(0xFF14181B),
                                                iconSize: 18.0,
                                                elevation: 4.0,
                                                borderRadius:
                                                    BorderRadius.circular(20.0),
                                              ),
                                              unselectedChipStyle: ChipStyle(
                                                backgroundColor: Colors.white,
                                                textStyle: FlutterFlowTheme.of(
                                                        context)
                                                    .bodySmall
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFF57636C),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodySmall
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodySmall
                                                              .fontStyle,
                                                    ),
                                                iconColor: Color(0xFF14181B),
                                                iconSize: 18.0,
                                                elevation: 4.0,
                                                borderRadius:
                                                    BorderRadius.circular(20.0),
                                              ),
                                              chipSpacing: 12.0,
                                              multiselect: false,
                                              initialized: _model
                                                      .choiceChipstaxComputationMethodTypeValue !=
                                                  null,
                                              alignment: WrapAlignment.start,
                                              controller: _model
                                                      .choiceChipstaxComputationMethodTypeValueController ??=
                                                  FormFieldController<
                                                      List<String>>(
                                                [
                                                  (FFAppState().isUpdateYN ==
                                                              1) &&
                                                          (VistoraApiGroup
                                                                  .fetchPayComponentByPuidCall
                                                                  .status(
                                                                columnFetchPayComponentByPuidResponse
                                                                    .jsonBody,
                                                              ) ==
                                                              'true')
                                                      ? VistoraApiGroup
                                                          .fetchPayComponentByPuidCall
                                                          .taxComputationMethodType(
                                                          columnFetchPayComponentByPuidResponse
                                                              .jsonBody,
                                                        )!
                                                      : 'Pay Month'
                                                ],
                                              ),
                                              wrapped: false,
                                            ),
                                          if ((_model.dropDowntaxConfigurationTypeValue ==
                                                  'Partially Taxable') ||
                                              (_model.dropDowntaxConfigurationTypeValue ==
                                                  'Taxable'))
                                            Text(
                                              'Map Income to Section',
                                              style:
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
                                            ),
                                          if ((_model.dropDowntaxConfigurationTypeValue ==
                                                  'Partially Taxable') ||
                                              (_model.dropDowntaxConfigurationTypeValue ==
                                                  'Taxable'))
                                            Container(
                                              width: double.infinity,
                                              height: 50.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                                border: Border.all(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .alternate,
                                                  width: 1.0,
                                                ),
                                              ),
                                              child:
                                                  FlutterFlowDropDown<String>(
                                                controller: _model
                                                        .dropDownmapIncomeToSectionTypeValueController ??=
                                                    FormFieldController<String>(
                                                  _model
                                                      .dropDownmapIncomeToSectionTypeValue ??= (FFAppState()
                                                                  .isUpdateYN ==
                                                              1) &&
                                                          (VistoraApiGroup
                                                                  .fetchPayComponentByPuidCall
                                                                  .status(
                                                                columnFetchPayComponentByPuidResponse
                                                                    .jsonBody,
                                                              ) ==
                                                              'true')
                                                      ? VistoraApiGroup
                                                          .fetchPayComponentByPuidCall
                                                          .mapIncomeToSectionType(
                                                          columnFetchPayComponentByPuidResponse
                                                              .jsonBody,
                                                        )
                                                      : 'N/A',
                                                ),
                                                options: [
                                                  'Section 17(1)',
                                                  'N/A'
                                                ],
                                                onChanged: (val) =>
                                                    safeSetState(() => _model
                                                            .dropDownmapIncomeToSectionTypeValue =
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
                                                hintText:
                                                    'Select Income Section',
                                                icon: Icon(
                                                  Icons
                                                      .keyboard_arrow_down_rounded,
                                                  color: Color(0xFF57636C),
                                                  size: 24.0,
                                                ),
                                                fillColor: Colors.white,
                                                elevation: 2.0,
                                                borderColor: Colors.transparent,
                                                borderWidth: 0.0,
                                                borderRadius: 8.0,
                                                margin: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 0.0, 12.0, 0.0),
                                                hidesUnderline: true,
                                                isOverButton: false,
                                                isSearchable: false,
                                                isMultiSelect: false,
                                              ),
                                            ),
                                          Text(
                                            'Include in FBP Basket?',
                                            style: FlutterFlowTheme.of(context)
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
                                          ),
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('Yes'),
                                              ChipData('No')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipsisIncludeInFBPBasketValue =
                                                    val?.firstOrNull),
                                            selectedChipStyle: ChipStyle(
                                              backgroundColor:
                                                  Color(0xFFF9CF58),
                                              textStyle:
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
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
                                              iconColor: Color(0xFF14181B),
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            unselectedChipStyle: ChipStyle(
                                              backgroundColor: Colors.white,
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF57636C),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                              iconColor: Color(0xFF14181B),
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            chipSpacing: 12.0,
                                            multiselect: false,
                                            initialized: _model
                                                    .choiceChipsisIncludeInFBPBasketValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipsisIncludeInFBPBasketValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchPayComponentByPuidCall
                                                                .status(
                                                              columnFetchPayComponentByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            'true')
                                                    ? VistoraApiGroup
                                                        .fetchPayComponentByPuidCall
                                                        .isIncludeInFBPBasket(
                                                        columnFetchPayComponentByPuidResponse
                                                            .jsonBody,
                                                      )!
                                                    : 'No'
                                              ],
                                            ),
                                            wrapped: false,
                                          ),
                                        ].divide(SizedBox(height: 12.0)),
                                      ),
                                    ].divide(SizedBox(height: 16.0)),
                                  ),
                                ),
                              ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                FFButtonWidget(
                                  onPressed: () async {
                                    FFAppState().isUpdateYN = 0;
                                    safeSetState(() {});
                                    Navigator.pop(context);
                                  },
                                  text: 'Cancel',
                                  options: FFButtonOptions(
                                    height: 40.0,
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 0.0, 16.0, 0.0),
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    color: Color(0xFFFB2818),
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
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                    elevation: 0.0,
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                                if (FFAppState().isUpdateYN == 0)
                                  Builder(
                                    builder: (context) => FFButtonWidget(
                                      onPressed: () async {
                                        if (_model.formKey.currentState ==
                                                null ||
                                            !_model.formKey.currentState!
                                                .validate()) {
                                          return;
                                        }
                                        if (_model.dropDowncomponentTypeValue ==
                                            null) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'Component Type is required',
                                                style: TextStyle(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                ),
                                              ),
                                              duration:
                                                  Duration(milliseconds: 4000),
                                              backgroundColor:
                                                  Color(0xFF39D2C0),
                                            ),
                                          );
                                          return;
                                        }
                                        _model.apiResultPayComponent =
                                            await VistoraApiGroup
                                                .addUpdatePayComponentCall
                                                .call(
                                          corpId: FFAppState().CorpId,
                                          puid: FFAppState().PublicUid,
                                          componentName: _model
                                              .textFieldcomponentNameTextController
                                              .text,
                                          componentType:
                                              _model.dropDowncomponentTypeValue,
                                          payType:
                                              _model.choiceChipspayTypeValue,
                                          paymentInterval: _model
                                              .choiceChipspaymentIntervalValue,
                                          isPartOfCtcYn:
                                              _model.checkboxisPartOfCtcYnValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          isPartOfGrossYn:
                                              _model.checkboxisPartOfGrossYnValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          isIncludedInSalaryYn:
                                              _model.checkboxisIncludedInSalaryYnValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          paymentNature: _model
                                              .choiceChipspaymentNatureValue,
                                          rqstVariableTypeEmpYn:
                                              _model.checkboxrqstVariableTypeEmpYnValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          rqstVariableTypeManagerYn:
                                              _model.checkboxrqstVariableTypeManagerYnValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          rqstVariableTypeHrYn:
                                              _model.checkboxrqstVariableTypeHrYnValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          isVariableAttachmentRequiredYn:
                                              _model.choiceChipsisVariableAttachmentRequiredYnValue ==
                                                      'Yes'
                                                  ? 1
                                                  : 0,
                                          isProratedByPaidDaysYn:
                                              _model.choiceChipsisProratedByPaidDaysYnValue ==
                                                      'Yes'
                                                  ? 1
                                                  : 0,
                                          arrearApplicableYn:
                                              _model.choiceChipsarrearApplicableYnValue ==
                                                      'Yes'
                                                  ? 1
                                                  : 0,
                                          processInJoiningMonthYn:
                                              _model.choiceChipsprocessInJoiningMonthYnValue ==
                                                      'Yes'
                                                  ? 1
                                                  : 0,
                                          processInSettlementMonthYn:
                                              _model.choiceChipsprocessInSettlementMonthYnValue ==
                                                      'Yes'
                                                  ? 1
                                                  : 0,
                                          pfYn: _model.checkboxpfYnValue == true
                                              ? 1
                                              : 0,
                                          ptYn: _model.checkboxptYnValue == true
                                              ? 1
                                              : 0,
                                          employeeStateInsuranceYn:
                                              _model.checkboxemployeeStateInsuranceYnValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          isIncludedForEsiCheck:
                                              _model.checkboxisIncludedForEsiCheckValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          bonusYn:
                                              _model.checkboxbonusYnValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          isIncludedForBonusCheck:
                                              _model.checkboxisIncludedForBonusCheckValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          labourWelfareFundYn:
                                              _model.checkboxlabourWelfareFundYnValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          gratuityYn:
                                              _model.checkboxgratuityYnValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          leaveEncashmentYn:
                                              _model.checkboxleaveEncashmentYnValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          roundOffConfiguration: _model
                                              .dropDownroundOffConfigurationValue,
                                          isShownOnSalarySlip: _model
                                              .choiceChipsisShownOnSalarySlipValue,
                                          isShownOnSalaryRegister: _model
                                              .choiceChipsisShownOnSalaryRegisterValue,
                                          isShownRateOnSalarySlip: _model
                                              .choiceChipsisShownRateOnSalarySlipValue,
                                          salaryRegisterSortOrder: _model
                                              .textFieldsalaryRegisterSortOrderTextController
                                              .text,
                                          taxConfigurationType: _model
                                              .dropDowntaxConfigurationTypeValue,
                                          nonTaxableLimit:
                                              valueOrDefault<String>(
                                            _model
                                                .textFieldnonTaxableLimitTextController
                                                .text,
                                            '0',
                                          ),
                                          taxComputationMethodType: _model
                                              .choiceChipstaxComputationMethodTypeValue,
                                          mapIncomeToSectionType: _model
                                              .dropDownmapIncomeToSectionTypeValue,
                                          isIncludeInFBPBasket: _model
                                              .choiceChipsisIncludeInFBPBasketValue,
                                        );

                                        if ((_model.apiResultPayComponent
                                                ?.succeeded ??
                                            true)) {
                                          await showDialog(
                                            context: context,
                                            builder: (dialogContext) {
                                              return Dialog(
                                                elevation: 0,
                                                insetPadding: EdgeInsets.zero,
                                                backgroundColor:
                                                    Colors.transparent,
                                                alignment: AlignmentDirectional(
                                                        0.0, 0.0)
                                                    .resolve(Directionality.of(
                                                        context)),
                                                child: Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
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
                                                backgroundColor:
                                                    Colors.transparent,
                                                alignment: AlignmentDirectional(
                                                        0.0, 0.0)
                                                    .resolve(Directionality.of(
                                                        context)),
                                                child: Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          0.35,
                                                  child:
                                                      ErrorMessageComponentWidget(),
                                                ),
                                              );
                                            },
                                          );

                                          await showDialog(
                                            context: context,
                                            builder: (alertDialogContext) {
                                              return AlertDialog(
                                                title: Text('Alert!'),
                                                content: Text(VistoraApiGroup
                                                    .addUpdatePayComponentCall
                                                    .message(
                                                  (_model.apiResultPayComponent
                                                          ?.jsonBody ??
                                                      ''),
                                                )!),
                                                actions: [
                                                  TextButton(
                                                    onPressed: () =>
                                                        Navigator.pop(
                                                            alertDialogContext),
                                                    child: Text('Ok'),
                                                  ),
                                                ],
                                              );
                                            },
                                          );
                                        }

                                        safeSetState(() {});
                                      },
                                      text: 'Add',
                                      icon: Icon(
                                        Icons.add,
                                        size: 15.0,
                                      ),
                                      options: FFButtonOptions(
                                        height: 40.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: Color(0xFF4FD718),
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
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontStyle,
                                            ),
                                        elevation: 0.0,
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                    ),
                                  ),
                                if (FFAppState().isUpdateYN == 1)
                                  Builder(
                                    builder: (context) => FFButtonWidget(
                                      onPressed: () async {
                                        _model.apiResultPayComponenUpdate =
                                            await VistoraApiGroup
                                                .addUpdatePayComponentCall
                                                .call(
                                          corpId: FFAppState().CorpId,
                                          puid: FFAppState().PublicUid,
                                          componentName: _model
                                              .textFieldcomponentNameTextController
                                              .text,
                                          componentType:
                                              _model.dropDowncomponentTypeValue,
                                          payType:
                                              _model.choiceChipspayTypeValue,
                                          paymentInterval: _model
                                              .choiceChipspaymentIntervalValue,
                                          isPartOfCtcYn:
                                              _model.checkboxisPartOfCtcYnValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          isPartOfGrossYn:
                                              _model.checkboxisPartOfGrossYnValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          isIncludedInSalaryYn:
                                              _model.checkboxisIncludedInSalaryYnValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          paymentNature: _model
                                              .choiceChipspaymentNatureValue,
                                          rqstVariableTypeEmpYn:
                                              _model.checkboxrqstVariableTypeEmpYnValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          rqstVariableTypeManagerYn:
                                              _model.checkboxrqstVariableTypeManagerYnValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          rqstVariableTypeHrYn:
                                              _model.checkboxrqstVariableTypeHrYnValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          isVariableAttachmentRequiredYn:
                                              _model.choiceChipsisVariableAttachmentRequiredYnValue ==
                                                      'Yes'
                                                  ? 1
                                                  : 0,
                                          isProratedByPaidDaysYn:
                                              _model.choiceChipsisProratedByPaidDaysYnValue ==
                                                      'Yes'
                                                  ? 1
                                                  : 0,
                                          arrearApplicableYn:
                                              _model.choiceChipsarrearApplicableYnValue ==
                                                      'Yes'
                                                  ? 1
                                                  : 0,
                                          processInJoiningMonthYn:
                                              _model.choiceChipsprocessInJoiningMonthYnValue ==
                                                      'Yes'
                                                  ? 1
                                                  : 0,
                                          processInSettlementMonthYn:
                                              _model.choiceChipsprocessInSettlementMonthYnValue ==
                                                      'Yes'
                                                  ? 1
                                                  : 0,
                                          pfYn: _model.checkboxpfYnValue == true
                                              ? 1
                                              : 0,
                                          ptYn: _model.checkboxptYnValue == true
                                              ? 1
                                              : 0,
                                          employeeStateInsuranceYn:
                                              _model.checkboxemployeeStateInsuranceYnValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          isIncludedForEsiCheck:
                                              _model.checkboxisIncludedForEsiCheckValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          bonusYn:
                                              _model.checkboxbonusYnValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          isIncludedForBonusCheck:
                                              _model.checkboxisIncludedForBonusCheckValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          labourWelfareFundYn:
                                              _model.checkboxlabourWelfareFundYnValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          gratuityYn:
                                              _model.checkboxgratuityYnValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          leaveEncashmentYn:
                                              _model.checkboxleaveEncashmentYnValue ==
                                                      true
                                                  ? 1
                                                  : 0,
                                          roundOffConfiguration: _model
                                              .dropDownroundOffConfigurationValue,
                                          isShownOnSalarySlip: _model
                                              .choiceChipsisShownOnSalarySlipValue,
                                          isShownOnSalaryRegister: _model
                                              .choiceChipsisShownOnSalaryRegisterValue,
                                          isShownRateOnSalarySlip: _model
                                              .choiceChipsisShownRateOnSalarySlipValue,
                                          salaryRegisterSortOrder: _model
                                              .textFieldsalaryRegisterSortOrderTextController
                                              .text,
                                          taxConfigurationType: _model
                                              .dropDowntaxConfigurationTypeValue,
                                          nonTaxableLimit:
                                              valueOrDefault<String>(
                                            _model
                                                .textFieldnonTaxableLimitTextController
                                                .text,
                                            '0',
                                          ),
                                          taxComputationMethodType: _model
                                              .choiceChipstaxComputationMethodTypeValue,
                                          mapIncomeToSectionType: _model
                                              .dropDownmapIncomeToSectionTypeValue,
                                          isIncludeInFBPBasket: _model
                                              .choiceChipsisIncludeInFBPBasketValue,
                                        );

                                        if ((_model.apiResultPayComponenUpdate
                                                ?.succeeded ??
                                            true)) {
                                          await showDialog(
                                            context: context,
                                            builder: (dialogContext) {
                                              return Dialog(
                                                elevation: 0,
                                                insetPadding: EdgeInsets.zero,
                                                backgroundColor:
                                                    Colors.transparent,
                                                alignment: AlignmentDirectional(
                                                        0.0, 0.0)
                                                    .resolve(Directionality.of(
                                                        context)),
                                                child: Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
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
                                                backgroundColor:
                                                    Colors.transparent,
                                                alignment: AlignmentDirectional(
                                                        0.0, 0.0)
                                                    .resolve(Directionality.of(
                                                        context)),
                                                child: Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          0.35,
                                                  child:
                                                      ErrorMessageComponentWidget(),
                                                ),
                                              );
                                            },
                                          );

                                          await showDialog(
                                            context: context,
                                            builder: (alertDialogContext) {
                                              return AlertDialog(
                                                title: Text('Alert!'),
                                                content: Text(VistoraApiGroup
                                                    .addUpdatePayComponentCall
                                                    .message(
                                                  (_model.apiResultPayComponenUpdate
                                                          ?.jsonBody ??
                                                      ''),
                                                )!),
                                                actions: [
                                                  TextButton(
                                                    onPressed: () =>
                                                        Navigator.pop(
                                                            alertDialogContext),
                                                    child: Text('Ok'),
                                                  ),
                                                ],
                                              );
                                            },
                                          );
                                        }

                                        Navigator.pop(context);
                                        FFAppState().isUpdateYN = 0;
                                        safeSetState(() {});

                                        safeSetState(() {});
                                      },
                                      text: 'Update',
                                      icon: Icon(
                                        Icons.update_sharp,
                                        size: 15.0,
                                      ),
                                      options: FFButtonOptions(
                                        height: 40.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: Color(0xFFF46E1C),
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
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontStyle,
                                            ),
                                        elevation: 0.0,
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                    ),
                                  ),
                              ].divide(SizedBox(width: 10.0)),
                            ),
                          ].divide(SizedBox(height: 20.0)),
                        ),
                      ),
                    ].divide(SizedBox(height: 24.0)),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
