import '/backend/api_requests/api_calls.dart';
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
import 'leave_type_settings_model.dart';
export 'leave_type_settings_model.dart';

/// Design a visually appealing and colorful "Leave Type" component with the
/// following sections and fields:
///
/// 🟢 Section: Eligibility
/// Heading: "Eligibility"
/// Subtitle: "Who is eligible for this leave?"
/// Checkbox with label: "Applicable to ESI/NON ESI / BOTH"
/// Options (choice chips): ESI, NON ESI, BOTH, N/A
/// Checkbox with label: "Applicable to Employee Status"
/// Options: PROBATION, CONFIRMED, RESIGNED, N/A
/// Checkbox with label: "Applicable to Gender"
/// Options: MALE, FEMALE, N/A
/// 🟢 Section: Credit Rule
/// Heading: "Credit Rule"
/// Label: "When do you want this leave to be credited?"
/// Choice chips: MONTHLY, QUARTERLY, HALF YEARLY, YEARLY, NEXT YEAR, NONE
/// Label: "Do you want to give additional leave balance on joining?"
/// Choice chips: YES, NO
/// Label: "Do you want to round off number of leaves credited?"
/// Choice chips: YES, NO
/// Label: "Do you want to lapse leave balance before crediting leave for the
/// next cycle?"
/// Choice chips: YES, NO
/// Label: "Do you want to credit leave if resignation is pending?"
/// Choice chips: YES, NO
/// 🟢 Section: Request
/// Heading: "Request"
/// Label: "Can employee request half-day leave?"
/// Choice chips: YES, NO
/// Label: "Can employee request this leave type?"
/// Choice chips: YES, NO
/// Label: "Max requests allowed in a tenure?"
/// Choice chips: Any Number, Specific
/// If Specific, show TextField for number input
/// Repeat same structure for:
/// "...in a year?"
/// "...in a month?"
/// "Minimum leaves required to request this leave?"
/// "Maximum continuous leaves allowed?"
/// "Max leaves allowed in a year?"
/// "Max leaves allowed in a month?"
/// Label: "Is backdated leave allowed?"
/// Choice chips: YES, NO
/// If YES, show TextField: "Days allowed for backdated leave"
/// Label: "How many days prior should leave be requested?"
/// Choice chips: Any Number, Specific
/// If Specific, show TextField
/// Repeat same logic for:
/// "Is employee allowed future-dated leave?"
/// "Is manager allowed future-dated leave?"
/// "Is HR allowed future-dated leave?"
/// "Is manager allowed backdated leave?"
/// "Is HR allowed backdated leave?"
/// Label: "Is document required for leave?"
/// Choice chips: YES, NO
/// If YES, show TextField: "Number of leaves requiring document"
/// Label: "Can leave be requested after attendance processing?"
/// Choice chips: YES, NO
/// Label: "Restrict leave request if resignation pending?"
/// Choice chips: YES, NO
/// Label: "Disallow leave requests for specific period after joining?"
/// Choice chips: None, Specific Days, Exclude Joining Month
/// If selected, show TextField: "Enter number of days"
/// Optional Checkbox: "Exclude absent days?"
/// 🟢 Section: Availment
/// Heading: "Availment"
/// Label: "Is leave limited to specific employee status?"
/// Choice chips: YES, NO
/// If YES, show checkboxes: PROBATION, CONFIRMED, RESIGNED
/// Label: "This leave is applicable for:"
/// Choice chips: ESI, NON ESI, BOTH
/// Checkbox: "Applicable to Gender"
/// Multi-checkboxes: MALE, FEMALE, OTHER
/// Checkbox: "Enable leave for birthday?"
/// If checked, show:
/// TextField: "Days before birthday leave can be availed"
/// TextField: "Days after birthday leave can be availed"
/// Checkbox: "Enable leave for wedding anniversary?"
/// If checked, show:
/// TextField: "Days before wedding anniversary leave can be availed"
/// TextField: "Days after wedding anniversary leave can be availed"
/// 🟢 Section: Balance
/// Heading: "Balance"
/// Label: "Allow advance balance?"
/// Choice chips: YES, NO
/// If YES, show TextField: "Advance balance limit"
/// Label: "Disallow clubbing with other leave types?"
/// Choice chips: YES, NO
/// If YES, show dropdown with multi-select: CASUAL LEAVE, CASUAL
/// LEAVE-DESTMET
/// Label: "Allow leave donation?"
/// Choice chips: YES, NO
/// If YES, show checkboxes: Employee, Manager, HR, and TextField: "Max leaves
/// donated per year"
/// 🟢 Section: Carry Forward
/// Heading: "Carry Forward"
/// Label: "Max leaves that can be carried forward?"
/// Choice chips: ZERO, ALL, SPECIFIC
/// If SPECIFIC, show TextField
/// Label: "Carry forward type?"
/// Choice chips: MANUAL, AUTO
/// With optional TextField: "No.
///
/// of days"
/// Label: "Allow using this year’s balance in next cycle?"
/// Choice chips: YES, NO
/// If YES, show TextField: "Balance limit for next year"
/// Label: "Allow cancelling applied backdated leave post carry forward?"
/// Choice chips: YES, NO
/// Label: "Allow applying backdated leave post carry forward?"
/// Choice chips: YES, NO
/// Label: "Send carry forward alert before cycle ends?"
/// Choice chips: YES, NO
/// If YES, show:
/// TextField: "Days before cycle end"
/// TextField: "Custom alert message"
/// 🟢 Section: Penalty
/// Heading: "Penalty"
/// Label: "Include weekly off as leave?"
/// Choice chips: YES, NO
/// Label: "Mark week off after complete week’s leave as leave?"
/// Choice chips: YES, NO
/// If YES, ask: "How many days prior should request be submitted?"
/// Choice chips: Anyday, Specific
/// If Specific, show TextField
/// Label: "Include holiday as leave?"
/// Choice chips: YES, NO
/// Label: "Mark week off and holiday before/after leave also as leave?"
/// Choice chips: YES, NO
/// If YES, show TextField: "No. of days before leave must be submitted"
class LeaveTypeSettingsWidget extends StatefulWidget {
  const LeaveTypeSettingsWidget({super.key});

  @override
  State<LeaveTypeSettingsWidget> createState() =>
      _LeaveTypeSettingsWidgetState();
}

class _LeaveTypeSettingsWidgetState extends State<LeaveTypeSettingsWidget> {
  late LeaveTypeSettingsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LeaveTypeSettingsModel());

    _model.textFieldEmpMaxNoRqstTenureFocusNode ??= FocusNode();

    _model.textFieldEmpMaxNoRqstYearFocusNode ??= FocusNode();

    _model.textFieldEmpMaxNoRqstMonthFocusNode ??= FocusNode();

    _model.textFieldempMinNoLeaveRequiredToRqstFocusNode ??= FocusNode();

    _model.textFieldmaxNoContionousLeaveAllowedNoFocusNode ??= FocusNode();

    _model.textFieldmaxNoLeavesYearlyFocusNode ??= FocusNode();

    _model.textFieldmaxNoLeavesMonthlyFocusNode ??= FocusNode();

    _model.textFieldempBackDtdLeaveNoFocusNode ??= FocusNode();

    _model.textFieldminDaysAdvncLeaveRqstNoFocusNode ??= FocusNode();

    _model.textFieldmngrBackDtdLeaveNoFocusNode ??= FocusNode();

    _model.textFieldhrBackDtdLeaveNoFocusNode ??= FocusNode();

    _model.textFielddocRequiredForLeavesNoAboveFocusNode ??= FocusNode();

    _model.textFieldrestrictLeaveRqstAftrJoiningForSpecicPeriodDaysNoFocusNode ??=
        FocusNode();

    _model.textFieldbirthdayLeaveAdvanceDaysFocusNode ??= FocusNode();

    _model.textFieldbirthdayLeavePostDaysFocusNode ??= FocusNode();

    _model.textFieldweedingAnniversaryLeaveAdvanceDaysFocusNode ??= FocusNode();

    _model.textFieldweddingAnniversaryLeavePostDaysFocusNode ??= FocusNode();

    _model.textFieldadvanceBalanceLimitFocusNode ??= FocusNode();

    _model.textFieldmaxAnnualLeaveDonationFocusNode ??= FocusNode();

    _model.textFieldmaxCarryForwardLeavesBalanceFocusNode ??= FocusNode();

    _model.textFieldcarryForwardMethodDaysFocusNode ??= FocusNode();

    _model.textFieldnextYearBalanceUsageOfCrntYearLimitFocusNode ??=
        FocusNode();

    _model.textFieldnoOfDaysToSendAlertBeforeExpiryFocusNode ??= FocusNode();

    _model.textFieldalertMessageFocusNode ??= FocusNode();

    _model.textFieldadvanceSubmissionDaysBeforeToExcludeWeeklyOffFocusNode ??=
        FocusNode();

    _model.textFieldadvanceSubmissionDaysBeforeToExcludeWeekoffAndHolidayFocusNode ??=
        FocusNode();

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

    return FutureBuilder<ApiCallResponse>(
      future: FFAppState().queryCacheLeaveTypeFullConfiguration(
        requestFn: () =>
            VistoraApiGroup.fetchLeaveTypeFullConfigurationByPuidCall.call(
          puid: FFAppState().PublicUid,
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
        final containerFetchLeaveTypeFullConfigurationByPuidResponse =
            snapshot.data!;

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
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Leave Type Configuration',
                      style:
                          FlutterFlowTheme.of(context).headlineMedium.override(
                                font: GoogleFonts.interTight(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .headlineMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineMedium
                                      .fontStyle,
                                ),
                                color: FlutterFlowTheme.of(context).primary,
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context).accent2,
                              borderRadius: BorderRadius.circular(12.0),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context).secondary,
                                width: 1.0,
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(15.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '🟢 Eligibility',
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
                                          color: Color(0xFF14181B),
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
                                  Text(
                                    'Who is eligible for this leave?',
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
                                          color: Color(0xFF1B1B1B),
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
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Applicable to ESI/NON ESI / BOTH',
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
                                              color: Color(0xFF1B1B1B),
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
                                      FlutterFlowChoiceChips(
                                        options: [
                                          ChipData('ESI'),
                                          ChipData('NON ESI'),
                                          ChipData('BOTH'),
                                          ChipData('N/A')
                                        ],
                                        onChanged: (val) => safeSetState(() =>
                                            _model.choiceChipsapplicabilityTypeValue =
                                                val?.firstOrNull),
                                        selectedChipStyle: ChipStyle(
                                          backgroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .primary,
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
                                                    FlutterFlowTheme.of(context)
                                                        .info,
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
                                          iconColor: Color(0xFF14181B),
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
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
                                                color: Color(0xFF1B1B1B),
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                          iconColor: Color(0xFF1B1B1B),
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        chipSpacing: 8.0,
                                        rowSpacing: 8.0,
                                        multiselect: false,
                                        initialized: _model
                                                .choiceChipsapplicabilityTypeValue !=
                                            null,
                                        alignment: WrapAlignment.start,
                                        controller: _model
                                                .choiceChipsapplicabilityTypeValueController ??=
                                            FormFieldController<List<String>>(
                                          [
                                            (FFAppState().isUpdateYN == 1) &&
                                                    (VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .status(
                                                          containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                              .jsonBody,
                                                        ) ==
                                                        true)
                                                ? VistoraApiGroup
                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                    .applicabilityType(
                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                        .jsonBody,
                                                  )!
                                                : 'ESI'
                                          ],
                                        ),
                                        wrapped: true,
                                      ),
                                    ].divide(SizedBox(height: 8.0)),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Applicable to Employee Status',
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
                                              color: Color(0xFF1B1B1B),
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
                                      FlutterFlowChoiceChips(
                                        options: [
                                          ChipData('PROBATION'),
                                          ChipData('CONFIRMED'),
                                          ChipData('RESIGNED'),
                                          ChipData('N/A')
                                        ],
                                        onChanged: (val) => safeSetState(() =>
                                            _model.choiceChipsapplicabledEmployeeStatusValue =
                                                val?.firstOrNull),
                                        selectedChipStyle: ChipStyle(
                                          backgroundColor: Color(0xFFF2A787),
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
                                                    FlutterFlowTheme.of(context)
                                                        .info,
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
                                          iconColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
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
                                                color: Color(0xFF1B1B1B),
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                          iconColor: Color(0xFF14181B),
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        chipSpacing: 8.0,
                                        rowSpacing: 8.0,
                                        multiselect: false,
                                        initialized: _model
                                                .choiceChipsapplicabledEmployeeStatusValue !=
                                            null,
                                        alignment: WrapAlignment.start,
                                        controller: _model
                                                .choiceChipsapplicabledEmployeeStatusValueController ??=
                                            FormFieldController<List<String>>(
                                          [
                                            (FFAppState().isUpdateYN == 1) &&
                                                    (VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .status(
                                                          containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                              .jsonBody,
                                                        ) ==
                                                        true)
                                                ? VistoraApiGroup
                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                    .applicabledEmployeeStatus(
                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                        .jsonBody,
                                                  )!
                                                : 'PROBATION'
                                          ],
                                        ),
                                        wrapped: true,
                                      ),
                                    ].divide(SizedBox(height: 8.0)),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Applicable to Gender',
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
                                              color: Color(0xFF1B1B1B),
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
                                      FlutterFlowChoiceChips(
                                        options: [
                                          ChipData('MALE'),
                                          ChipData('FEMALE'),
                                          ChipData('TRANSGENDER'),
                                          ChipData('ALL'),
                                          ChipData('N/A')
                                        ],
                                        onChanged: (val) => safeSetState(() =>
                                            _model.choiceChipsapplicabledGenderValue =
                                                val?.firstOrNull),
                                        selectedChipStyle: ChipStyle(
                                          backgroundColor: Color(0xFF39D2C0),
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
                                                    FlutterFlowTheme.of(context)
                                                        .info,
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
                                          iconColor: Color(0xFF14181B),
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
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
                                                color: Color(0xFF1B1B1B),
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                          iconColor: Color(0xFF14181B),
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        chipSpacing: 8.0,
                                        rowSpacing: 8.0,
                                        multiselect: false,
                                        initialized: _model
                                                .choiceChipsapplicabledGenderValue !=
                                            null,
                                        alignment: WrapAlignment.start,
                                        controller: _model
                                                .choiceChipsapplicabledGenderValueController ??=
                                            FormFieldController<List<String>>(
                                          [
                                            (FFAppState().isUpdateYN == 1) &&
                                                    (VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .status(
                                                          containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                              .jsonBody,
                                                        ) ==
                                                        true)
                                                ? VistoraApiGroup
                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                    .applicabledGender(
                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                        .jsonBody,
                                                  )!
                                                : 'MALE'
                                          ],
                                        ),
                                        wrapped: true,
                                      ),
                                    ].divide(SizedBox(height: 8.0)),
                                  ),
                                ].divide(SizedBox(height: 12.0)),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context).accent1,
                              borderRadius: BorderRadius.circular(12.0),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context).primary,
                                width: 1.0,
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  8.0, 8.0, 8.0, 8.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '🟢 Credit Rule',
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
                                          color: Color(0xFF14181B),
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
                                        'When do you want this leave to be credited?',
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
                                              color: Color(0xFF1B1B1B),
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
                                      FlutterFlowChoiceChips(
                                        options: [
                                          ChipData('MONTHLY'),
                                          ChipData('QUARTERLY'),
                                          ChipData('HALF YEARLY'),
                                          ChipData('YEARLY'),
                                          ChipData('NEXT YEAR'),
                                          ChipData('NONE')
                                        ],
                                        onChanged: (val) => safeSetState(() =>
                                            _model.choiceChipsleaveCreditedTypeValue =
                                                val?.firstOrNull),
                                        selectedChipStyle: ChipStyle(
                                          backgroundColor: Color(0xFF4B39EF),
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
                                                    FlutterFlowTheme.of(context)
                                                        .info,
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
                                          iconColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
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
                                                color: Color(0xFF1B1B1B),
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                          iconColor: Color(0xFF1B1B1B),
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        chipSpacing: 8.0,
                                        rowSpacing: 8.0,
                                        multiselect: false,
                                        initialized: _model
                                                .choiceChipsleaveCreditedTypeValue !=
                                            null,
                                        alignment: WrapAlignment.start,
                                        controller: _model
                                                .choiceChipsleaveCreditedTypeValueController ??=
                                            FormFieldController<List<String>>(
                                          [
                                            (FFAppState().isUpdateYN == 1) &&
                                                    (VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .status(
                                                          containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                              .jsonBody,
                                                        ) ==
                                                        true)
                                                ? VistoraApiGroup
                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                    .leaveCreditedType(
                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                        .jsonBody,
                                                  )!
                                                : 'MONTHLY'
                                          ],
                                        ),
                                        wrapped: true,
                                      ),
                                    ].divide(SizedBox(height: 8.0)),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Do you want to give additional leave balance on joining?',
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
                                              color: Color(0xFF1B1B1B),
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
                                      FlutterFlowChoiceChips(
                                        options: [
                                          ChipData('YES'),
                                          ChipData('NO')
                                        ],
                                        onChanged: (val) => safeSetState(() =>
                                            _model.choiceChipsallowAdditionalLeaveOnJoinValue =
                                                val?.firstOrNull),
                                        selectedChipStyle: ChipStyle(
                                          backgroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .success,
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
                                                    FlutterFlowTheme.of(context)
                                                        .info,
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
                                          iconColor: Color(0xFF14181B),
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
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
                                                color: Color(0xFF1B1B1B),
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                          iconColor: Color(0xFF1B1B1B),
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        chipSpacing: 8.0,
                                        rowSpacing: 8.0,
                                        multiselect: false,
                                        initialized: _model
                                                .choiceChipsallowAdditionalLeaveOnJoinValue !=
                                            null,
                                        alignment: WrapAlignment.start,
                                        controller: _model
                                                .choiceChipsallowAdditionalLeaveOnJoinValueController ??=
                                            FormFieldController<List<String>>(
                                          [
                                            (FFAppState().isUpdateYN == 1) &&
                                                    (VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .status(
                                                          containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                              .jsonBody,
                                                        ) ==
                                                        true)
                                                ? VistoraApiGroup
                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                    .allowAdditionalLeaveOnJoin(
                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                        .jsonBody,
                                                  )!
                                                : 'YES'
                                          ],
                                        ),
                                        wrapped: true,
                                      ),
                                    ].divide(SizedBox(height: 8.0)),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Do you want to round off number of leaves credited?',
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
                                              color: Color(0xFF1B1B1B),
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
                                      FlutterFlowChoiceChips(
                                        options: [
                                          ChipData('YES'),
                                          ChipData('NO')
                                        ],
                                        onChanged: (val) => safeSetState(() =>
                                            _model.choiceChipsroundOffCreditedLeavesValue =
                                                val?.firstOrNull),
                                        selectedChipStyle: ChipStyle(
                                          backgroundColor: Color(0xFF249689),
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
                                                    FlutterFlowTheme.of(context)
                                                        .info,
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
                                          iconColor: Color(0xFF14181B),
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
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
                                                color: Color(0xFF1B1B1B),
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                          iconColor: Color(0xFF14181B),
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        chipSpacing: 8.0,
                                        rowSpacing: 8.0,
                                        multiselect: false,
                                        initialized: _model
                                                .choiceChipsroundOffCreditedLeavesValue !=
                                            null,
                                        alignment: WrapAlignment.start,
                                        controller: _model
                                                .choiceChipsroundOffCreditedLeavesValueController ??=
                                            FormFieldController<List<String>>(
                                          [
                                            (FFAppState().isUpdateYN == 1) &&
                                                    (VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .status(
                                                          containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                              .jsonBody,
                                                        ) ==
                                                        true)
                                                ? VistoraApiGroup
                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                    .roundOffCreditedLeaves(
                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                        .jsonBody,
                                                  )!
                                                : 'YES'
                                          ],
                                        ),
                                        wrapped: true,
                                      ),
                                    ].divide(SizedBox(height: 8.0)),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Do you want to lapse leave balance before crediting leave for the next cycle?',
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
                                              color: Color(0xFF1B1B1B),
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
                                      FlutterFlowChoiceChips(
                                        options: [
                                          ChipData('YES'),
                                          ChipData('NO')
                                        ],
                                        onChanged: (val) => safeSetState(() =>
                                            _model.choiceChipslapseLeaveYnValue =
                                                val?.firstOrNull),
                                        selectedChipStyle: ChipStyle(
                                          backgroundColor: Color(0xFF249689),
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
                                                    FlutterFlowTheme.of(context)
                                                        .info,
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
                                          iconColor: Color(0xFF14181B),
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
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
                                                color: Color(0xFF1B1B1B),
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                          iconColor: Color(0xFF14181B),
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        chipSpacing: 8.0,
                                        rowSpacing: 8.0,
                                        multiselect: false,
                                        initialized: _model
                                                .choiceChipslapseLeaveYnValue !=
                                            null,
                                        alignment: WrapAlignment.start,
                                        controller: _model
                                                .choiceChipslapseLeaveYnValueController ??=
                                            FormFieldController<List<String>>(
                                          [
                                            (FFAppState().isUpdateYN == 1) &&
                                                    (VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .status(
                                                          containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                              .jsonBody,
                                                        ) ==
                                                        true)
                                                ? VistoraApiGroup
                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                    .lapseLeaveYn(
                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                        .jsonBody,
                                                  )!
                                                : 'YES'
                                          ],
                                        ),
                                        wrapped: true,
                                      ),
                                    ].divide(SizedBox(height: 8.0)),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Do you want to credit leave if resignation is pending?',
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
                                              color: Color(0xFF1B1B1B),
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
                                      FlutterFlowChoiceChips(
                                        options: [
                                          ChipData('YES'),
                                          ChipData('NO')
                                        ],
                                        onChanged: (val) => safeSetState(() =>
                                            _model.choiceChipscreditLeaveIfResignationPendingYnValue =
                                                val?.firstOrNull),
                                        selectedChipStyle: ChipStyle(
                                          backgroundColor: Color(0xFF249689),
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
                                                    FlutterFlowTheme.of(context)
                                                        .info,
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
                                          iconColor: Color(0xFF14181B),
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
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
                                                color: Color(0xFF1B1B1B),
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                          iconColor: Color(0xFF14181B),
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        chipSpacing: 8.0,
                                        rowSpacing: 8.0,
                                        multiselect: false,
                                        initialized: _model
                                                .choiceChipscreditLeaveIfResignationPendingYnValue !=
                                            null,
                                        alignment: WrapAlignment.start,
                                        controller: _model
                                                .choiceChipscreditLeaveIfResignationPendingYnValueController ??=
                                            FormFieldController<List<String>>(
                                          [
                                            (FFAppState().isUpdateYN == 1) &&
                                                    (VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .status(
                                                          containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                              .jsonBody,
                                                        ) ==
                                                        true)
                                                ? VistoraApiGroup
                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                    .creditLeaveIfResignationPendingYn(
                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                        .jsonBody,
                                                  )!
                                                : 'YES'
                                          ],
                                        ),
                                        wrapped: true,
                                      ),
                                    ].divide(SizedBox(height: 8.0)),
                                  ),
                                ].divide(SizedBox(height: 12.0)),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          child: Container(
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context).accent3,
                              borderRadius: BorderRadius.circular(12.0),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context).tertiary,
                                width: 1.0,
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '🟢   Request',
                                    textAlign: TextAlign.start,
                                    style: FlutterFlowTheme.of(context)
                                        .headlineMedium
                                        .override(
                                          font: GoogleFonts.interTight(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .headlineMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .headlineMedium
                                                    .fontStyle,
                                          ),
                                          color: Colors.black,
                                          fontSize: 18.0,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .headlineMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .headlineMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Can employee request for half-day leave for this leave type?',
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
                                          ),
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('YES'),
                                              ChipData('NO')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipsempHalfDayLeaveRqstYNValue =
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
                                                        fontSize: 14.0,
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
                                                  BorderRadius.circular(8.0),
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
                                                        fontSize: 14.0,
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
                                                  BorderRadius.circular(8.0),
                                            ),
                                            chipSpacing: 12.0,
                                            rowSpacing: 8.0,
                                            multiselect: false,
                                            initialized: _model
                                                    .choiceChipsempHalfDayLeaveRqstYNValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipsempHalfDayLeaveRqstYNValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchLeaveTypeFullConfigurationByPuidCall
                                                                .status(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            true)
                                                    ? VistoraApiGroup
                                                        .fetchLeaveTypeFullConfigurationByPuidCall
                                                        .empHalfDayLeaveRqstYN(
                                                        containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                            .jsonBody,
                                                      )!
                                                    : 'YES'
                                              ],
                                            ),
                                            wrapped: true,
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Can employee request this type of leave?',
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
                                          ),
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('YES'),
                                              ChipData('NO')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipsempLeaveRqstYNValue =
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
                                                        fontSize: 14.0,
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
                                                  BorderRadius.circular(8.0),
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
                                                        fontSize: 14.0,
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
                                                  BorderRadius.circular(8.0),
                                            ),
                                            chipSpacing: 12.0,
                                            rowSpacing: 8.0,
                                            multiselect: false,
                                            initialized: _model
                                                    .choiceChipsempLeaveRqstYNValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipsempLeaveRqstYNValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchLeaveTypeFullConfigurationByPuidCall
                                                                .status(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            true)
                                                    ? VistoraApiGroup
                                                        .fetchLeaveTypeFullConfigurationByPuidCall
                                                        .empLeaveRqstYN(
                                                        containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                            .jsonBody,
                                                      )!
                                                    : 'YES'
                                              ],
                                            ),
                                            wrapped: true,
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Maximum number of requests an employee can apply in a tenure?',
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
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              FlutterFlowChoiceChips(
                                                options: [
                                                  ChipData('Any Number'),
                                                  ChipData('Specific')
                                                ],
                                                onChanged: (val) =>
                                                    safeSetState(() => _model
                                                            .choiceChipsempMaxRqstTenureTypeValue =
                                                        val?.firstOrNull),
                                                selectedChipStyle: ChipStyle(
                                                  backgroundColor:
                                                      Color(0xFF4B39EF),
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                unselectedChipStyle: ChipStyle(
                                                  backgroundColor: Colors.white,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                chipSpacing: 12.0,
                                                rowSpacing: 8.0,
                                                multiselect: false,
                                                initialized: _model
                                                        .choiceChipsempMaxRqstTenureTypeValue !=
                                                    null,
                                                alignment: WrapAlignment.start,
                                                controller: _model
                                                        .choiceChipsempMaxRqstTenureTypeValueController ??=
                                                    FormFieldController<
                                                        List<String>>(
                                                  [
                                                    (FFAppState().isUpdateYN ==
                                                                1) &&
                                                            (VistoraApiGroup
                                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                                    .status(
                                                                  containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                true)
                                                        ? VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .empMaxRqstTenureType(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          )!
                                                        : 'Any Number'
                                                  ],
                                                ),
                                                wrapped: true,
                                              ),
                                              Flexible(
                                                child: Container(
                                                  width: 200.0,
                                                  child: TextFormField(
                                                    controller: _model
                                                            .textFieldEmpMaxNoRqstTenureTextController ??=
                                                        TextEditingController(
                                                      text: (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchLeaveTypeFullConfigurationByPuidCall
                                                                      .status(
                                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  true)
                                                          ? VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .empMaxNoRqstTenure(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            )
                                                          : '0',
                                                    ),
                                                    focusNode: _model
                                                        .textFieldEmpMaxNoRqstTenureFocusNode,
                                                    autofocus: false,
                                                    obscureText: false,
                                                    decoration: InputDecoration(
                                                      labelText:
                                                          'Enter number of requests',
                                                      hintStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyLarge
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontStyle,
                                                                ),
                                                                color: Color(
                                                                    0xFF14181B),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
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
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0xFFE0E3E7),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      errorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedErrorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      filled: true,
                                                      fillColor: Colors.white,
                                                    ),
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
                                                    keyboardType:
                                                        TextInputType.number,
                                                    validator: _model
                                                        .textFieldEmpMaxNoRqstTenureTextControllerValidator
                                                        .asValidator(context),
                                                  ),
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 10.0)),
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Maximum number of requests in a year?',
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
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              FlutterFlowChoiceChips(
                                                options: [
                                                  ChipData('Any Number'),
                                                  ChipData('Specific')
                                                ],
                                                onChanged: (val) =>
                                                    safeSetState(() => _model
                                                            .choiceChipsempMaxRqstYearTypeValue =
                                                        val?.firstOrNull),
                                                selectedChipStyle: ChipStyle(
                                                  backgroundColor:
                                                      Color(0xFF4B39EF),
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                unselectedChipStyle: ChipStyle(
                                                  backgroundColor: Colors.white,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                chipSpacing: 12.0,
                                                rowSpacing: 8.0,
                                                multiselect: false,
                                                initialized: _model
                                                        .choiceChipsempMaxRqstYearTypeValue !=
                                                    null,
                                                alignment: WrapAlignment.start,
                                                controller: _model
                                                        .choiceChipsempMaxRqstYearTypeValueController ??=
                                                    FormFieldController<
                                                        List<String>>(
                                                  [
                                                    (FFAppState().isUpdateYN ==
                                                                1) &&
                                                            (VistoraApiGroup
                                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                                    .status(
                                                                  containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                true)
                                                        ? VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .empMaxRqstYearType(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          )!
                                                        : 'Any Number'
                                                  ],
                                                ),
                                                wrapped: true,
                                              ),
                                              Container(
                                                width: 200.0,
                                                child: TextFormField(
                                                  controller: _model
                                                          .textFieldEmpMaxNoRqstYearTextController ??=
                                                      TextEditingController(
                                                    text: (FFAppState()
                                                                    .isUpdateYN ==
                                                                1) &&
                                                            (VistoraApiGroup
                                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                                    .status(
                                                                  containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                true)
                                                        ? VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .empMaxNoRqstYear(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          )
                                                        : '0',
                                                  ),
                                                  focusNode: _model
                                                      .textFieldEmpMaxNoRqstYearFocusNode,
                                                  autofocus: false,
                                                  obscureText: false,
                                                  decoration: InputDecoration(
                                                    labelText:
                                                        'Enter number of requests',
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
                                                    fillColor: Colors.white,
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
                                                  keyboardType:
                                                      TextInputType.number,
                                                  validator: _model
                                                      .textFieldEmpMaxNoRqstYearTextControllerValidator
                                                      .asValidator(context),
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 10.0)),
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Maximum number of requests in a month?',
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
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              FlutterFlowChoiceChips(
                                                options: [
                                                  ChipData('Any Number'),
                                                  ChipData('Specific')
                                                ],
                                                onChanged: (val) =>
                                                    safeSetState(() => _model
                                                            .choiceChipsempMaxRqstMonthTypeValue =
                                                        val?.firstOrNull),
                                                selectedChipStyle: ChipStyle(
                                                  backgroundColor:
                                                      Color(0xFF4B39EF),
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                unselectedChipStyle: ChipStyle(
                                                  backgroundColor: Colors.white,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                chipSpacing: 12.0,
                                                rowSpacing: 8.0,
                                                multiselect: false,
                                                initialized: _model
                                                        .choiceChipsempMaxRqstMonthTypeValue !=
                                                    null,
                                                alignment: WrapAlignment.start,
                                                controller: _model
                                                        .choiceChipsempMaxRqstMonthTypeValueController ??=
                                                    FormFieldController<
                                                        List<String>>(
                                                  [
                                                    (FFAppState().isUpdateYN ==
                                                                1) &&
                                                            (VistoraApiGroup
                                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                                    .status(
                                                                  containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                true)
                                                        ? VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .empMaxRqstMonthType(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          )!
                                                        : 'Any Number'
                                                  ],
                                                ),
                                                wrapped: true,
                                              ),
                                              Container(
                                                width: 200.0,
                                                child: TextFormField(
                                                  controller: _model
                                                          .textFieldEmpMaxNoRqstMonthTextController ??=
                                                      TextEditingController(
                                                    text: (FFAppState()
                                                                    .isUpdateYN ==
                                                                1) &&
                                                            (VistoraApiGroup
                                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                                    .status(
                                                                  containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                true)
                                                        ? VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .empMaxNoRqstMonth(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          )
                                                        : '0',
                                                  ),
                                                  focusNode: _model
                                                      .textFieldEmpMaxNoRqstMonthFocusNode,
                                                  autofocus: false,
                                                  obscureText: false,
                                                  decoration: InputDecoration(
                                                    labelText:
                                                        'Enter number of requests',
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
                                                    fillColor: Colors.white,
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
                                                  keyboardType:
                                                      TextInputType.number,
                                                  cursorColor:
                                                      Color(0xFF161616),
                                                  validator: _model
                                                      .textFieldEmpMaxNoRqstMonthTextControllerValidator
                                                      .asValidator(context),
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 10.0)),
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Minimum number of leaves required to request this leave type?',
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
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              FlutterFlowChoiceChips(
                                                options: [
                                                  ChipData('Any Number'),
                                                  ChipData('Specific')
                                                ],
                                                onChanged: (val) =>
                                                    safeSetState(() => _model
                                                            .choiceChipsempMinLeaveRequiredToRqstTypeValue =
                                                        val?.firstOrNull),
                                                selectedChipStyle: ChipStyle(
                                                  backgroundColor:
                                                      Color(0xFF4B39EF),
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                unselectedChipStyle: ChipStyle(
                                                  backgroundColor: Colors.white,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                chipSpacing: 12.0,
                                                rowSpacing: 8.0,
                                                multiselect: false,
                                                initialized: _model
                                                        .choiceChipsempMinLeaveRequiredToRqstTypeValue !=
                                                    null,
                                                alignment: WrapAlignment.start,
                                                controller: _model
                                                        .choiceChipsempMinLeaveRequiredToRqstTypeValueController ??=
                                                    FormFieldController<
                                                        List<String>>(
                                                  [
                                                    (FFAppState().isUpdateYN ==
                                                                1) &&
                                                            (VistoraApiGroup
                                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                                    .status(
                                                                  containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                true)
                                                        ? VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .empMinLeaveRequiredToRqstType(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          )!
                                                        : 'Any Number'
                                                  ],
                                                ),
                                                wrapped: true,
                                              ),
                                              Flexible(
                                                child: Container(
                                                  width: 200.0,
                                                  child: TextFormField(
                                                    controller: _model
                                                            .textFieldempMinNoLeaveRequiredToRqstTextController ??=
                                                        TextEditingController(
                                                      text: (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchLeaveTypeFullConfigurationByPuidCall
                                                                      .status(
                                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  true)
                                                          ? VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .empMinNoLeaveRequiredToRqst(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            )
                                                          : '0',
                                                    ),
                                                    focusNode: _model
                                                        .textFieldempMinNoLeaveRequiredToRqstFocusNode,
                                                    autofocus: false,
                                                    obscureText: false,
                                                    decoration: InputDecoration(
                                                      labelText:
                                                          'Enter number of leaves',
                                                      hintStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyLarge
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontStyle,
                                                                ),
                                                                color: Color(
                                                                    0xFF14181B),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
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
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0xFFE0E3E7),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      errorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedErrorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      filled: true,
                                                      fillColor: Colors.white,
                                                    ),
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
                                                    keyboardType:
                                                        TextInputType.number,
                                                    cursorColor:
                                                        Color(0xFF0F0F0F),
                                                    validator: _model
                                                        .textFieldempMinNoLeaveRequiredToRqstTextControllerValidator
                                                        .asValidator(context),
                                                  ),
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 10.0)),
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Maximum number of continuous leaves allowed?',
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
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              FlutterFlowChoiceChips(
                                                options: [
                                                  ChipData('Any Number'),
                                                  ChipData('Specific')
                                                ],
                                                onChanged: (val) =>
                                                    safeSetState(() => _model
                                                            .choiceChipsmaxNoContiniousLeaveAllowedTypeValue =
                                                        val?.firstOrNull),
                                                selectedChipStyle: ChipStyle(
                                                  backgroundColor:
                                                      Color(0xFF4B39EF),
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                unselectedChipStyle: ChipStyle(
                                                  backgroundColor: Colors.white,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondaryText,
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                chipSpacing: 12.0,
                                                rowSpacing: 8.0,
                                                multiselect: false,
                                                initialized: _model
                                                        .choiceChipsmaxNoContiniousLeaveAllowedTypeValue !=
                                                    null,
                                                alignment: WrapAlignment.start,
                                                controller: _model
                                                        .choiceChipsmaxNoContiniousLeaveAllowedTypeValueController ??=
                                                    FormFieldController<
                                                        List<String>>(
                                                  [
                                                    (FFAppState().isUpdateYN ==
                                                                1) &&
                                                            (VistoraApiGroup
                                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                                    .status(
                                                                  containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                true)
                                                        ? VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .maxNoContiniousLeaveAllowedType(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          )!
                                                        : 'Any Number'
                                                  ],
                                                ),
                                                wrapped: true,
                                              ),
                                              Flexible(
                                                child: Container(
                                                  width: 200.0,
                                                  child: TextFormField(
                                                    controller: _model
                                                            .textFieldmaxNoContionousLeaveAllowedNoTextController ??=
                                                        TextEditingController(
                                                      text: (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchLeaveTypeFullConfigurationByPuidCall
                                                                      .status(
                                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  true)
                                                          ? VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .maxNoContionousLeaveAllowedNo(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            )
                                                          : '0',
                                                    ),
                                                    focusNode: _model
                                                        .textFieldmaxNoContionousLeaveAllowedNoFocusNode,
                                                    autofocus: false,
                                                    obscureText: false,
                                                    decoration: InputDecoration(
                                                      labelText:
                                                          'Enter number of leaves',
                                                      hintStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyLarge
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontStyle,
                                                                ),
                                                                color: Color(
                                                                    0xFF14181B),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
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
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0xFFE0E3E7),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      errorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedErrorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      filled: true,
                                                      fillColor: Colors.white,
                                                    ),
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
                                                    keyboardType:
                                                        TextInputType.number,
                                                    validator: _model
                                                        .textFieldmaxNoContionousLeaveAllowedNoTextControllerValidator
                                                        .asValidator(context),
                                                  ),
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 10.0)),
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Maximum number of leaves per year?',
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
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              FlutterFlowChoiceChips(
                                                options: [
                                                  ChipData('Any Number'),
                                                  ChipData('Specific')
                                                ],
                                                onChanged: (val) =>
                                                    safeSetState(() => _model
                                                            .choiceChipsmaxNoLeavesYearlyTypeValue =
                                                        val?.firstOrNull),
                                                selectedChipStyle: ChipStyle(
                                                  backgroundColor:
                                                      Color(0xFF4B39EF),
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                unselectedChipStyle: ChipStyle(
                                                  backgroundColor: Colors.white,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                chipSpacing: 12.0,
                                                rowSpacing: 8.0,
                                                multiselect: false,
                                                initialized: _model
                                                        .choiceChipsmaxNoLeavesYearlyTypeValue !=
                                                    null,
                                                alignment: WrapAlignment.start,
                                                controller: _model
                                                        .choiceChipsmaxNoLeavesYearlyTypeValueController ??=
                                                    FormFieldController<
                                                        List<String>>(
                                                  [
                                                    (FFAppState().isUpdateYN ==
                                                                1) &&
                                                            (VistoraApiGroup
                                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                                    .status(
                                                                  containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                true)
                                                        ? VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .maxNoLeavesYearlyType(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          )!
                                                        : 'Any Number'
                                                  ],
                                                ),
                                                wrapped: true,
                                              ),
                                              Flexible(
                                                child: Container(
                                                  width: 200.0,
                                                  child: TextFormField(
                                                    controller: _model
                                                            .textFieldmaxNoLeavesYearlyTextController ??=
                                                        TextEditingController(
                                                      text: (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchLeaveTypeFullConfigurationByPuidCall
                                                                      .status(
                                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  true)
                                                          ? VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .maxNoLeavesYearly(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            )
                                                          : '0',
                                                    ),
                                                    focusNode: _model
                                                        .textFieldmaxNoLeavesYearlyFocusNode,
                                                    autofocus: false,
                                                    obscureText: false,
                                                    decoration: InputDecoration(
                                                      labelText:
                                                          'Enter number of leaves',
                                                      hintStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyLarge
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontStyle,
                                                                ),
                                                                color: Color(
                                                                    0xFF14181B),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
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
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0xFFE0E3E7),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      errorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedErrorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      filled: true,
                                                      fillColor: Colors.white,
                                                    ),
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
                                                    keyboardType:
                                                        TextInputType.number,
                                                    validator: _model
                                                        .textFieldmaxNoLeavesYearlyTextControllerValidator
                                                        .asValidator(context),
                                                  ),
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 10.0)),
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Maximum number of leaves per month?',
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
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              FlutterFlowChoiceChips(
                                                options: [
                                                  ChipData('Any Number'),
                                                  ChipData('Specific')
                                                ],
                                                onChanged: (val) =>
                                                    safeSetState(() => _model
                                                            .choiceChipsmaxNoLeavesMonthlyTypeValue =
                                                        val?.firstOrNull),
                                                selectedChipStyle: ChipStyle(
                                                  backgroundColor:
                                                      Color(0xFF4B39EF),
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                unselectedChipStyle: ChipStyle(
                                                  backgroundColor: Colors.white,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                chipSpacing: 12.0,
                                                rowSpacing: 8.0,
                                                multiselect: false,
                                                initialized: _model
                                                        .choiceChipsmaxNoLeavesMonthlyTypeValue !=
                                                    null,
                                                alignment: WrapAlignment.start,
                                                controller: _model
                                                        .choiceChipsmaxNoLeavesMonthlyTypeValueController ??=
                                                    FormFieldController<
                                                        List<String>>(
                                                  [
                                                    (FFAppState().isUpdateYN ==
                                                                1) &&
                                                            (VistoraApiGroup
                                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                                    .status(
                                                                  containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                true)
                                                        ? VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .maxNoLeavesMonthlyType(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          )!
                                                        : 'Any Number'
                                                  ],
                                                ),
                                                wrapped: true,
                                              ),
                                              Flexible(
                                                child: Container(
                                                  width: 200.0,
                                                  child: TextFormField(
                                                    controller: _model
                                                            .textFieldmaxNoLeavesMonthlyTextController ??=
                                                        TextEditingController(
                                                      text: (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchLeaveTypeFullConfigurationByPuidCall
                                                                      .status(
                                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  true)
                                                          ? VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .maxNoLeavesMonthly(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            )
                                                          : '0',
                                                    ),
                                                    focusNode: _model
                                                        .textFieldmaxNoLeavesMonthlyFocusNode,
                                                    autofocus: false,
                                                    obscureText: false,
                                                    decoration: InputDecoration(
                                                      labelText:
                                                          'Enter number of leaves',
                                                      hintStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyLarge
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontStyle,
                                                                ),
                                                                color: Color(
                                                                    0xFF14181B),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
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
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0xFFE0E3E7),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      errorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedErrorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      filled: true,
                                                      fillColor: Colors.white,
                                                    ),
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
                                                    keyboardType:
                                                        TextInputType.number,
                                                    validator: _model
                                                        .textFieldmaxNoLeavesMonthlyTextControllerValidator
                                                        .asValidator(context),
                                                  ),
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 10.0)),
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Is employee allowed to apply backdated leave?',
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
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              FlutterFlowChoiceChips(
                                                options: [
                                                  ChipData('YES'),
                                                  ChipData('NO')
                                                ],
                                                onChanged: (val) =>
                                                    safeSetState(() => _model
                                                            .choiceChipsempBackDtdLeaveYnValue =
                                                        val?.firstOrNull),
                                                selectedChipStyle: ChipStyle(
                                                  backgroundColor:
                                                      Color(0xFF4B39EF),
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                unselectedChipStyle: ChipStyle(
                                                  backgroundColor: Colors.white,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                chipSpacing: 12.0,
                                                rowSpacing: 8.0,
                                                multiselect: false,
                                                initialized: _model
                                                        .choiceChipsempBackDtdLeaveYnValue !=
                                                    null,
                                                alignment: WrapAlignment.start,
                                                controller: _model
                                                        .choiceChipsempBackDtdLeaveYnValueController ??=
                                                    FormFieldController<
                                                        List<String>>(
                                                  [
                                                    (FFAppState().isUpdateYN ==
                                                                1) &&
                                                            (VistoraApiGroup
                                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                                    .status(
                                                                  containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                true)
                                                        ? VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .empBackDtdLeaveYn(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          )!
                                                        : 'YES'
                                                  ],
                                                ),
                                                wrapped: true,
                                              ),
                                              Flexible(
                                                child: Container(
                                                  width: 290.0,
                                                  child: TextFormField(
                                                    controller: _model
                                                            .textFieldempBackDtdLeaveNoTextController ??=
                                                        TextEditingController(
                                                      text: (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchLeaveTypeFullConfigurationByPuidCall
                                                                      .status(
                                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  true)
                                                          ? VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .empBackDtdLeaveNo(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            )
                                                          : '0',
                                                    ),
                                                    focusNode: _model
                                                        .textFieldempBackDtdLeaveNoFocusNode,
                                                    autofocus: false,
                                                    obscureText: false,
                                                    decoration: InputDecoration(
                                                      labelText:
                                                          'No. of days allowed for backdated leave',
                                                      hintStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyLarge
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontStyle,
                                                                ),
                                                                color: Color(
                                                                    0xFF14181B),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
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
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0xFFE0E3E7),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      errorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedErrorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      filled: true,
                                                      fillColor: Colors.white,
                                                    ),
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
                                                    keyboardType:
                                                        TextInputType.number,
                                                    validator: _model
                                                        .textFieldempBackDtdLeaveNoTextControllerValidator
                                                        .asValidator(context),
                                                  ),
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 10.0)),
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Minimum days in advance leave must be requested?',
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
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              FlutterFlowChoiceChips(
                                                options: [
                                                  ChipData('Any Number'),
                                                  ChipData('Specific')
                                                ],
                                                onChanged: (val) =>
                                                    safeSetState(() => _model
                                                            .choiceChipsminDaysAdvncLeaveRqstTypeValue =
                                                        val?.firstOrNull),
                                                selectedChipStyle: ChipStyle(
                                                  backgroundColor:
                                                      Color(0xFF4B39EF),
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                unselectedChipStyle: ChipStyle(
                                                  backgroundColor: Colors.white,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                chipSpacing: 12.0,
                                                rowSpacing: 8.0,
                                                multiselect: false,
                                                initialized: _model
                                                        .choiceChipsminDaysAdvncLeaveRqstTypeValue !=
                                                    null,
                                                alignment: WrapAlignment.start,
                                                controller: _model
                                                        .choiceChipsminDaysAdvncLeaveRqstTypeValueController ??=
                                                    FormFieldController<
                                                        List<String>>(
                                                  [
                                                    (FFAppState().isUpdateYN ==
                                                                1) &&
                                                            (VistoraApiGroup
                                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                                    .status(
                                                                  containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                true)
                                                        ? VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .minDaysAdvncLeaveRqstType(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          )!
                                                        : 'Any Number'
                                                  ],
                                                ),
                                                wrapped: true,
                                              ),
                                              Flexible(
                                                child: Container(
                                                  width: 200.0,
                                                  child: TextFormField(
                                                    controller: _model
                                                            .textFieldminDaysAdvncLeaveRqstNoTextController ??=
                                                        TextEditingController(
                                                      text: (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchLeaveTypeFullConfigurationByPuidCall
                                                                      .status(
                                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  true)
                                                          ? VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .minDaysAdvncLeaveRqstNo(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            )
                                                          : '0',
                                                    ),
                                                    focusNode: _model
                                                        .textFieldminDaysAdvncLeaveRqstNoFocusNode,
                                                    autofocus: false,
                                                    obscureText: false,
                                                    decoration: InputDecoration(
                                                      labelText:
                                                          'Enter number of days',
                                                      hintStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyLarge
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontStyle,
                                                                ),
                                                                color: Color(
                                                                    0xFF14181B),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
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
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0xFFE0E3E7),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      errorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedErrorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      filled: true,
                                                      fillColor: Colors.white,
                                                    ),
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
                                                    keyboardType:
                                                        TextInputType.number,
                                                    validator: _model
                                                        .textFieldminDaysAdvncLeaveRqstNoTextControllerValidator
                                                        .asValidator(context),
                                                  ),
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 10.0)),
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Is employee allowed to apply future-dated leave?',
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
                                          ),
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('YES'),
                                              ChipData('NO')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipsempFutureDtdLeaveYnValue =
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
                                                        fontSize: 14.0,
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
                                                  BorderRadius.circular(8.0),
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondaryText,
                                                        fontSize: 14.0,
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
                                                  BorderRadius.circular(8.0),
                                            ),
                                            chipSpacing: 12.0,
                                            rowSpacing: 8.0,
                                            multiselect: false,
                                            initialized: _model
                                                    .choiceChipsempFutureDtdLeaveYnValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipsempFutureDtdLeaveYnValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchLeaveTypeFullConfigurationByPuidCall
                                                                .status(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            true)
                                                    ? VistoraApiGroup
                                                        .fetchLeaveTypeFullConfigurationByPuidCall
                                                        .empFutureDtdLeaveYn(
                                                        containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                            .jsonBody,
                                                      )!
                                                    : 'YES'
                                              ],
                                            ),
                                            wrapped: true,
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Is manager allowed to apply future-dated leave?',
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
                                          ),
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('YES'),
                                              ChipData('NO')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipsmngrFutureDtdLeaveYnValue =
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
                                                        fontSize: 14.0,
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
                                                  BorderRadius.circular(8.0),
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
                                                        fontSize: 14.0,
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
                                                  BorderRadius.circular(8.0),
                                            ),
                                            chipSpacing: 12.0,
                                            rowSpacing: 8.0,
                                            multiselect: false,
                                            initialized: _model
                                                    .choiceChipsmngrFutureDtdLeaveYnValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipsmngrFutureDtdLeaveYnValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchLeaveTypeFullConfigurationByPuidCall
                                                                .status(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            true)
                                                    ? VistoraApiGroup
                                                        .fetchLeaveTypeFullConfigurationByPuidCall
                                                        .mngrFutureDtdLeaveYn(
                                                        containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                            .jsonBody,
                                                      )!
                                                    : 'YES'
                                              ],
                                            ),
                                            wrapped: true,
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Is HR allowed to apply future-dated leave?',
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
                                          ),
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('YES'),
                                              ChipData('NO')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipshrFutureDtdLeaveYnValue =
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
                                                        fontSize: 14.0,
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
                                                  BorderRadius.circular(8.0),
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
                                                        fontSize: 14.0,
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
                                                  BorderRadius.circular(8.0),
                                            ),
                                            chipSpacing: 12.0,
                                            rowSpacing: 8.0,
                                            multiselect: false,
                                            initialized: _model
                                                    .choiceChipshrFutureDtdLeaveYnValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipshrFutureDtdLeaveYnValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchLeaveTypeFullConfigurationByPuidCall
                                                                .status(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            true)
                                                    ? VistoraApiGroup
                                                        .fetchLeaveTypeFullConfigurationByPuidCall
                                                        .hrFutureDtdLeaveYn(
                                                        containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                            .jsonBody,
                                                      )!
                                                    : 'YES'
                                              ],
                                            ),
                                            wrapped: true,
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Is manager allowed to apply backdated leave?',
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
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              FlutterFlowChoiceChips(
                                                options: [
                                                  ChipData('YES'),
                                                  ChipData('NO')
                                                ],
                                                onChanged: (val) =>
                                                    safeSetState(() => _model
                                                            .choiceChipsmngrBackDtdLeaveYnValue =
                                                        val?.firstOrNull),
                                                selectedChipStyle: ChipStyle(
                                                  backgroundColor:
                                                      Color(0xFF4B39EF),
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                unselectedChipStyle: ChipStyle(
                                                  backgroundColor: Colors.white,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                chipSpacing: 12.0,
                                                rowSpacing: 8.0,
                                                multiselect: false,
                                                initialized: _model
                                                        .choiceChipsmngrBackDtdLeaveYnValue !=
                                                    null,
                                                alignment: WrapAlignment.start,
                                                controller: _model
                                                        .choiceChipsmngrBackDtdLeaveYnValueController ??=
                                                    FormFieldController<
                                                        List<String>>(
                                                  [
                                                    (FFAppState().isUpdateYN ==
                                                                1) &&
                                                            (VistoraApiGroup
                                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                                    .status(
                                                                  containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                true)
                                                        ? VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .mngrBackDtdLeaveYn(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          )!
                                                        : 'YES'
                                                  ],
                                                ),
                                                wrapped: true,
                                              ),
                                              Flexible(
                                                child: Container(
                                                  width: 290.0,
                                                  child: TextFormField(
                                                    controller: _model
                                                            .textFieldmngrBackDtdLeaveNoTextController ??=
                                                        TextEditingController(
                                                      text: (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchLeaveTypeFullConfigurationByPuidCall
                                                                      .status(
                                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  true)
                                                          ? VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .mngrBackDtdLeaveNo(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            )
                                                          : '0',
                                                    ),
                                                    focusNode: _model
                                                        .textFieldmngrBackDtdLeaveNoFocusNode,
                                                    autofocus: false,
                                                    obscureText: false,
                                                    decoration: InputDecoration(
                                                      labelText:
                                                          'No. of days allowed for backdated leave',
                                                      hintStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyLarge
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontStyle,
                                                                ),
                                                                color: Color(
                                                                    0xFF14181B),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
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
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0xFFE0E3E7),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      errorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedErrorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      filled: true,
                                                      fillColor: Colors.white,
                                                    ),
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
                                                    keyboardType:
                                                        TextInputType.number,
                                                    validator: _model
                                                        .textFieldmngrBackDtdLeaveNoTextControllerValidator
                                                        .asValidator(context),
                                                  ),
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 10.0)),
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Is HR allowed to apply backdated leave?',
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
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              FlutterFlowChoiceChips(
                                                options: [
                                                  ChipData('YES'),
                                                  ChipData('NO')
                                                ],
                                                onChanged: (val) =>
                                                    safeSetState(() => _model
                                                            .choiceChipshrBackDtdLeaveYnValue =
                                                        val?.firstOrNull),
                                                selectedChipStyle: ChipStyle(
                                                  backgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                unselectedChipStyle: ChipStyle(
                                                  backgroundColor: Colors.white,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                chipSpacing: 12.0,
                                                rowSpacing: 8.0,
                                                multiselect: false,
                                                initialized: _model
                                                        .choiceChipshrBackDtdLeaveYnValue !=
                                                    null,
                                                alignment: WrapAlignment.start,
                                                controller: _model
                                                        .choiceChipshrBackDtdLeaveYnValueController ??=
                                                    FormFieldController<
                                                        List<String>>(
                                                  [
                                                    (FFAppState().isUpdateYN ==
                                                                1) &&
                                                            (VistoraApiGroup
                                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                                    .status(
                                                                  containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                true)
                                                        ? VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .hrBackDtdLeaveYn(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          )!
                                                        : 'YES'
                                                  ],
                                                ),
                                                wrapped: true,
                                              ),
                                              Flexible(
                                                child: Container(
                                                  width: 290.0,
                                                  child: TextFormField(
                                                    controller: _model
                                                            .textFieldhrBackDtdLeaveNoTextController ??=
                                                        TextEditingController(
                                                      text: (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchLeaveTypeFullConfigurationByPuidCall
                                                                      .status(
                                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  true)
                                                          ? VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .hrBackDtdLeaveNo(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            )
                                                          : '0',
                                                    ),
                                                    focusNode: _model
                                                        .textFieldhrBackDtdLeaveNoFocusNode,
                                                    autofocus: false,
                                                    obscureText: false,
                                                    decoration: InputDecoration(
                                                      labelText:
                                                          'No. of days allowed for backdated leave',
                                                      hintStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyLarge
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontStyle,
                                                                ),
                                                                color: Color(
                                                                    0xFF14181B),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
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
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0xFFE0E3E7),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      errorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedErrorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      filled: true,
                                                      fillColor: Colors.white,
                                                    ),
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
                                                    keyboardType:
                                                        TextInputType.number,
                                                    validator: _model
                                                        .textFieldhrBackDtdLeaveNoTextControllerValidator
                                                        .asValidator(context),
                                                  ),
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 10.0)),
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Is document required for leave application?',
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
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              FlutterFlowChoiceChips(
                                                options: [
                                                  ChipData('YES'),
                                                  ChipData('NO')
                                                ],
                                                onChanged: (val) =>
                                                    safeSetState(() => _model
                                                            .choiceChipsleaveApplctnDocRequiredYnValue =
                                                        val?.firstOrNull),
                                                selectedChipStyle: ChipStyle(
                                                  backgroundColor:
                                                      Color(0xFF4B39EF),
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                unselectedChipStyle: ChipStyle(
                                                  backgroundColor: Colors.white,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                chipSpacing: 12.0,
                                                rowSpacing: 8.0,
                                                multiselect: false,
                                                initialized: _model
                                                        .choiceChipsleaveApplctnDocRequiredYnValue !=
                                                    null,
                                                alignment: WrapAlignment.start,
                                                controller: _model
                                                        .choiceChipsleaveApplctnDocRequiredYnValueController ??=
                                                    FormFieldController<
                                                        List<String>>(
                                                  [
                                                    (FFAppState().isUpdateYN ==
                                                                1) &&
                                                            (VistoraApiGroup
                                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                                    .status(
                                                                  containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                true)
                                                        ? VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .leaveApplctnDocRequiredYn(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          )!
                                                        : 'YES'
                                                  ],
                                                ),
                                                wrapped: true,
                                              ),
                                              Flexible(
                                                child: Container(
                                                  width: 340.0,
                                                  child: TextFormField(
                                                    controller: _model
                                                            .textFielddocRequiredForLeavesNoAboveTextController ??=
                                                        TextEditingController(
                                                      text: (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchLeaveTypeFullConfigurationByPuidCall
                                                                      .status(
                                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  true)
                                                          ? VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .docRequiredForLeavesNoAbove(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            )
                                                          : '0',
                                                    ),
                                                    focusNode: _model
                                                        .textFielddocRequiredForLeavesNoAboveFocusNode,
                                                    autofocus: false,
                                                    obscureText: false,
                                                    decoration: InputDecoration(
                                                      labelText:
                                                          'No. of leaves after which document is required',
                                                      hintStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyLarge
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontStyle,
                                                                ),
                                                                color: Color(
                                                                    0xFF14181B),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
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
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0xFFE0E3E7),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      errorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedErrorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      filled: true,
                                                      fillColor: Colors.white,
                                                    ),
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
                                                    keyboardType:
                                                        TextInputType.number,
                                                    validator: _model
                                                        .textFielddocRequiredForLeavesNoAboveTextControllerValidator
                                                        .asValidator(context),
                                                  ),
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 10.0)),
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Can user raise leave request after attendance is processed?',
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
                                          ),
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('YES'),
                                              ChipData('NO')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipsraiseLeaveRqstAftrAttdncProcessedYnValue =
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
                                                        fontSize: 14.0,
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
                                                  BorderRadius.circular(8.0),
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
                                                        fontSize: 14.0,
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
                                                  BorderRadius.circular(8.0),
                                            ),
                                            chipSpacing: 12.0,
                                            rowSpacing: 8.0,
                                            multiselect: false,
                                            initialized: _model
                                                    .choiceChipsraiseLeaveRqstAftrAttdncProcessedYnValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipsraiseLeaveRqstAftrAttdncProcessedYnValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchLeaveTypeFullConfigurationByPuidCall
                                                                .status(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            true)
                                                    ? VistoraApiGroup
                                                        .fetchLeaveTypeFullConfigurationByPuidCall
                                                        .raiseLeaveRqstAftrAttdncProcessedYn(
                                                        containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                            .jsonBody,
                                                      )!
                                                    : 'YES'
                                              ],
                                            ),
                                            wrapped: true,
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Restrict leave requests if resignation is pending?',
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
                                          ),
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('YES'),
                                              ChipData('NO')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipsrestrictLeaveRqstOnPendingResignationYnValue =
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
                                                        fontSize: 14.0,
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
                                                  BorderRadius.circular(8.0),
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
                                                        fontSize: 14.0,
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
                                                  BorderRadius.circular(8.0),
                                            ),
                                            chipSpacing: 12.0,
                                            rowSpacing: 8.0,
                                            multiselect: false,
                                            initialized: _model
                                                    .choiceChipsrestrictLeaveRqstOnPendingResignationYnValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipsrestrictLeaveRqstOnPendingResignationYnValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchLeaveTypeFullConfigurationByPuidCall
                                                                .status(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            true)
                                                    ? VistoraApiGroup
                                                        .fetchLeaveTypeFullConfigurationByPuidCall
                                                        .restrictLeaveRqstOnPendingResignationYn(
                                                        containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                            .jsonBody,
                                                      )!
                                                    : 'YES'
                                              ],
                                            ),
                                            wrapped: true,
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Restrict leave request for a specific period after joining?',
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
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              FlutterFlowChoiceChips(
                                                options: [
                                                  ChipData('None'),
                                                  ChipData('Specific Days'),
                                                  ChipData(
                                                      'Exclude Joining Month')
                                                ],
                                                onChanged: (val) =>
                                                    safeSetState(() => _model
                                                            .choiceChipsrestrictLeaveRqstAftrJoiningForSpecicPeriodTypeValue =
                                                        val?.firstOrNull),
                                                selectedChipStyle: ChipStyle(
                                                  backgroundColor:
                                                      Color(0xFF4B39EF),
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                unselectedChipStyle: ChipStyle(
                                                  backgroundColor: Colors.white,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                        fontSize: 14.0,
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                chipSpacing: 12.0,
                                                rowSpacing: 8.0,
                                                multiselect: false,
                                                initialized: _model
                                                        .choiceChipsrestrictLeaveRqstAftrJoiningForSpecicPeriodTypeValue !=
                                                    null,
                                                alignment: WrapAlignment.start,
                                                controller: _model
                                                        .choiceChipsrestrictLeaveRqstAftrJoiningForSpecicPeriodTypeValueController ??=
                                                    FormFieldController<
                                                        List<String>>(
                                                  [
                                                    (FFAppState().isUpdateYN ==
                                                                1) &&
                                                            (VistoraApiGroup
                                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                                    .status(
                                                                  containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                true)
                                                        ? VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .restrictLeaveRqstAftrJoiningForSpecicPeriodType(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          )!
                                                        : 'None'
                                                  ],
                                                ),
                                                wrapped: true,
                                              ),
                                              Flexible(
                                                child: Container(
                                                  width: 200.0,
                                                  child: TextFormField(
                                                    controller: _model
                                                            .textFieldrestrictLeaveRqstAftrJoiningForSpecicPeriodDaysNoTextController ??=
                                                        TextEditingController(
                                                      text: (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchLeaveTypeFullConfigurationByPuidCall
                                                                      .status(
                                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  true)
                                                          ? VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .restrictLeaveRqstAftrJoiningForSpecicPeriodDaysNo(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            )
                                                          : '0',
                                                    ),
                                                    focusNode: _model
                                                        .textFieldrestrictLeaveRqstAftrJoiningForSpecicPeriodDaysNoFocusNode,
                                                    autofocus: false,
                                                    obscureText: false,
                                                    decoration: InputDecoration(
                                                      labelText:
                                                          'Enter number of days',
                                                      hintStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyLarge
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontStyle,
                                                                ),
                                                                color: Color(
                                                                    0xFF14181B),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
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
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0xFFE0E3E7),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      errorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedErrorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      filled: true,
                                                      fillColor: Colors.white,
                                                    ),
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
                                                    keyboardType:
                                                        TextInputType.number,
                                                    validator: _model
                                                        .textFieldrestrictLeaveRqstAftrJoiningForSpecicPeriodDaysNoTextControllerValidator
                                                        .asValidator(context),
                                                  ),
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 10.0)),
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
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .accent2,
                                                ),
                                                child: Checkbox(
                                                  value: _model
                                                      .checkboxexcludeAbsentDaysYnValue ??= (FFAppState()
                                                              .isUpdateYN ==
                                                          1) &&
                                                      (VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .status(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          ) ==
                                                          true) &&
                                                      (VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .excludeAbsentDaysYn(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          ) ==
                                                          1),
                                                  onChanged: (newValue) async {
                                                    safeSetState(() => _model
                                                            .checkboxexcludeAbsentDaysYnValue =
                                                        newValue!);
                                                  },
                                                  side: (FlutterFlowTheme.of(
                                                                  context)
                                                              .accent2 !=
                                                          null)
                                                      ? BorderSide(
                                                          width: 2,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .accent2!,
                                                        )
                                                      : null,
                                                  activeColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                ),
                                              ),
                                              Text(
                                                'Do you want to exclude absent days?',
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
                                              ),
                                            ].divide(SizedBox(width: 8.0)),
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                    ].divide(SizedBox(height: 16.0)),
                                  ),
                                ].divide(SizedBox(height: 20.0)),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0xFFFFFFFC), Color(0xFFFFD8B5)],
                                stops: [0.0, 1.0],
                                begin: AlignmentDirectional(0.0, -1.0),
                                end: AlignmentDirectional(0, 1.0),
                              ),
                              borderRadius: BorderRadius.circular(12.0),
                              border: Border.all(
                                color: Color(0xFF39D2C0),
                                width: 1.0,
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 16.0, 16.0, 16.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '🟢  Availment',
                                    style: FlutterFlowTheme.of(context)
                                        .headlineMedium
                                        .override(
                                          font: GoogleFonts.interTight(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .headlineMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .headlineMedium
                                                    .fontStyle,
                                          ),
                                          color: Colors.black,
                                          fontSize: 18.0,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .headlineMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .headlineMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Is this leave applicable to only specific employee status?',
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
                                      FlutterFlowChoiceChips(
                                        options: [
                                          ChipData('YES'),
                                          ChipData('NO')
                                        ],
                                        onChanged: (val) => safeSetState(() =>
                                            _model.choiceChipsspecificEmpStatusLeaveApplicableYnValue =
                                                val?.firstOrNull),
                                        selectedChipStyle: ChipStyle(
                                          backgroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .primary,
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
                                                    FlutterFlowTheme.of(context)
                                                        .info,
                                                fontSize: 14.0,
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
                                          iconColor: Color(0xFF14181B),
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(20.0),
                                        ),
                                        unselectedChipStyle: ChipStyle(
                                          backgroundColor: Color(0xFFE0E3E7),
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
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                fontSize: 14.0,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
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
                                        rowSpacing: 8.0,
                                        multiselect: false,
                                        initialized: _model
                                                .choiceChipsspecificEmpStatusLeaveApplicableYnValue !=
                                            null,
                                        alignment: WrapAlignment.start,
                                        controller: _model
                                                .choiceChipsspecificEmpStatusLeaveApplicableYnValueController ??=
                                            FormFieldController<List<String>>(
                                          [
                                            (FFAppState().isUpdateYN == 1) &&
                                                    (VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .status(
                                                          containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                              .jsonBody,
                                                        ) ==
                                                        true)
                                                ? VistoraApiGroup
                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                    .specificEmpStatusLeaveApplicableYn(
                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                        .jsonBody,
                                                  )!
                                                : 'YES'
                                          ],
                                        ),
                                        wrapped: true,
                                      ),
                                    ].divide(SizedBox(height: 12.0)),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Employee Status:',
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
                                              color: Color(0xFF272727),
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
                                                      .checkboxempStatusProbationYnValue ??= (FFAppState()
                                                              .isUpdateYN ==
                                                          1) &&
                                                      (VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .status(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          ) ==
                                                          true) &&
                                                      (VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .empStatusProbationYn(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          ) ==
                                                          1),
                                                  onChanged: (newValue) async {
                                                    safeSetState(() => _model
                                                            .checkboxempStatusProbationYnValue =
                                                        newValue!);
                                                  },
                                                  side: (Color(0x4D39D2C0) !=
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
                                                'Probation',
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
                                              ),
                                            ].divide(SizedBox(width: 8.0)),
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
                                                      .checkboxempStatusConfirmedYnValue ??= (FFAppState()
                                                              .isUpdateYN ==
                                                          1) &&
                                                      (VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .status(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          ) ==
                                                          true) &&
                                                      (VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .empStatusConfirmedYn(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          ) ==
                                                          1),
                                                  onChanged: (newValue) async {
                                                    safeSetState(() => _model
                                                            .checkboxempStatusConfirmedYnValue =
                                                        newValue!);
                                                  },
                                                  side: (Color(0x4D39D2C0) !=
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
                                                'Confirmed',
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
                                              ),
                                            ].divide(SizedBox(width: 8.0)),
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
                                                      .checkboxempStatusResignedYnValue ??= (FFAppState()
                                                              .isUpdateYN ==
                                                          1) &&
                                                      (VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .status(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          ) ==
                                                          true) &&
                                                      (VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .empStatusResignedYn(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          ) ==
                                                          1),
                                                  onChanged: (newValue) async {
                                                    safeSetState(() => _model
                                                            .checkboxempStatusResignedYnValue =
                                                        newValue!);
                                                  },
                                                  side: (Color(0x4D39D2C0) !=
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
                                                'Resigned',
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
                                              ),
                                            ].divide(SizedBox(width: 8.0)),
                                          ),
                                        ].divide(SizedBox(height: 6.0)),
                                      ),
                                    ].divide(SizedBox(height: 8.0)),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'This leave request is applicable on:',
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
                                      FlutterFlowChoiceChips(
                                        options: [
                                          ChipData('ESI'),
                                          ChipData('NON ESI'),
                                          ChipData('BOTH')
                                        ],
                                        onChanged: (val) => safeSetState(() =>
                                            _model.choiceChipsleaveRqstApplicableTypeValue =
                                                val?.firstOrNull),
                                        selectedChipStyle: ChipStyle(
                                          backgroundColor: Color(0xFF39D2C0),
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
                                                    FlutterFlowTheme.of(context)
                                                        .info,
                                                fontSize: 14.0,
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
                                          iconColor: Color(0xFF14181B),
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(20.0),
                                        ),
                                        unselectedChipStyle: ChipStyle(
                                          backgroundColor: Color(0xFFE0E3E7),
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
                                                fontSize: 14.0,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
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
                                        rowSpacing: 8.0,
                                        multiselect: false,
                                        initialized: _model
                                                .choiceChipsleaveRqstApplicableTypeValue !=
                                            null,
                                        alignment: WrapAlignment.start,
                                        controller: _model
                                                .choiceChipsleaveRqstApplicableTypeValueController ??=
                                            FormFieldController<List<String>>(
                                          [
                                            (FFAppState().isUpdateYN == 1) &&
                                                    (VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .status(
                                                          containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                              .jsonBody,
                                                        ) ==
                                                        true)
                                                ? VistoraApiGroup
                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                    .leaveRqstApplicableType(
                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                        .jsonBody,
                                                  )!
                                                : 'ESI'
                                          ],
                                        ),
                                        wrapped: true,
                                      ),
                                    ].divide(SizedBox(height: 12.0)),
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
                                              checkboxTheme: CheckboxThemeData(
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.only(
                                                    bottomLeft:
                                                        Radius.circular(0.0),
                                                    bottomRight:
                                                        Radius.circular(0.0),
                                                    topLeft:
                                                        Radius.circular(0.0),
                                                    topRight:
                                                        Radius.circular(0.0),
                                                  ),
                                                ),
                                              ),
                                              unselectedWidgetColor:
                                                  Color(0x4D39D2C0),
                                            ),
                                            child: Checkbox(
                                              value: _model
                                                  .checkboxapplicableToGenderYnValue ??= (FFAppState()
                                                          .isUpdateYN ==
                                                      1) &&
                                                  (VistoraApiGroup
                                                          .fetchLeaveTypeFullConfigurationByPuidCall
                                                          .status(
                                                        containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                            .jsonBody,
                                                      ) ==
                                                      true) &&
                                                  (VistoraApiGroup
                                                          .fetchLeaveTypeFullConfigurationByPuidCall
                                                          .applicableToGenderYn(
                                                        containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                            .jsonBody,
                                                      ) ==
                                                      1),
                                              onChanged: (newValue) async {
                                                safeSetState(() => _model
                                                        .checkboxapplicableToGenderYnValue =
                                                    newValue!);
                                              },
                                              side: (Color(0x4D39D2C0) != null)
                                                  ? BorderSide(
                                                      width: 2,
                                                      color: Color(0x4D39D2C0)!,
                                                    )
                                                  : null,
                                              activeColor: Color(0xFF4B39EF),
                                            ),
                                          ),
                                          Text(
                                            'Applicable to Gender',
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
                                          ),
                                        ].divide(SizedBox(width: 8.0)),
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
                                                      .checkboxapplicabilityMaleYnValue ??= (FFAppState()
                                                              .isUpdateYN ==
                                                          1) &&
                                                      (VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .status(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          ) ==
                                                          true) &&
                                                      (VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .applicabilityMaleYn(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          ) ==
                                                          1),
                                                  onChanged: (newValue) async {
                                                    safeSetState(() => _model
                                                            .checkboxapplicabilityMaleYnValue =
                                                        newValue!);
                                                  },
                                                  side: (Color(0x4D39D2C0) !=
                                                          null)
                                                      ? BorderSide(
                                                          width: 2,
                                                          color: Color(
                                                              0x4D39D2C0)!,
                                                        )
                                                      : null,
                                                  activeColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                ),
                                              ),
                                              Text(
                                                'Male',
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
                                              ),
                                            ].divide(SizedBox(width: 8.0)),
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
                                                      .checkboxapplicabilityFemaleYnValue ??= (FFAppState()
                                                              .isUpdateYN ==
                                                          1) &&
                                                      (VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .status(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          ) ==
                                                          true) &&
                                                      (VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .applicabilityFemaleYn(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          ) ==
                                                          1),
                                                  onChanged: (newValue) async {
                                                    safeSetState(() => _model
                                                            .checkboxapplicabilityFemaleYnValue =
                                                        newValue!);
                                                  },
                                                  side: (Color(0x4D39D2C0) !=
                                                          null)
                                                      ? BorderSide(
                                                          width: 2,
                                                          color: Color(
                                                              0x4D39D2C0)!,
                                                        )
                                                      : null,
                                                  activeColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                ),
                                              ),
                                              Text(
                                                'Female',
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
                                              ),
                                            ].divide(SizedBox(width: 8.0)),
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
                                                      .checkboxapplicabilityOtherYnValue ??= (FFAppState()
                                                              .isUpdateYN ==
                                                          1) &&
                                                      (VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .status(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          ) ==
                                                          true) &&
                                                      (VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .applicabilityOtherYn(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          ) ==
                                                          1),
                                                  onChanged: (newValue) async {
                                                    safeSetState(() => _model
                                                            .checkboxapplicabilityOtherYnValue =
                                                        newValue!);
                                                  },
                                                  side: (Color(0x4D39D2C0) !=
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
                                                'Other',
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
                                              ),
                                            ].divide(SizedBox(width: 8.0)),
                                          ),
                                        ].divide(SizedBox(height: 6.0)),
                                      ),
                                    ].divide(SizedBox(height: 8.0)),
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
                                              checkboxTheme: CheckboxThemeData(
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.only(
                                                    bottomLeft:
                                                        Radius.circular(0.0),
                                                    bottomRight:
                                                        Radius.circular(0.0),
                                                    topLeft:
                                                        Radius.circular(0.0),
                                                    topRight:
                                                        Radius.circular(0.0),
                                                  ),
                                                ),
                                              ),
                                              unselectedWidgetColor:
                                                  Color(0x4D39D2C0),
                                            ),
                                            child: Checkbox(
                                              value: _model
                                                  .checkboxenableThisLeaveBirthdayYnValue ??= (FFAppState()
                                                          .isUpdateYN ==
                                                      1) &&
                                                  (VistoraApiGroup
                                                          .fetchLeaveTypeFullConfigurationByPuidCall
                                                          .status(
                                                        containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                            .jsonBody,
                                                      ) ==
                                                      true) &&
                                                  (VistoraApiGroup
                                                          .fetchLeaveTypeFullConfigurationByPuidCall
                                                          .enableThisLeaveBirthdayYn(
                                                        containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                            .jsonBody,
                                                      ) ==
                                                      1),
                                              onChanged: (newValue) async {
                                                safeSetState(() => _model
                                                        .checkboxenableThisLeaveBirthdayYnValue =
                                                    newValue!);
                                              },
                                              side: (Color(0x4D39D2C0) != null)
                                                  ? BorderSide(
                                                      width: 2,
                                                      color: Color(0x4D39D2C0)!,
                                                    )
                                                  : null,
                                              activeColor: Color(0xFF4B39EF),
                                            ),
                                          ),
                                          Text(
                                            'Do you want to enable this leave for birthday?',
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
                                          ),
                                        ].divide(SizedBox(width: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          TextFormField(
                                            controller: _model
                                                    .textFieldbirthdayLeaveAdvanceDaysTextController ??=
                                                TextEditingController(
                                              text: (FFAppState().isUpdateYN ==
                                                          1) &&
                                                      (VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .status(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          ) ==
                                                          true)
                                                  ? VistoraApiGroup
                                                      .fetchLeaveTypeFullConfigurationByPuidCall
                                                      .birthdayLeaveAdvanceDays(
                                                      containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                          .jsonBody,
                                                    )
                                                  : '0',
                                            ),
                                            focusNode: _model
                                                .textFieldbirthdayLeaveAdvanceDaysFocusNode,
                                            autofocus: false,
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText:
                                                  'How many days before birthday can this leave be availed?',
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
                                              fillColor: Color(0xFFF1F4F8),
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
                                            keyboardType: TextInputType.number,
                                            validator: _model
                                                .textFieldbirthdayLeaveAdvanceDaysTextControllerValidator
                                                .asValidator(context),
                                          ),
                                          TextFormField(
                                            controller: _model
                                                    .textFieldbirthdayLeavePostDaysTextController ??=
                                                TextEditingController(
                                              text: (FFAppState().isUpdateYN ==
                                                          1) &&
                                                      (VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .status(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          ) ==
                                                          true)
                                                  ? VistoraApiGroup
                                                      .fetchLeaveTypeFullConfigurationByPuidCall
                                                      .birthdayLeavePostDays(
                                                      containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                          .jsonBody,
                                                    )
                                                  : '0',
                                            ),
                                            focusNode: _model
                                                .textFieldbirthdayLeavePostDaysFocusNode,
                                            autofocus: false,
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText:
                                                  'How many days after birthday can this leave be availed?',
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
                                              fillColor: Color(0xFFF1F4F8),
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
                                            keyboardType: TextInputType.number,
                                            validator: _model
                                                .textFieldbirthdayLeavePostDaysTextControllerValidator
                                                .asValidator(context),
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                    ].divide(SizedBox(height: 12.0)),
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
                                              checkboxTheme: CheckboxThemeData(
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.only(
                                                    bottomLeft:
                                                        Radius.circular(0.0),
                                                    bottomRight:
                                                        Radius.circular(0.0),
                                                    topLeft:
                                                        Radius.circular(0.0),
                                                    topRight:
                                                        Radius.circular(0.0),
                                                  ),
                                                ),
                                              ),
                                              unselectedWidgetColor:
                                                  FlutterFlowTheme.of(context)
                                                      .accent2,
                                            ),
                                            child: Checkbox(
                                              value: _model
                                                  .checkboxweddingAnniversaryLeaveYnValue ??= (FFAppState()
                                                          .isUpdateYN ==
                                                      1) &&
                                                  (VistoraApiGroup
                                                          .fetchLeaveTypeFullConfigurationByPuidCall
                                                          .status(
                                                        containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                            .jsonBody,
                                                      ) ==
                                                      true) &&
                                                  (VistoraApiGroup
                                                          .fetchLeaveTypeFullConfigurationByPuidCall
                                                          .weddingAnniversaryLeaveYn(
                                                        containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                            .jsonBody,
                                                      ) ==
                                                      1),
                                              onChanged: (newValue) async {
                                                safeSetState(() => _model
                                                        .checkboxweddingAnniversaryLeaveYnValue =
                                                    newValue!);
                                              },
                                              side:
                                                  (FlutterFlowTheme.of(context)
                                                              .accent2 !=
                                                          null)
                                                      ? BorderSide(
                                                          width: 2,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .accent2!,
                                                        )
                                                      : null,
                                              activeColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                            ),
                                          ),
                                          Text(
                                            'Do you want to enable this leave for wedding anniversary?',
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
                                          ),
                                        ].divide(SizedBox(width: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          TextFormField(
                                            controller: _model
                                                    .textFieldweedingAnniversaryLeaveAdvanceDaysTextController ??=
                                                TextEditingController(
                                              text: (FFAppState().isUpdateYN ==
                                                          1) &&
                                                      (VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .status(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          ) ==
                                                          true)
                                                  ? VistoraApiGroup
                                                      .fetchLeaveTypeFullConfigurationByPuidCall
                                                      .weedingAnniversaryLeaveAdvanceDays(
                                                      containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                          .jsonBody,
                                                    )
                                                  : '0',
                                            ),
                                            focusNode: _model
                                                .textFieldweedingAnniversaryLeaveAdvanceDaysFocusNode,
                                            autofocus: false,
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText:
                                                  'How many days before wedding anniversary can this leave be availed?',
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
                                              fillColor: Color(0xFFF1F4F8),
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
                                            keyboardType: TextInputType.number,
                                            validator: _model
                                                .textFieldweedingAnniversaryLeaveAdvanceDaysTextControllerValidator
                                                .asValidator(context),
                                          ),
                                          TextFormField(
                                            controller: _model
                                                    .textFieldweddingAnniversaryLeavePostDaysTextController ??=
                                                TextEditingController(
                                              text: (FFAppState().isUpdateYN ==
                                                          1) &&
                                                      (VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .status(
                                                            containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                .jsonBody,
                                                          ) ==
                                                          true)
                                                  ? VistoraApiGroup
                                                      .fetchLeaveTypeFullConfigurationByPuidCall
                                                      .weddingAnniversaryLeavePostDays(
                                                      containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                          .jsonBody,
                                                    )
                                                  : '0',
                                            ),
                                            focusNode: _model
                                                .textFieldweddingAnniversaryLeavePostDaysFocusNode,
                                            autofocus: false,
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText:
                                                  'How many days after wedding anniversary can this leave be availed?',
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
                                                  color: Color(0x00000000),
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
                                              fillColor: Color(0xFFF1F4F8),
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
                                            keyboardType: TextInputType.number,
                                            validator: _model
                                                .textFieldweddingAnniversaryLeavePostDaysTextControllerValidator
                                                .asValidator(context),
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                    ].divide(SizedBox(height: 12.0)),
                                  ),
                                ].divide(SizedBox(height: 20.0)),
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
                                color: FlutterFlowTheme.of(context).secondary,
                                width: 1.0,
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '🟢  Balance',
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
                                          color: Colors.black,
                                          fontSize: 18.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .headlineMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Allow advance leave balance?',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyLarge
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight: FontWeight.w600,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyLarge
                                                            .fontStyle,
                                                  ),
                                                  color: Color(0xFF14181B),
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyLarge
                                                          .fontStyle,
                                                ),
                                          ),
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('YES'),
                                              ChipData('NO')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipsadvanceLeaveBalanceYnValue =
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
                                                        color: Colors.white,
                                                        fontSize: 14.0,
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
                                                            Color(0xFF14181B),
                                                        fontSize: 14.0,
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
                                                    .choiceChipsadvanceLeaveBalanceYnValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipsadvanceLeaveBalanceYnValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchLeaveTypeFullConfigurationByPuidCall
                                                                .status(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            true)
                                                    ? VistoraApiGroup
                                                        .fetchLeaveTypeFullConfigurationByPuidCall
                                                        .advanceLeaveBalanceYn(
                                                        containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                            .jsonBody,
                                                      )!
                                                    : 'YES'
                                              ],
                                            ),
                                            wrapped: false,
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Text(
                                                'Advance balance limit',
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFF14181B),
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
                                              Flexible(
                                                child: Container(
                                                  width: 200.0,
                                                  child: TextFormField(
                                                    controller: _model
                                                            .textFieldadvanceBalanceLimitTextController ??=
                                                        TextEditingController(
                                                      text: (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchLeaveTypeFullConfigurationByPuidCall
                                                                      .status(
                                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  true)
                                                          ? VistoraApiGroup
                                                              .fetchLeaveTypeFullConfigurationByPuidCall
                                                              .advanceBalanceLimit(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            )
                                                          : '0',
                                                    ),
                                                    focusNode: _model
                                                        .textFieldadvanceBalanceLimitFocusNode,
                                                    autofocus: false,
                                                    obscureText: false,
                                                    decoration: InputDecoration(
                                                      hintText: 'Enter limit',
                                                      hintStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyLarge
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontStyle,
                                                                ),
                                                                color: Color(
                                                                    0xFF14181B),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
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
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0xFFE0E3E7),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      errorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedErrorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      filled: true,
                                                      fillColor: Colors.white,
                                                    ),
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
                                                    keyboardType:
                                                        TextInputType.number,
                                                    validator: _model
                                                        .textFieldadvanceBalanceLimitTextControllerValidator
                                                        .asValidator(context),
                                                  ),
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 10.0)),
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Do you want to block clubbing with other leave types?',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyLarge
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight: FontWeight.w600,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyLarge
                                                            .fontStyle,
                                                  ),
                                                  color: Color(0xFF14181B),
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyLarge
                                                          .fontStyle,
                                                ),
                                          ),
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('YES'),
                                              ChipData('NO')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipsblockClubbingWithOtherLeavesYnValue =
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
                                                        fontSize: 14.0,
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
                                              iconColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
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
                                                            Color(0xFF14181B),
                                                        fontSize: 14.0,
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
                                                    .choiceChipsblockClubbingWithOtherLeavesYnValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipsblockClubbingWithOtherLeavesYnValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchLeaveTypeFullConfigurationByPuidCall
                                                                .status(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            true)
                                                    ? VistoraApiGroup
                                                        .fetchLeaveTypeFullConfigurationByPuidCall
                                                        .blockClubbingWithOtherLeavesYn(
                                                        containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                            .jsonBody,
                                                      )!
                                                    : 'YES'
                                              ],
                                            ),
                                            wrapped: false,
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Text(
                                                'Select leave types',
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFF14181B),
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
                                              Container(
                                                width: 200.0,
                                                height: 50.0,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                  border: Border.all(
                                                    color: Color(0xFFE0E3E7),
                                                    width: 1.0,
                                                  ),
                                                ),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Flexible(
                                                      child:
                                                          FlutterFlowDropDown<
                                                              String>(
                                                        controller: _model
                                                                .dropDownleaveTypesValueController ??=
                                                            FormFieldController<
                                                                String>(null),
                                                        options: [
                                                          'Casual Leave',
                                                          'Option 2',
                                                          'Option 3'
                                                        ],
                                                        onChanged: (val) =>
                                                            safeSetState(() =>
                                                                _model.dropDownleaveTypesValue =
                                                                    val),
                                                        height: 50.0,
                                                        textStyle:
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
                                                        hintText: 'Select...',
                                                        icon: Icon(
                                                          Icons
                                                              .keyboard_arrow_down_rounded,
                                                          color:
                                                              Color(0xFF57636C),
                                                          size: 24.0,
                                                        ),
                                                        fillColor: Colors.white,
                                                        elevation: 2.0,
                                                        borderColor:
                                                            Colors.transparent,
                                                        borderWidth: 0.0,
                                                        borderRadius: 8.0,
                                                        margin:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    5.0,
                                                                    0.0,
                                                                    5.0,
                                                                    0.0),
                                                        hidesUnderline: true,
                                                        isOverButton: false,
                                                        isSearchable: false,
                                                        isMultiSelect: false,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 10.0)),
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Allow leave donation?',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyLarge
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight: FontWeight.w600,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyLarge
                                                            .fontStyle,
                                                  ),
                                                  color: Color(0xFF14181B),
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyLarge
                                                          .fontStyle,
                                                ),
                                          ),
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('YES'),
                                              ChipData('NO')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipsleaveDonationYnValue =
                                                    val?.firstOrNull),
                                            selectedChipStyle: ChipStyle(
                                              backgroundColor:
                                                  FlutterFlowTheme.of(context)
                                                      .tertiary,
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
                                                        fontSize: 14.0,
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
                                                            Color(0xFF14181B),
                                                        fontSize: 14.0,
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
                                                    .choiceChipsleaveDonationYnValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipsleaveDonationYnValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchLeaveTypeFullConfigurationByPuidCall
                                                                .status(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            true)
                                                    ? VistoraApiGroup
                                                        .fetchLeaveTypeFullConfigurationByPuidCall
                                                        .leaveDonationYn(
                                                        containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                            .jsonBody,
                                                      )!
                                                    : 'YES'
                                              ],
                                            ),
                                            wrapped: false,
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Who can donate?',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight: FontWeight.w600,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  color: Color(0xFF14181B),
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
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
                                                        visualDensity:
                                                            VisualDensity
                                                                .compact,
                                                        materialTapTargetSize:
                                                            MaterialTapTargetSize
                                                                .shrinkWrap,
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      4.0),
                                                        ),
                                                      ),
                                                      unselectedWidgetColor:
                                                          Color(0xFFE0E3E7),
                                                    ),
                                                    child: Checkbox(
                                                      value: _model
                                                              .checkboxdonateLeaveEmpYnValue ??=
                                                          (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchLeaveTypeFullConfigurationByPuidCall
                                                                      .status(
                                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  true) &&
                                                              (VistoraApiGroup
                                                                      .fetchLeaveTypeFullConfigurationByPuidCall
                                                                      .donateLeaveEmpYn(
                                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  1),
                                                      onChanged:
                                                          (newValue) async {
                                                        safeSetState(() => _model
                                                                .checkboxdonateLeaveEmpYnValue =
                                                            newValue!);
                                                      },
                                                      side:
                                                          (Color(0xFFE0E3E7) !=
                                                                  null)
                                                              ? BorderSide(
                                                                  width: 2,
                                                                  color: Color(
                                                                      0xFFE0E3E7)!,
                                                                )
                                                              : null,
                                                      activeColor:
                                                          Color(0xFF4B39EF),
                                                      checkColor:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .info,
                                                    ),
                                                  ),
                                                  Text(
                                                    'Employee',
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
                                                ].divide(SizedBox(width: 8.0)),
                                              ),
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Theme(
                                                    data: ThemeData(
                                                      checkboxTheme:
                                                          CheckboxThemeData(
                                                        visualDensity:
                                                            VisualDensity
                                                                .compact,
                                                        materialTapTargetSize:
                                                            MaterialTapTargetSize
                                                                .shrinkWrap,
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      4.0),
                                                        ),
                                                      ),
                                                      unselectedWidgetColor:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .alternate,
                                                    ),
                                                    child: Checkbox(
                                                      value: _model
                                                              .checkboxdonateLeaveManagerYnValue ??=
                                                          (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchLeaveTypeFullConfigurationByPuidCall
                                                                      .status(
                                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  true) &&
                                                              (VistoraApiGroup
                                                                      .fetchLeaveTypeFullConfigurationByPuidCall
                                                                      .donateLeaveManagerYn(
                                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  1),
                                                      onChanged:
                                                          (newValue) async {
                                                        safeSetState(() => _model
                                                                .checkboxdonateLeaveManagerYnValue =
                                                            newValue!);
                                                      },
                                                      side: (FlutterFlowTheme.of(
                                                                      context)
                                                                  .alternate !=
                                                              null)
                                                          ? BorderSide(
                                                              width: 2,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .alternate!,
                                                            )
                                                          : null,
                                                      activeColor:
                                                          Color(0xFF4B39EF),
                                                      checkColor: Colors.white,
                                                    ),
                                                  ),
                                                  Text(
                                                    'Manager',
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
                                                ].divide(SizedBox(width: 8.0)),
                                              ),
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Theme(
                                                    data: ThemeData(
                                                      checkboxTheme:
                                                          CheckboxThemeData(
                                                        visualDensity:
                                                            VisualDensity
                                                                .compact,
                                                        materialTapTargetSize:
                                                            MaterialTapTargetSize
                                                                .shrinkWrap,
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      4.0),
                                                        ),
                                                      ),
                                                      unselectedWidgetColor:
                                                          Color(0xFFE0E3E7),
                                                    ),
                                                    child: Checkbox(
                                                      value: _model
                                                              .checkboxdonateLeaveHrYnValue ??=
                                                          (FFAppState()
                                                                      .isUpdateYN ==
                                                                  1) &&
                                                              (VistoraApiGroup
                                                                      .fetchLeaveTypeFullConfigurationByPuidCall
                                                                      .status(
                                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  true) &&
                                                              (VistoraApiGroup
                                                                      .fetchLeaveTypeFullConfigurationByPuidCall
                                                                      .donateLeaveHrYn(
                                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  1),
                                                      onChanged:
                                                          (newValue) async {
                                                        safeSetState(() => _model
                                                                .checkboxdonateLeaveHrYnValue =
                                                            newValue!);
                                                      },
                                                      side:
                                                          (Color(0xFFE0E3E7) !=
                                                                  null)
                                                              ? BorderSide(
                                                                  width: 2,
                                                                  color: Color(
                                                                      0xFFE0E3E7)!,
                                                                )
                                                              : null,
                                                      activeColor:
                                                          Color(0xFF4B39EF),
                                                      checkColor:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .info,
                                                    ),
                                                  ),
                                                  Text(
                                                    'HR',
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
                                                ].divide(SizedBox(width: 8.0)),
                                              ),
                                            ].divide(SizedBox(height: 8.0)),
                                          ),
                                          Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Text(
                                                    'How many leaves can be donated per year?',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w600,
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
                                                              FontWeight.w600,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                  Flexible(
                                                    child: Container(
                                                      width: 200.0,
                                                      child: TextFormField(
                                                        controller: _model
                                                                .textFieldmaxAnnualLeaveDonationTextController ??=
                                                            TextEditingController(
                                                          text: (FFAppState()
                                                                          .isUpdateYN ==
                                                                      1) &&
                                                                  (VistoraApiGroup
                                                                          .fetchLeaveTypeFullConfigurationByPuidCall
                                                                          .status(
                                                                        containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                            .jsonBody,
                                                                      ) ==
                                                                      true)
                                                              ? VistoraApiGroup
                                                                  .fetchLeaveTypeFullConfigurationByPuidCall
                                                                  .maxAnnualLeaveDonation(
                                                                  containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                      .jsonBody,
                                                                )
                                                              : '0',
                                                        ),
                                                        focusNode: _model
                                                            .textFieldmaxAnnualLeaveDonationFocusNode,
                                                        autofocus: false,
                                                        obscureText: false,
                                                        decoration:
                                                            InputDecoration(
                                                          hintText:
                                                              'Enter number',
                                                          hintStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyLarge
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyLarge
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyLarge
                                                                          .fontStyle,
                                                                    ),
                                                                    color: Color(
                                                                        0xFF14181B),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyLarge
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyLarge
                                                                        .fontStyle,
                                                                  ),
                                                          enabledBorder:
                                                              OutlineInputBorder(
                                                            borderSide:
                                                                BorderSide(
                                                              color: Color(
                                                                  0xFFE0E3E7),
                                                              width: 1.0,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                          ),
                                                          focusedBorder:
                                                              OutlineInputBorder(
                                                            borderSide:
                                                                BorderSide(
                                                              color: Color(
                                                                  0xFFE0E3E7),
                                                              width: 1.0,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                          ),
                                                          errorBorder:
                                                              OutlineInputBorder(
                                                            borderSide:
                                                                BorderSide(
                                                              color: Color(
                                                                  0x00000000),
                                                              width: 1.0,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                          ),
                                                          focusedErrorBorder:
                                                              OutlineInputBorder(
                                                            borderSide:
                                                                BorderSide(
                                                              color: Color(
                                                                  0x00000000),
                                                              width: 1.0,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                          ),
                                                          filled: true,
                                                          fillColor:
                                                              Colors.white,
                                                        ),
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
                                                        keyboardType:
                                                            TextInputType
                                                                .number,
                                                        validator: _model
                                                            .textFieldmaxAnnualLeaveDonationTextControllerValidator
                                                            .asValidator(
                                                                context),
                                                      ),
                                                    ),
                                                  ),
                                                ].divide(SizedBox(width: 10.0)),
                                              ),
                                            ].divide(SizedBox(height: 8.0)),
                                          ),
                                        ].divide(SizedBox(height: 12.0)),
                                      ),
                                    ].divide(SizedBox(height: 16.0)),
                                  ),
                                ].divide(SizedBox(height: 20.0)),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0xFFFFFD98), Color(0xFFD7D7D7)],
                                stops: [0.0, 1.0],
                                begin: AlignmentDirectional(0.0, -1.0),
                                end: AlignmentDirectional(0, 1.0),
                              ),
                              borderRadius: BorderRadius.circular(12.0),
                              border: Border.all(
                                color: Color(0xFF4B39EF),
                                width: 1.0,
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 16.0, 16.0, 16.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '🟢   Carry Forward',
                                    style: FlutterFlowTheme.of(context)
                                        .titleLarge
                                        .override(
                                          font: GoogleFonts.interTight(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleLarge
                                                    .fontStyle,
                                          ),
                                          color: Color(0xFF191819),
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleLarge
                                                  .fontStyle,
                                        ),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Maximum number of leaves to carry forward to next year?',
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
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('Zero'),
                                              ChipData('All'),
                                              ChipData('Specific')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipsmaxCarryForwardLeavesTypeValue =
                                                    val?.firstOrNull),
                                            selectedChipStyle: ChipStyle(
                                              backgroundColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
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
                                                            Color(0xFF14181B),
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
                                            rowSpacing: 8.0,
                                            multiselect: false,
                                            initialized: _model
                                                    .choiceChipsmaxCarryForwardLeavesTypeValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipsmaxCarryForwardLeavesTypeValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchLeaveTypeFullConfigurationByPuidCall
                                                                .status(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            true)
                                                    ? VistoraApiGroup
                                                        .fetchLeaveTypeFullConfigurationByPuidCall
                                                        .maxCarryForwardLeavesType(
                                                        containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                            .jsonBody,
                                                      )!
                                                    : 'Zero'
                                              ],
                                            ),
                                            wrapped: true,
                                          ),
                                          Flexible(
                                            child: Container(
                                              width: 250.0,
                                              child: TextFormField(
                                                controller: _model
                                                        .textFieldmaxCarryForwardLeavesBalanceTextController ??=
                                                    TextEditingController(
                                                  text: (FFAppState()
                                                                  .isUpdateYN ==
                                                              1) &&
                                                          (VistoraApiGroup
                                                                  .fetchLeaveTypeFullConfigurationByPuidCall
                                                                  .status(
                                                                containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                    .jsonBody,
                                                              ) ==
                                                              true)
                                                      ? VistoraApiGroup
                                                          .fetchLeaveTypeFullConfigurationByPuidCall
                                                          .maxCarryForwardLeavesBalance(
                                                          containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                              .jsonBody,
                                                        )
                                                      : '0',
                                                ),
                                                focusNode: _model
                                                    .textFieldmaxCarryForwardLeavesBalanceFocusNode,
                                                autofocus: false,
                                                obscureText: false,
                                                decoration: InputDecoration(
                                                  labelText:
                                                      'Enter carry forward leave balance',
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
                                                            12.0),
                                                  ),
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0xFFE0E3E7),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  errorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  focusedErrorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  filled: true,
                                                  fillColor: Colors.white,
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
                                                validator: _model
                                                    .textFieldmaxCarryForwardLeavesBalanceTextControllerValidator
                                                    .asValidator(context),
                                              ),
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 10.0)),
                                      ),
                                    ].divide(SizedBox(height: 16.0)),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'How to carry forward leaves?',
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
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('Manual Carry Forward'),
                                              ChipData('Auto Carry Forward')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipscarryForwardMethodValue =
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
                                                            Color(0xFF14181B),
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
                                            rowSpacing: 8.0,
                                            multiselect: false,
                                            initialized: _model
                                                    .choiceChipscarryForwardMethodValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipscarryForwardMethodValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchLeaveTypeFullConfigurationByPuidCall
                                                                .status(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            true)
                                                    ? VistoraApiGroup
                                                        .fetchLeaveTypeFullConfigurationByPuidCall
                                                        .carryForwardMethod(
                                                        containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                            .jsonBody,
                                                      )!
                                                    : 'Auto Carry Forward'
                                              ],
                                            ),
                                            wrapped: true,
                                          ),
                                          Flexible(
                                            child: Container(
                                              width: 250.0,
                                              child: TextFormField(
                                                controller: _model
                                                        .textFieldcarryForwardMethodDaysTextController ??=
                                                    TextEditingController(
                                                  text: (FFAppState()
                                                                  .isUpdateYN ==
                                                              1) &&
                                                          (VistoraApiGroup
                                                                  .fetchLeaveTypeFullConfigurationByPuidCall
                                                                  .status(
                                                                containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                    .jsonBody,
                                                              ) ==
                                                              true)
                                                      ? VistoraApiGroup
                                                          .fetchLeaveTypeFullConfigurationByPuidCall
                                                          .carryForwardMethodDays(
                                                          containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                              .jsonBody,
                                                        )
                                                      : '0',
                                                ),
                                                focusNode: _model
                                                    .textFieldcarryForwardMethodDaysFocusNode,
                                                autofocus: false,
                                                obscureText: false,
                                                decoration: InputDecoration(
                                                  labelText:
                                                      'Enter number of days',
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
                                                            12.0),
                                                  ),
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0xFFE0E3E7),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  errorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  focusedErrorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  filled: true,
                                                  fillColor: Colors.white,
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
                                                validator: _model
                                                    .textFieldcarryForwardMethodDaysTextControllerValidator
                                                    .asValidator(context),
                                              ),
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 10.0)),
                                      ),
                                    ].divide(SizedBox(height: 16.0)),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Allow using this year\'s balance in next year\'s cycle?',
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
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('YES'),
                                              ChipData('NO')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipsnextYearBalanceUsageOfCrntYearYnValue =
                                                    val?.firstOrNull),
                                            selectedChipStyle: ChipStyle(
                                              backgroundColor:
                                                  FlutterFlowTheme.of(context)
                                                      .success,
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
                                              backgroundColor:
                                                  Color(0xFFFF5963),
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
                                                        color: Colors.white,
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
                                            rowSpacing: 8.0,
                                            multiselect: false,
                                            initialized: _model
                                                    .choiceChipsnextYearBalanceUsageOfCrntYearYnValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipsnextYearBalanceUsageOfCrntYearYnValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchLeaveTypeFullConfigurationByPuidCall
                                                                .status(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            true)
                                                    ? VistoraApiGroup
                                                        .fetchLeaveTypeFullConfigurationByPuidCall
                                                        .nextYearBalanceUsageOfCrntYearYn(
                                                        containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                            .jsonBody,
                                                      )!
                                                    : 'YES'
                                              ],
                                            ),
                                            wrapped: true,
                                          ),
                                          Flexible(
                                            child: Container(
                                              width: 300.0,
                                              child: TextFormField(
                                                controller: _model
                                                        .textFieldnextYearBalanceUsageOfCrntYearLimitTextController ??=
                                                    TextEditingController(
                                                  text: (FFAppState()
                                                                  .isUpdateYN ==
                                                              1) &&
                                                          (VistoraApiGroup
                                                                  .fetchLeaveTypeFullConfigurationByPuidCall
                                                                  .status(
                                                                containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                    .jsonBody,
                                                              ) ==
                                                              true)
                                                      ? VistoraApiGroup
                                                          .fetchLeaveTypeFullConfigurationByPuidCall
                                                          .nextYearBalanceUsageOfCrntYearLimit(
                                                          containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                              .jsonBody,
                                                        )
                                                      : '0',
                                                ),
                                                focusNode: _model
                                                    .textFieldnextYearBalanceUsageOfCrntYearLimitFocusNode,
                                                autofocus: false,
                                                obscureText: false,
                                                decoration: InputDecoration(
                                                  labelText:
                                                      'Enter leave balance limit for next year',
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
                                                            12.0),
                                                  ),
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0xFFE0E3E7),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  errorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  focusedErrorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  filled: true,
                                                  fillColor: Colors.white,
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
                                                validator: _model
                                                    .textFieldnextYearBalanceUsageOfCrntYearLimitTextControllerValidator
                                                    .asValidator(context),
                                              ),
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 10.0)),
                                      ),
                                    ].divide(SizedBox(height: 16.0)),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Allow canceling applied backdated leave after carry forward?',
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
                                      FlutterFlowChoiceChips(
                                        options: [
                                          ChipData('YES'),
                                          ChipData('NO')
                                        ],
                                        onChanged: (val) => safeSetState(() =>
                                            _model.choiceChipsbackdatedLeaveCancellationAfterCarryForwardYnValue =
                                                val?.firstOrNull),
                                        selectedChipStyle: ChipStyle(
                                          backgroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .success,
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
                                                color: Colors.white,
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
                                          iconColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(20.0),
                                        ),
                                        unselectedChipStyle: ChipStyle(
                                          backgroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .error,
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
                                                color: Colors.white,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                          iconColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(20.0),
                                        ),
                                        chipSpacing: 12.0,
                                        rowSpacing: 8.0,
                                        multiselect: false,
                                        initialized: _model
                                                .choiceChipsbackdatedLeaveCancellationAfterCarryForwardYnValue !=
                                            null,
                                        alignment: WrapAlignment.start,
                                        controller: _model
                                                .choiceChipsbackdatedLeaveCancellationAfterCarryForwardYnValueController ??=
                                            FormFieldController<List<String>>(
                                          [
                                            (FFAppState().isUpdateYN == 1) &&
                                                    (VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .status(
                                                          containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                              .jsonBody,
                                                        ) ==
                                                        true)
                                                ? VistoraApiGroup
                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                    .backdatedLeaveCancellationAfterCarryForwardYn(
                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                        .jsonBody,
                                                  )!
                                                : 'YES'
                                          ],
                                        ),
                                        wrapped: true,
                                      ),
                                    ].divide(SizedBox(height: 16.0)),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Allow applying backdated leave after carry forward?',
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
                                      FlutterFlowChoiceChips(
                                        options: [
                                          ChipData('YES'),
                                          ChipData('NO')
                                        ],
                                        onChanged: (val) => safeSetState(() =>
                                            _model.choiceChipsallowBackdatedLeaveAfterCarryForwardValue =
                                                val?.firstOrNull),
                                        selectedChipStyle: ChipStyle(
                                          backgroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .success,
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
                                                color: Colors.white,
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
                                          iconColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(20.0),
                                        ),
                                        unselectedChipStyle: ChipStyle(
                                          backgroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .error,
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
                                                color: Colors.white,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                          iconColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(20.0),
                                        ),
                                        chipSpacing: 12.0,
                                        rowSpacing: 8.0,
                                        multiselect: false,
                                        initialized: _model
                                                .choiceChipsallowBackdatedLeaveAfterCarryForwardValue !=
                                            null,
                                        alignment: WrapAlignment.start,
                                        controller: _model
                                                .choiceChipsallowBackdatedLeaveAfterCarryForwardValueController ??=
                                            FormFieldController<List<String>>(
                                          [
                                            (FFAppState().isUpdateYN == 1) &&
                                                    (VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .status(
                                                          containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                              .jsonBody,
                                                        ) ==
                                                        true)
                                                ? VistoraApiGroup
                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                    .allowBackdatedLeaveAfterCarryForward(
                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                        .jsonBody,
                                                  )!
                                                : 'YES'
                                          ],
                                        ),
                                        wrapped: true,
                                      ),
                                    ].divide(SizedBox(height: 16.0)),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Send leave carry forward alert to employees?',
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
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('YES'),
                                              ChipData('NO')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipssendCarryForwardAlertYnValue =
                                                    val?.firstOrNull),
                                            selectedChipStyle: ChipStyle(
                                              backgroundColor:
                                                  FlutterFlowTheme.of(context)
                                                      .success,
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
                                              iconColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            unselectedChipStyle: ChipStyle(
                                              backgroundColor:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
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
                                                        color: Colors.white,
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
                                              iconColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            chipSpacing: 12.0,
                                            rowSpacing: 8.0,
                                            multiselect: false,
                                            initialized: _model
                                                    .choiceChipssendCarryForwardAlertYnValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipssendCarryForwardAlertYnValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchLeaveTypeFullConfigurationByPuidCall
                                                                .status(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            true)
                                                    ? VistoraApiGroup
                                                        .fetchLeaveTypeFullConfigurationByPuidCall
                                                        .sendCarryForwardAlertYn(
                                                        containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                            .jsonBody,
                                                      )!
                                                    : 'YES'
                                              ],
                                            ),
                                            wrapped: true,
                                          ),
                                          Flexible(
                                            child: Container(
                                              width: 300.0,
                                              child: TextFormField(
                                                controller: _model
                                                        .textFieldnoOfDaysToSendAlertBeforeExpiryTextController ??=
                                                    TextEditingController(
                                                  text: (FFAppState()
                                                                  .isUpdateYN ==
                                                              1) &&
                                                          (VistoraApiGroup
                                                                  .fetchLeaveTypeFullConfigurationByPuidCall
                                                                  .status(
                                                                containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                    .jsonBody,
                                                              ) ==
                                                              true)
                                                      ? VistoraApiGroup
                                                          .fetchLeaveTypeFullConfigurationByPuidCall
                                                          .noOfDaysToSendAlertBeforeExpiry(
                                                          containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                              .jsonBody,
                                                        )
                                                      : '0',
                                                ),
                                                focusNode: _model
                                                    .textFieldnoOfDaysToSendAlertBeforeExpiryFocusNode,
                                                autofocus: false,
                                                obscureText: false,
                                                decoration: InputDecoration(
                                                  labelText:
                                                      'Enter number of days before cycle ends',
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
                                                            12.0),
                                                  ),
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0xFFE0E3E7),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  errorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  focusedErrorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  filled: true,
                                                  fillColor: Colors.white,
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
                                                validator: _model
                                                    .textFieldnoOfDaysToSendAlertBeforeExpiryTextControllerValidator
                                                    .asValidator(context),
                                              ),
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 10.0)),
                                      ),
                                      TextFormField(
                                        controller: _model
                                                .textFieldalertMessageTextController ??=
                                            TextEditingController(
                                          text: (FFAppState().isUpdateYN ==
                                                      1) &&
                                                  (VistoraApiGroup
                                                          .fetchLeaveTypeFullConfigurationByPuidCall
                                                          .status(
                                                        containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                            .jsonBody,
                                                      ) ==
                                                      true)
                                              ? VistoraApiGroup
                                                  .fetchLeaveTypeFullConfigurationByPuidCall
                                                  .alertMessage(
                                                  containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                      .jsonBody,
                                                )
                                              : 'Your remaining leave balance will be carry forward to next year',
                                        ),
                                        focusNode: _model
                                            .textFieldalertMessageFocusNode,
                                        autofocus: false,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText: 'Enter alert message',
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
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFFE0E3E7),
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFFE0E3E7),
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0x00000000),
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0x00000000),
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12.0),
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
                                        textAlign: TextAlign.start,
                                        maxLines: 6,
                                        minLines: 3,
                                        validator: _model
                                            .textFieldalertMessageTextControllerValidator
                                            .asValidator(context),
                                      ),
                                    ].divide(SizedBox(height: 16.0)),
                                  ),
                                ].divide(SizedBox(height: 20.0)),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0xFFFFE2E2), Color(0xFFD27439)],
                                stops: [0.0, 1.0],
                                begin: AlignmentDirectional(0.0, -1.0),
                                end: AlignmentDirectional(0, 1.0),
                              ),
                              borderRadius: BorderRadius.circular(12.0),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context).primary,
                                width: 1.0,
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 16.0, 16.0, 16.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Icon(
                                        Icons.warning_rounded,
                                        color: Color(0xFFD32F2F),
                                        size: 28.0,
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            8.0, 0.0, 8.0, 0.0),
                                        child: Text(
                                          'Penalty Settings',
                                          style: FlutterFlowTheme.of(context)
                                              .headlineMedium
                                              .override(
                                                font: GoogleFonts.interTight(
                                                  fontWeight: FontWeight.bold,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .headlineMedium
                                                          .fontStyle,
                                                ),
                                                color: Color(0xFFD32F2F),
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.bold,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .headlineMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    width: double.infinity,
                                    height: 2.0,
                                    decoration: BoxDecoration(
                                      color: Color(0xFFE0E0E0),
                                    ),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Include weekly off as leave?',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyLarge
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyLarge
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF14181B),
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyLarge
                                                      .fontStyle,
                                            ),
                                      ),
                                      FlutterFlowChoiceChips(
                                        options: [
                                          ChipData('YES'),
                                          ChipData('NO')
                                        ],
                                        onChanged: (val) => safeSetState(() =>
                                            _model.choiceChipsincludeWeeklyOffAsLeaveYnValue =
                                                val?.firstOrNull),
                                        selectedChipStyle: ChipStyle(
                                          backgroundColor: Colors.green,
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
                                                color: Colors.white,
                                                fontSize: 14.0,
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
                                          iconColor: Color(0xFF14181B),
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(20.0),
                                        ),
                                        unselectedChipStyle: ChipStyle(
                                          backgroundColor: Color(0xFFF5F5F5),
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
                                                color: Color(0xFF14181B),
                                                fontSize: 14.0,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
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
                                                .choiceChipsincludeWeeklyOffAsLeaveYnValue !=
                                            null,
                                        alignment: WrapAlignment.start,
                                        controller: _model
                                                .choiceChipsincludeWeeklyOffAsLeaveYnValueController ??=
                                            FormFieldController<List<String>>(
                                          [
                                            (FFAppState().isUpdateYN == 1) &&
                                                    (VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .status(
                                                          containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                              .jsonBody,
                                                        ) ==
                                                        true)
                                                ? VistoraApiGroup
                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                    .includeWeeklyOffAsLeaveYn(
                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                        .jsonBody,
                                                  )!
                                                : 'YES'
                                          ],
                                        ),
                                        wrapped: true,
                                      ),
                                    ].divide(SizedBox(height: 12.0)),
                                  ),
                                  Container(
                                    width: double.infinity,
                                    height: 1.0,
                                    decoration: BoxDecoration(
                                      color: Color(0xFFE0E0E0),
                                    ),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'If a full week\'s leave is taken, also mark week off after leave as leave?',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyLarge
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyLarge
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF14181B),
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyLarge
                                                      .fontStyle,
                                            ),
                                      ),
                                      FlutterFlowChoiceChips(
                                        options: [
                                          ChipData('YES'),
                                          ChipData('NO')
                                        ],
                                        onChanged: (val) => safeSetState(() =>
                                            _model.choiceChipsSandwichLeaveYnValue =
                                                val?.firstOrNull),
                                        selectedChipStyle: ChipStyle(
                                          backgroundColor: Colors.green,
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
                                                color: Colors.white,
                                                fontSize: 14.0,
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
                                          iconColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(20.0),
                                        ),
                                        unselectedChipStyle: ChipStyle(
                                          backgroundColor: Color(0xFFF5F5F5),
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
                                                color: Color(0xFF14181B),
                                                fontSize: 14.0,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                          iconColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(20.0),
                                        ),
                                        chipSpacing: 12.0,
                                        multiselect: false,
                                        initialized: _model
                                                .choiceChipsSandwichLeaveYnValue !=
                                            null,
                                        alignment: WrapAlignment.start,
                                        controller: _model
                                                .choiceChipsSandwichLeaveYnValueController ??=
                                            FormFieldController<List<String>>(
                                          [
                                            (FFAppState().isUpdateYN == 1) &&
                                                    (VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .status(
                                                          containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                              .jsonBody,
                                                        ) ==
                                                        true)
                                                ? VistoraApiGroup
                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                    .sandwichLeaveYn(
                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                        .jsonBody,
                                                  )!
                                                : 'YES'
                                          ],
                                        ),
                                        wrapped: true,
                                      ),
                                    ].divide(SizedBox(height: 12.0)),
                                  ),
                                  Container(
                                    width: double.infinity,
                                    height: 1.0,
                                    decoration: BoxDecoration(
                                      color: Color(0xFFE0E0E0),
                                    ),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Leave request must be submitted in advance to exclude weekly off?',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyLarge
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyLarge
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF14181B),
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyLarge
                                                      .fontStyle,
                                            ),
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('Anyday'),
                                              ChipData('Specific')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipsrequireAdvanceSubmissionToExcludeWeeklyOffTypeValue =
                                                    val?.firstOrNull),
                                            selectedChipStyle: ChipStyle(
                                              backgroundColor: Colors.blue,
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
                                                        fontSize: 14.0,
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
                                              iconColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            unselectedChipStyle: ChipStyle(
                                              backgroundColor:
                                                  Color(0xFFF5F5F5),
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
                                                            Color(0xFF14181B),
                                                        fontSize: 14.0,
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
                                              iconColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            chipSpacing: 12.0,
                                            multiselect: false,
                                            initialized: _model
                                                    .choiceChipsrequireAdvanceSubmissionToExcludeWeeklyOffTypeValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipsrequireAdvanceSubmissionToExcludeWeeklyOffTypeValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchLeaveTypeFullConfigurationByPuidCall
                                                                .status(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            true)
                                                    ? VistoraApiGroup
                                                        .fetchLeaveTypeFullConfigurationByPuidCall
                                                        .requireAdvanceSubmissionToExcludeWeeklyOffType(
                                                        containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                            .jsonBody,
                                                      )!
                                                    : 'Anyday'
                                              ],
                                            ),
                                            wrapped: true,
                                          ),
                                          Flexible(
                                            child: Container(
                                              width: 270.0,
                                              child: TextFormField(
                                                controller: _model
                                                        .textFieldadvanceSubmissionDaysBeforeToExcludeWeeklyOffTextController ??=
                                                    TextEditingController(
                                                  text: (FFAppState()
                                                                  .isUpdateYN ==
                                                              1) &&
                                                          (VistoraApiGroup
                                                                  .fetchLeaveTypeFullConfigurationByPuidCall
                                                                  .status(
                                                                containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                    .jsonBody,
                                                              ) ==
                                                              true)
                                                      ? VistoraApiGroup
                                                          .fetchLeaveTypeFullConfigurationByPuidCall
                                                          .advanceSubmissionDaysBeforeToExcludeWeeklyOff(
                                                          containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                              .jsonBody,
                                                        )
                                                      : '0',
                                                ),
                                                focusNode: _model
                                                    .textFieldadvanceSubmissionDaysBeforeToExcludeWeeklyOffFocusNode,
                                                autofocus: false,
                                                textInputAction:
                                                    TextInputAction.done,
                                                obscureText: false,
                                                decoration: InputDecoration(
                                                  labelText:
                                                      'Enter number of days before leave',
                                                  labelStyle: FlutterFlowTheme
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
                                                            12.0),
                                                  ),
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0xFFE0E3E7),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  errorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  focusedErrorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  filled: true,
                                                  fillColor: Colors.white,
                                                  contentPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(16.0, 16.0,
                                                              16.0, 16.0),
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
                                                keyboardType:
                                                    TextInputType.number,
                                                validator: _model
                                                    .textFieldadvanceSubmissionDaysBeforeToExcludeWeeklyOffTextControllerValidator
                                                    .asValidator(context),
                                              ),
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 10.0)),
                                      ),
                                    ].divide(SizedBox(height: 12.0)),
                                  ),
                                  Container(
                                    width: double.infinity,
                                    height: 1.0,
                                    decoration: BoxDecoration(
                                      color: Color(0xFFE0E0E0),
                                    ),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Include holidays in leave count?',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyLarge
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyLarge
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF14181B),
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyLarge
                                                      .fontStyle,
                                            ),
                                      ),
                                      FlutterFlowChoiceChips(
                                        options: [
                                          ChipData('YES'),
                                          ChipData('NO')
                                        ],
                                        onChanged: (val) => safeSetState(() =>
                                            _model.choiceChipsholidaysInLeaveCountYnValue =
                                                val?.firstOrNull),
                                        selectedChipStyle: ChipStyle(
                                          backgroundColor: Colors.green,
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
                                                color: Colors.white,
                                                fontSize: 14.0,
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
                                          iconColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(20.0),
                                        ),
                                        unselectedChipStyle: ChipStyle(
                                          backgroundColor: Color(0xFFF5F5F5),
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
                                                color: Color(0xFF14181B),
                                                fontSize: 14.0,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                          iconColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(20.0),
                                        ),
                                        chipSpacing: 12.0,
                                        multiselect: false,
                                        initialized: _model
                                                .choiceChipsholidaysInLeaveCountYnValue !=
                                            null,
                                        alignment: WrapAlignment.start,
                                        controller: _model
                                                .choiceChipsholidaysInLeaveCountYnValueController ??=
                                            FormFieldController<List<String>>(
                                          [
                                            (FFAppState().isUpdateYN == 1) &&
                                                    (VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .status(
                                                          containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                              .jsonBody,
                                                        ) ==
                                                        true)
                                                ? VistoraApiGroup
                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                    .holidaysInLeaveCountYn(
                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                        .jsonBody,
                                                  )!
                                                : 'YES'
                                          ],
                                        ),
                                        wrapped: true,
                                      ),
                                    ].divide(SizedBox(height: 12.0)),
                                  ),
                                  Container(
                                    width: double.infinity,
                                    height: 1.0,
                                    decoration: BoxDecoration(
                                      color: Color(0xFFE0E0E0),
                                    ),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'If leave spans from week off to holiday, mark both as leave?',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyLarge
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyLarge
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF14181B),
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyLarge
                                                      .fontStyle,
                                            ),
                                      ),
                                      FlutterFlowChoiceChips(
                                        options: [
                                          ChipData('YES'),
                                          ChipData('NO')
                                        ],
                                        onChanged: (val) => safeSetState(() =>
                                            _model.choiceChipsincludeWeekoffAndHolidayIfSpannedByLeaveYnValue =
                                                val?.firstOrNull),
                                        selectedChipStyle: ChipStyle(
                                          backgroundColor: Colors.green,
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
                                                color: Colors.white,
                                                fontSize: 14.0,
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
                                          iconColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(20.0),
                                        ),
                                        unselectedChipStyle: ChipStyle(
                                          backgroundColor: Color(0xFFF5F5F5),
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
                                                color: Color(0xFF14181B),
                                                fontSize: 14.0,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                          iconColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          iconSize: 18.0,
                                          elevation: 4.0,
                                          borderRadius:
                                              BorderRadius.circular(20.0),
                                        ),
                                        chipSpacing: 12.0,
                                        multiselect: false,
                                        initialized: _model
                                                .choiceChipsincludeWeekoffAndHolidayIfSpannedByLeaveYnValue !=
                                            null,
                                        alignment: WrapAlignment.start,
                                        controller: _model
                                                .choiceChipsincludeWeekoffAndHolidayIfSpannedByLeaveYnValueController ??=
                                            FormFieldController<List<String>>(
                                          [
                                            (FFAppState().isUpdateYN == 1) &&
                                                    (VistoraApiGroup
                                                            .fetchLeaveTypeFullConfigurationByPuidCall
                                                            .status(
                                                          containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                              .jsonBody,
                                                        ) ==
                                                        true)
                                                ? VistoraApiGroup
                                                    .fetchLeaveTypeFullConfigurationByPuidCall
                                                    .includeWeekoffAndHolidayIfSpannedByLeaveYn(
                                                    containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                        .jsonBody,
                                                  )!
                                                : 'YES'
                                          ],
                                        ),
                                        wrapped: true,
                                      ),
                                    ].divide(SizedBox(height: 12.0)),
                                  ),
                                  Container(
                                    width: double.infinity,
                                    height: 1.0,
                                    decoration: BoxDecoration(
                                      color: Color(0xFFE0E0E0),
                                    ),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Advance submission needed to exclude week off & holiday?',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyLarge
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyLarge
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF14181B),
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyLarge
                                                      .fontStyle,
                                            ),
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          FlutterFlowChoiceChips(
                                            options: [
                                              ChipData('Anyday'),
                                              ChipData('Specific')
                                            ],
                                            onChanged: (val) => safeSetState(() =>
                                                _model.choiceChipsrequireAdvanceSubmissionToExcludeWeekoffAndHolidayTypeValue =
                                                    val?.firstOrNull),
                                            selectedChipStyle: ChipStyle(
                                              backgroundColor: Colors.blue,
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
                                                        fontSize: 14.0,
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
                                              iconColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            unselectedChipStyle: ChipStyle(
                                              backgroundColor:
                                                  Color(0xFFF5F5F5),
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
                                                            Color(0xFF14181B),
                                                        fontSize: 14.0,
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
                                              iconColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              iconSize: 18.0,
                                              elevation: 4.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            chipSpacing: 12.0,
                                            multiselect: false,
                                            initialized: _model
                                                    .choiceChipsrequireAdvanceSubmissionToExcludeWeekoffAndHolidayTypeValue !=
                                                null,
                                            alignment: WrapAlignment.start,
                                            controller: _model
                                                    .choiceChipsrequireAdvanceSubmissionToExcludeWeekoffAndHolidayTypeValueController ??=
                                                FormFieldController<
                                                    List<String>>(
                                              [
                                                (FFAppState().isUpdateYN ==
                                                            1) &&
                                                        (VistoraApiGroup
                                                                .fetchLeaveTypeFullConfigurationByPuidCall
                                                                .status(
                                                              containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            true)
                                                    ? VistoraApiGroup
                                                        .fetchLeaveTypeFullConfigurationByPuidCall
                                                        .requireAdvanceSubmissionToExcludeWeekoffAndHolidayType(
                                                        containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                            .jsonBody,
                                                      )!
                                                    : 'Anyday'
                                              ],
                                            ),
                                            wrapped: true,
                                          ),
                                          Flexible(
                                            child: Container(
                                              width: 270.0,
                                              child: TextFormField(
                                                controller: _model
                                                        .textFieldadvanceSubmissionDaysBeforeToExcludeWeekoffAndHolidayTextController ??=
                                                    TextEditingController(
                                                  text: (FFAppState()
                                                                  .isUpdateYN ==
                                                              1) &&
                                                          (VistoraApiGroup
                                                                  .fetchLeaveTypeFullConfigurationByPuidCall
                                                                  .status(
                                                                containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                                    .jsonBody,
                                                              ) ==
                                                              true)
                                                      ? VistoraApiGroup
                                                          .fetchLeaveTypeFullConfigurationByPuidCall
                                                          .advanceSubmissionDaysBeforeToExcludeWeekoffAndHoliday(
                                                          containerFetchLeaveTypeFullConfigurationByPuidResponse
                                                              .jsonBody,
                                                        )
                                                      : '0',
                                                ),
                                                focusNode: _model
                                                    .textFieldadvanceSubmissionDaysBeforeToExcludeWeekoffAndHolidayFocusNode,
                                                autofocus: false,
                                                textInputAction:
                                                    TextInputAction.done,
                                                obscureText: false,
                                                decoration: InputDecoration(
                                                  labelText:
                                                      'Enter number of days before leave',
                                                  labelStyle: FlutterFlowTheme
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
                                                            12.0),
                                                  ),
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  errorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  focusedErrorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  filled: true,
                                                  fillColor: Colors.white,
                                                  contentPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(16.0, 16.0,
                                                              16.0, 16.0),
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
                                                keyboardType:
                                                    TextInputType.number,
                                                validator: _model
                                                    .textFieldadvanceSubmissionDaysBeforeToExcludeWeekoffAndHolidayTextControllerValidator
                                                    .asValidator(context),
                                              ),
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 10.0)),
                                      ),
                                    ].divide(SizedBox(height: 12.0)),
                                  ),
                                ].divide(SizedBox(height: 20.0)),
                              ),
                            ),
                          ),
                        ),
                      ].divide(SizedBox(height: 20.0)),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 20.0, 0.0),
                      child: Row(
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
                              color: Color(0xFFF6190D),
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
                          if (FFAppState().isUpdateYN == 1)
                            Builder(
                              builder: (context) => FFButtonWidget(
                                onPressed: () async {
                                  _model.apiResulttUpdateFullConfiguration =
                                      await VistoraApiGroup
                                          .updateLeaveTypeFullConfigurationCall
                                          .call(
                                    puid: FFAppState().PublicUid,
                                    applicabilityType: _model
                                        .choiceChipsapplicabilityTypeValue,
                                    applicabledEmployeeStatus: _model
                                        .choiceChipsapplicabledEmployeeStatusValue,
                                    applicabledGender: _model
                                        .choiceChipsapplicabledGenderValue,
                                    leaveCreditedType: _model
                                        .choiceChipsleaveCreditedTypeValue,
                                    allowAdditionalLeaveOnJoin: _model
                                        .choiceChipsallowAdditionalLeaveOnJoinValue,
                                    roundOffCreditedLeaves: _model
                                        .choiceChipsroundOffCreditedLeavesValue,
                                    lapseLeaveYn:
                                        _model.choiceChipslapseLeaveYnValue,
                                    creditLeaveIfResignationPendingYn: _model
                                        .choiceChipscreditLeaveIfResignationPendingYnValue,
                                    empHalfDayLeaveRqstYN: _model
                                        .choiceChipsempHalfDayLeaveRqstYNValue,
                                    empLeaveRqstYN:
                                        _model.choiceChipsempLeaveRqstYNValue,
                                    empMaxRqstTenureType: _model
                                        .choiceChipsempMaxRqstTenureTypeValue,
                                    empMaxNoRqstTenure: _model
                                        .textFieldEmpMaxNoRqstTenureTextController
                                        .text,
                                    empMaxRqstYearType: _model
                                        .choiceChipsempMaxRqstYearTypeValue,
                                    empMaxNoRqstYear: _model
                                        .textFieldEmpMaxNoRqstYearTextController
                                        .text,
                                    empMaxRqstMonthType: _model
                                        .choiceChipsempMaxRqstMonthTypeValue,
                                    empMaxNoRqstMonth: _model
                                        .textFieldEmpMaxNoRqstMonthTextController
                                        .text,
                                    empMinLeaveRequiredToRqstType: _model
                                        .choiceChipsempMinLeaveRequiredToRqstTypeValue,
                                    empMinNoLeaveRequiredToRqst: _model
                                        .textFieldempMinNoLeaveRequiredToRqstTextController
                                        .text,
                                    maxNoContiniousLeaveAllowedType: _model
                                        .choiceChipsmaxNoContiniousLeaveAllowedTypeValue,
                                    maxNoContionousLeaveAllowedNo: _model
                                        .textFieldmaxNoContionousLeaveAllowedNoTextController
                                        .text,
                                    maxNoLeavesYearlyType: _model
                                        .choiceChipsmaxNoLeavesYearlyTypeValue,
                                    maxNoLeavesYearly: _model
                                        .textFieldmaxNoLeavesYearlyTextController
                                        .text,
                                    maxNoLeavesMonthlyType: _model
                                        .choiceChipsmaxNoLeavesYearlyTypeValue,
                                    maxNoLeavesMonthly: _model
                                        .textFieldmaxNoLeavesMonthlyTextController
                                        .text,
                                    empBackDtdLeaveYn: _model
                                        .choiceChipsempBackDtdLeaveYnValue,
                                    empBackDtdLeaveNo: _model
                                        .textFieldempBackDtdLeaveNoTextController
                                        .text,
                                    minDaysAdvncLeaveRqstType: _model
                                        .choiceChipsminDaysAdvncLeaveRqstTypeValue,
                                    minDaysAdvncLeaveRqstNo: _model
                                        .textFieldminDaysAdvncLeaveRqstNoTextController
                                        .text,
                                    empFutureDtdLeaveYn: _model
                                        .choiceChipsempFutureDtdLeaveYnValue,
                                    mngrFutureDtdLeaveYn: _model
                                        .choiceChipsmngrFutureDtdLeaveYnValue,
                                    hrFutureDtdLeaveYn: _model
                                        .choiceChipshrFutureDtdLeaveYnValue,
                                    mngrBackDtdLeaveYn: _model
                                        .choiceChipsmngrBackDtdLeaveYnValue,
                                    mngrBackDtdLeaveNo: _model
                                        .textFieldmngrBackDtdLeaveNoTextController
                                        .text,
                                    hrBackDtdLeaveYn:
                                        _model.choiceChipshrBackDtdLeaveYnValue,
                                    hrBackDtdLeaveNo: _model
                                        .textFieldhrBackDtdLeaveNoTextController
                                        .text,
                                    leaveApplctnDocRequiredYn: _model
                                        .choiceChipsleaveApplctnDocRequiredYnValue,
                                    docRequiredForLeavesNoAbove: _model
                                        .textFielddocRequiredForLeavesNoAboveTextController
                                        .text,
                                    raiseLeaveRqstAftrAttdncProcessedYn: _model
                                        .choiceChipsraiseLeaveRqstAftrAttdncProcessedYnValue,
                                    restrictLeaveRqstOnPendingResignationYn: _model
                                        .choiceChipsrestrictLeaveRqstOnPendingResignationYnValue,
                                    restrictLeaveRqstAftrJoiningForSpecicPeriodType:
                                        _model
                                            .choiceChipsrestrictLeaveRqstAftrJoiningForSpecicPeriodTypeValue,
                                    restrictLeaveRqstAftrJoiningForSpecicPeriodDaysNo:
                                        _model
                                            .textFieldrestrictLeaveRqstAftrJoiningForSpecicPeriodDaysNoTextController
                                            .text,
                                    excludeAbsentDaysYn:
                                        _model.checkboxexcludeAbsentDaysYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    specificEmpStatusLeaveApplicableYn: _model
                                        .choiceChipsspecificEmpStatusLeaveApplicableYnValue,
                                    empStatusProbationYn:
                                        _model.checkboxempStatusProbationYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    empStatusConfirmedYn:
                                        _model.checkboxempStatusConfirmedYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    empStatusResignedYn:
                                        _model.checkboxempStatusResignedYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    leaveRqstApplicableType: _model
                                        .choiceChipsleaveRqstApplicableTypeValue,
                                    applicableToGenderYn:
                                        _model.checkboxapplicableToGenderYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    applicabilityMaleYn:
                                        _model.checkboxapplicabilityMaleYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    applicabilityFemaleYn:
                                        _model.checkboxapplicabilityFemaleYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    applicabilityOtherYn:
                                        _model.checkboxapplicabilityOtherYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    enableThisLeaveBirthdayYn:
                                        _model.checkboxenableThisLeaveBirthdayYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    birthdayLeaveAdvanceDays: _model
                                        .textFieldbirthdayLeaveAdvanceDaysTextController
                                        .text,
                                    birthdayLeavePostDays: _model
                                        .textFieldbirthdayLeavePostDaysTextController
                                        .text,
                                    weddingAnniversaryLeaveYn:
                                        _model.checkboxweddingAnniversaryLeaveYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    weedingAnniversaryLeaveAdvanceDays: _model
                                        .textFieldweedingAnniversaryLeaveAdvanceDaysTextController
                                        .text,
                                    weddingAnniversaryLeavePostDays: _model
                                        .textFieldweddingAnniversaryLeavePostDaysTextController
                                        .text,
                                    advanceLeaveBalanceYn: _model
                                        .choiceChipsadvanceLeaveBalanceYnValue,
                                    advanceBalanceLimit: _model
                                        .textFieldadvanceBalanceLimitTextController
                                        .text,
                                    blockClubbingWithOtherLeavesYn: _model
                                        .choiceChipsblockClubbingWithOtherLeavesYnValue,
                                    leaveTypes: _model.dropDownleaveTypesValue,
                                    leaveDonationYn:
                                        _model.choiceChipsleaveDonationYnValue,
                                    donateLeaveEmpYn:
                                        _model.checkboxdonateLeaveEmpYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    donateLeaveManagerYn:
                                        _model.checkboxdonateLeaveManagerYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    donateLeaveHrYn:
                                        _model.checkboxdonateLeaveHrYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    maxAnnualLeaveDonation: _model
                                        .textFieldmaxAnnualLeaveDonationTextController
                                        .text,
                                    maxCarryForwardLeavesType: _model
                                        .choiceChipsmaxCarryForwardLeavesTypeValue,
                                    maxCarryForwardLeavesBalance: _model
                                        .textFieldmaxCarryForwardLeavesBalanceTextController
                                        .text,
                                    carryForwardMethod: _model
                                        .choiceChipscarryForwardMethodValue,
                                    carryForwardMethodDays: _model
                                        .textFieldcarryForwardMethodDaysTextController
                                        .text,
                                    nextYearBalanceUsageOfCrntYearYn: _model
                                        .choiceChipsnextYearBalanceUsageOfCrntYearYnValue,
                                    nextYearBalanceUsageOfCrntYearLimit: _model
                                        .textFieldnextYearBalanceUsageOfCrntYearLimitTextController
                                        .text,
                                    backdatedLeaveCancellationAfterCarryForwardYn:
                                        _model
                                            .choiceChipsbackdatedLeaveCancellationAfterCarryForwardYnValue,
                                    allowBackdatedLeaveAfterCarryForward: _model
                                        .choiceChipsallowBackdatedLeaveAfterCarryForwardValue,
                                    sendCarryForwardAlertYn: _model
                                        .choiceChipssendCarryForwardAlertYnValue,
                                    noOfDaysToSendAlertBeforeExpiry: _model
                                        .textFieldnoOfDaysToSendAlertBeforeExpiryTextController
                                        .text,
                                    alertMessage: _model
                                        .textFieldalertMessageTextController
                                        .text,
                                    includeWeeklyOffAsLeaveYn: _model
                                        .choiceChipsincludeWeeklyOffAsLeaveYnValue,
                                    includePostLeaveWeeklyOffYn: 'N/A',
                                    sandwichLeaveYn:
                                        _model.choiceChipsSandwichLeaveYnValue,
                                    requireAdvanceSubmissionToExcludeWeeklyOffType:
                                        _model
                                            .choiceChipsrequireAdvanceSubmissionToExcludeWeeklyOffTypeValue,
                                    advanceSubmissionDaysBeforeToExcludeWeeklyOff:
                                        _model
                                            .textFieldadvanceSubmissionDaysBeforeToExcludeWeeklyOffTextController
                                            .text,
                                    holidaysInLeaveCountYn: _model
                                        .choiceChipsholidaysInLeaveCountYnValue,
                                    includeWeekoffAndHolidayIfSpannedByLeaveYn:
                                        _model
                                            .choiceChipsincludeWeekoffAndHolidayIfSpannedByLeaveYnValue,
                                    requireAdvanceSubmissionToExcludeWeekoffAndHolidayType:
                                        _model
                                            .choiceChipsrequireAdvanceSubmissionToExcludeWeekoffAndHolidayTypeValue,
                                    advanceSubmissionDaysBeforeToExcludeWeekoffAndHoliday:
                                        _model
                                            .textFieldadvanceSubmissionDaysBeforeToExcludeWeekoffAndHolidayTextController
                                            .text,
                                  );

                                  if ((_model.apiResulttUpdateFullConfiguration
                                          ?.succeeded ??
                                      true)) {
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
                                          child: Container(
                                            width: MediaQuery.sizeOf(context)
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
                                      builder: (alertDialogContext) {
                                        return AlertDialog(
                                          title: Text('Error!'),
                                          content: Text(VistoraApiGroup
                                              .addLeaveTypeFullConfigurationCall
                                              .message(
                                            (_model.apiResultt9s?.jsonBody ??
                                                ''),
                                          )!),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Navigator.pop(
                                                  alertDialogContext),
                                              child: Text('Ok'),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  }

                                  Navigator.pop(context);

                                  safeSetState(() {});
                                },
                                text: 'Update',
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
                                  color: Color(0xFFFB912A),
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
                          if (FFAppState().isUpdateYN == 0)
                            Builder(
                              builder: (context) => FFButtonWidget(
                                onPressed: () async {
                                  _model.apiResultt9s = await VistoraApiGroup
                                      .addLeaveTypeFullConfigurationCall
                                      .call(
                                    puid: FFAppState().PublicUid,
                                    corpid: FFAppState().CorpId,
                                    applicabilityType: _model
                                        .choiceChipsapplicabilityTypeValue,
                                    applicabledEmployeeStatus: _model
                                        .choiceChipsapplicabledEmployeeStatusValue,
                                    applicabledGender: _model
                                        .choiceChipsapplicabledGenderValue,
                                    leaveCreditedType: _model
                                        .choiceChipsleaveCreditedTypeValue,
                                    allowAdditionalLeaveOnJoin: _model
                                        .choiceChipsallowAdditionalLeaveOnJoinValue,
                                    roundOffCreditedLeaves: _model
                                        .choiceChipsroundOffCreditedLeavesValue,
                                    lapseLeaveYn:
                                        _model.choiceChipslapseLeaveYnValue,
                                    creditLeaveIfResignationPendingYn: _model
                                        .choiceChipscreditLeaveIfResignationPendingYnValue,
                                    empHalfDayLeaveRqstYN: _model
                                        .choiceChipsempHalfDayLeaveRqstYNValue,
                                    empLeaveRqstYN:
                                        _model.choiceChipsempLeaveRqstYNValue,
                                    empMaxRqstTenureType: _model
                                        .choiceChipsempMaxRqstTenureTypeValue,
                                    empMaxNoRqstTenure: _model
                                        .textFieldEmpMaxNoRqstTenureTextController
                                        .text,
                                    empMaxRqstYearType: _model
                                        .choiceChipsempMaxRqstYearTypeValue,
                                    empMaxNoRqstYear: _model
                                        .textFieldEmpMaxNoRqstYearTextController
                                        .text,
                                    empMaxRqstMonthType: _model
                                        .choiceChipsempMaxRqstMonthTypeValue,
                                    empMaxNoRqstMonth: _model
                                        .textFieldEmpMaxNoRqstMonthTextController
                                        .text,
                                    empMinLeaveRequiredToRqstType: _model
                                        .choiceChipsempMinLeaveRequiredToRqstTypeValue,
                                    empMinNoLeaveRequiredToRqst: _model
                                        .textFieldempMinNoLeaveRequiredToRqstTextController
                                        .text,
                                    maxNoContiniousLeaveAllowedType: _model
                                        .choiceChipsmaxNoContiniousLeaveAllowedTypeValue,
                                    maxNoContionousLeaveAllowedNo: _model
                                        .textFieldmaxNoContionousLeaveAllowedNoTextController
                                        .text,
                                    maxNoLeavesYearlyType: _model
                                        .choiceChipsmaxNoLeavesYearlyTypeValue,
                                    maxNoLeavesYearly: _model
                                        .textFieldmaxNoLeavesYearlyTextController
                                        .text,
                                    maxNoLeavesMonthlyType: _model
                                        .choiceChipsmaxNoLeavesMonthlyTypeValue,
                                    maxNoLeavesMonthly: _model
                                        .textFieldmaxNoLeavesMonthlyTextController
                                        .text,
                                    empBackDtdLeaveYn: _model
                                        .choiceChipsempBackDtdLeaveYnValue,
                                    empBackDtdLeaveNo: _model
                                        .textFieldempBackDtdLeaveNoTextController
                                        .text,
                                    minDaysAdvncLeaveRqstType: _model
                                        .choiceChipsminDaysAdvncLeaveRqstTypeValue,
                                    minDaysAdvncLeaveRqstNo: _model
                                        .textFieldminDaysAdvncLeaveRqstNoTextController
                                        .text,
                                    empFutureDtdLeaveYn: _model
                                        .choiceChipsempFutureDtdLeaveYnValue,
                                    mngrFutureDtdLeaveYn: _model
                                        .choiceChipsmngrFutureDtdLeaveYnValue,
                                    hrFutureDtdLeaveYn: _model
                                        .choiceChipshrFutureDtdLeaveYnValue,
                                    mngrBackDtdLeaveYn: _model
                                        .choiceChipsmngrBackDtdLeaveYnValue,
                                    mngrBackDtdLeaveNo: _model
                                        .textFieldmngrBackDtdLeaveNoTextController
                                        .text,
                                    hrBackDtdLeaveYn:
                                        _model.choiceChipshrBackDtdLeaveYnValue,
                                    hrBackDtdLeaveNo: _model
                                        .textFieldhrBackDtdLeaveNoTextController
                                        .text,
                                    leaveApplctnDocRequiredYn: _model
                                        .choiceChipsleaveApplctnDocRequiredYnValue,
                                    docRequiredForLeavesNoAbove: _model
                                        .textFielddocRequiredForLeavesNoAboveTextController
                                        .text,
                                    raiseLeaveRqstAftrAttdncProcessedYn: _model
                                        .choiceChipsraiseLeaveRqstAftrAttdncProcessedYnValue,
                                    restrictLeaveRqstOnPendingResignationYn: _model
                                        .choiceChipsrestrictLeaveRqstOnPendingResignationYnValue,
                                    restrictLeaveRqstAftrJoiningForSpecicPeriodType:
                                        _model
                                            .choiceChipsrestrictLeaveRqstAftrJoiningForSpecicPeriodTypeValue,
                                    restrictLeaveRqstAftrJoiningForSpecicPeriodDaysNo:
                                        _model
                                            .textFieldrestrictLeaveRqstAftrJoiningForSpecicPeriodDaysNoTextController
                                            .text,
                                    excludeAbsentDaysYn:
                                        _model.checkboxexcludeAbsentDaysYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    specificEmpStatusLeaveApplicableYn: _model
                                        .choiceChipsspecificEmpStatusLeaveApplicableYnValue,
                                    empStatusProbationYn:
                                        _model.checkboxempStatusProbationYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    empStatusConfirmedYn:
                                        _model.checkboxempStatusConfirmedYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    empStatusResignedYn:
                                        _model.checkboxempStatusResignedYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    leaveRqstApplicableType: _model
                                        .choiceChipsleaveRqstApplicableTypeValue,
                                    applicableToGenderYn:
                                        _model.checkboxapplicableToGenderYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    applicabilityMaleYn:
                                        _model.checkboxapplicabilityMaleYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    applicabilityFemaleYn:
                                        _model.checkboxapplicabilityFemaleYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    applicabilityOtherYn:
                                        _model.checkboxapplicabilityOtherYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    enableThisLeaveBirthdayYn:
                                        _model.checkboxenableThisLeaveBirthdayYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    birthdayLeaveAdvanceDays: _model
                                        .textFieldbirthdayLeaveAdvanceDaysTextController
                                        .text,
                                    birthdayLeavePostDays: _model
                                        .textFieldbirthdayLeavePostDaysTextController
                                        .text,
                                    weddingAnniversaryLeaveYn:
                                        _model.checkboxweddingAnniversaryLeaveYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    weedingAnniversaryLeaveAdvanceDays: _model
                                        .textFieldweedingAnniversaryLeaveAdvanceDaysTextController
                                        .text,
                                    weddingAnniversaryLeavePostDays: _model
                                        .textFieldweddingAnniversaryLeavePostDaysTextController
                                        .text,
                                    advanceLeaveBalanceYn: _model
                                        .choiceChipsadvanceLeaveBalanceYnValue,
                                    advanceBalanceLimit: _model
                                        .textFieldadvanceBalanceLimitTextController
                                        .text,
                                    blockClubbingWithOtherLeavesYn: _model
                                        .choiceChipsblockClubbingWithOtherLeavesYnValue,
                                    leaveTypes: _model.dropDownleaveTypesValue,
                                    leaveDonationYn:
                                        _model.choiceChipsleaveDonationYnValue,
                                    donateLeaveEmpYn:
                                        _model.checkboxdonateLeaveEmpYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    donateLeaveManagerYn:
                                        _model.checkboxdonateLeaveManagerYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    donateLeaveHrYn:
                                        _model.checkboxdonateLeaveHrYnValue ==
                                                true
                                            ? 1
                                            : 0,
                                    maxAnnualLeaveDonation: _model
                                        .textFieldmaxAnnualLeaveDonationTextController
                                        .text,
                                    maxCarryForwardLeavesType: _model
                                        .choiceChipsmaxCarryForwardLeavesTypeValue,
                                    maxCarryForwardLeavesBalance: _model
                                        .textFieldmaxCarryForwardLeavesBalanceTextController
                                        .text,
                                    carryForwardMethod: _model
                                        .choiceChipscarryForwardMethodValue,
                                    carryForwardMethodDays: _model
                                        .textFieldcarryForwardMethodDaysTextController
                                        .text,
                                    nextYearBalanceUsageOfCrntYearYn: _model
                                        .choiceChipsnextYearBalanceUsageOfCrntYearYnValue,
                                    nextYearBalanceUsageOfCrntYearLimit: _model
                                        .textFieldnextYearBalanceUsageOfCrntYearLimitTextController
                                        .text,
                                    backdatedLeaveCancellationAfterCarryForwardYn:
                                        _model
                                            .choiceChipsbackdatedLeaveCancellationAfterCarryForwardYnValue,
                                    allowBackdatedLeaveAfterCarryForward: _model
                                        .choiceChipsallowBackdatedLeaveAfterCarryForwardValue,
                                    sendCarryForwardAlertYn: _model
                                        .choiceChipssendCarryForwardAlertYnValue,
                                    noOfDaysToSendAlertBeforeExpiry: _model
                                        .textFieldnoOfDaysToSendAlertBeforeExpiryTextController
                                        .text,
                                    alertMessage: _model
                                        .textFieldalertMessageTextController
                                        .text,
                                    includeWeeklyOffAsLeaveYn: _model
                                        .choiceChipsincludeWeeklyOffAsLeaveYnValue,
                                    includePostLeaveWeeklyOffYn: 'N/A',
                                    sandwichLeaveYn:
                                        _model.choiceChipsSandwichLeaveYnValue,
                                    requireAdvanceSubmissionToExcludeWeeklyOffType:
                                        _model
                                            .choiceChipsrequireAdvanceSubmissionToExcludeWeeklyOffTypeValue,
                                    advanceSubmissionDaysBeforeToExcludeWeeklyOff:
                                        _model
                                            .textFieldadvanceSubmissionDaysBeforeToExcludeWeeklyOffTextController
                                            .text,
                                    holidaysInLeaveCountYn: _model
                                        .choiceChipsholidaysInLeaveCountYnValue,
                                    includeWeekoffAndHolidayIfSpannedByLeaveYn:
                                        _model
                                            .choiceChipsincludeWeekoffAndHolidayIfSpannedByLeaveYnValue,
                                    requireAdvanceSubmissionToExcludeWeekoffAndHolidayType:
                                        _model
                                            .choiceChipsrequireAdvanceSubmissionToExcludeWeekoffAndHolidayTypeValue,
                                    advanceSubmissionDaysBeforeToExcludeWeekoffAndHoliday:
                                        _model
                                            .textFieldadvanceSubmissionDaysBeforeToExcludeWeekoffAndHolidayTextController
                                            .text,
                                  );

                                  if ((_model.apiResultt9s?.succeeded ??
                                      true)) {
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
                                          child: Container(
                                            width: MediaQuery.sizeOf(context)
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
                                      builder: (alertDialogContext) {
                                        return AlertDialog(
                                          title: Text('Error!'),
                                          content: Text(VistoraApiGroup
                                              .addLeaveTypeFullConfigurationCall
                                              .message(
                                            (_model.apiResultt9s?.jsonBody ??
                                                ''),
                                          )!),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Navigator.pop(
                                                  alertDialogContext),
                                              child: Text('Ok'),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  }

                                  Navigator.pop(context);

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
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color: Color(0xFF39EF5E),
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
                        ].divide(SizedBox(width: 10.0)),
                      ),
                    ),
                  ].divide(SizedBox(height: 24.0)),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
