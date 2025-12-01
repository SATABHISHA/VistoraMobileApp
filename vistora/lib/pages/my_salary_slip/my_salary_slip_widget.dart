import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/form_field_controller.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'my_salary_slip_model.dart';
export 'my_salary_slip_model.dart';

class MySalarySlipWidget extends StatefulWidget {
  const MySalarySlipWidget({super.key});

  static String routeName = 'mySalarySlip';
  static String routePath = '/mySalarySlip';

  @override
  State<MySalarySlipWidget> createState() => _MySalarySlipWidgetState();
}

class _MySalarySlipWidgetState extends State<MySalarySlipWidget> {
  late MySalarySlipModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MySalarySlipModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    // Generate year list (last 5 years)
    final currentYear = DateTime.now().year;
    final yearList = List.generate(5, (index) => (currentYear - index).toString());

    // Month list
    final monthList = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFFF5F7FA),
        appBar: AppBar(
          backgroundColor: Color(0xFF0A92F8),
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            borderColor: Colors.transparent,
            borderRadius: 30.0,
            buttonSize: 46.0,
            icon: Icon(
              Icons.arrow_back_rounded,
              color: Colors.white,
              size: 25.0,
            ),
            onPressed: () async {
              context.pop();
            },
          ),
          title: Text(
            'My Salary Slip',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  fontFamily: 'Inter Tight',
                  color: Colors.white,
                  fontSize: 22.0,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.bold,
                ),
          ),
          actions: [],
          centerTitle: false,
          elevation: 2.0,
        ),
        body: SafeArea(
          top: true,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                // Header Card
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF0A92F8), Color(0xFF0566A8)],
                      stops: [0.0, 1.0],
                      begin: AlignmentDirectional(0.0, -1.0),
                      end: AlignmentDirectional(0, 1.0),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(20.0, 20.0, 20.0, 30.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 60.0,
                              height: 60.0,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [Color(0xFFEE8B42), Color(0xFFF25C1A)],
                                  begin: AlignmentDirectional(-1.0, -1.0),
                                  end: AlignmentDirectional(1.0, 1.0),
                                ),
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              child: Icon(
                                Icons.receipt_long_rounded,
                                color: Colors.white,
                                size: 32.0,
                              ),
                            ),
                            SizedBox(width: 16.0),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Generate Salary Slip',
                                    style: FlutterFlowTheme.of(context).headlineSmall.override(
                                          fontFamily: 'Inter Tight',
                                          color: Colors.white,
                                          fontSize: 20.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                  SizedBox(height: 4.0),
                                  Text(
                                    'Select month & year to download',
                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                          fontFamily: 'Inter',
                                          color: Color(0xFFE0E0E0),
                                          fontSize: 13.0,
                                          letterSpacing: 0.0,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // Form Card
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 24.0, 16.0, 24.0),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20.0),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x0F000000),
                          blurRadius: 12.0,
                          offset: Offset(0.0, 4.0),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Year Dropdown
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 32.0,
                                    height: 32.0,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [Color(0xFF4CAF50), Color(0xFF45A049)],
                                        begin: AlignmentDirectional(-1.0, -1.0),
                                        end: AlignmentDirectional(1.0, 1.0),
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    child: Icon(
                                      Icons.calendar_today_rounded,
                                      color: Colors.white,
                                      size: 18.0,
                                    ),
                                  ),
                                  SizedBox(width: 12.0),
                                  Text(
                                    'Select Year',
                                    style: FlutterFlowTheme.of(context).bodyLarge.override(
                                          fontFamily: 'Inter',
                                          color: Color(0xFF0A92F8),
                                          fontSize: 16.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                        ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 12.0),
                              FlutterFlowDropDown<String>(
                                controller: _model.yearDropDownValueController ??=
                                    FormFieldController<String>(null),
                                options: yearList,
                                onChanged: (val) => safeSetState(() => _model.yearDropDownValue = val),
                                width: double.infinity,
                                height: 56.0,
                                textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                                      fontFamily: 'Inter',
                                      color: Color(0xFF101213),
                                      fontSize: 15.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w500,
                                    ),
                                hintText: 'Choose year',
                                icon: Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  color: Color(0xFF0A92F8),
                                  size: 24.0,
                                ),
                                fillColor: Color(0xFFF5F7FA),
                                elevation: 2.0,
                                borderColor: Color(0xFFE0E0E0),
                                borderWidth: 1.0,
                                borderRadius: 12.0,
                                margin: EdgeInsetsDirectional.fromSTEB(16.0, 4.0, 16.0, 4.0),
                                hidesUnderline: true,
                              ),
                            ],
                          ),
                          SizedBox(height: 24.0),

                          // Month Dropdown
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 32.0,
                                    height: 32.0,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [Color(0xFF2196F3), Color(0xFF1976D2)],
                                        begin: AlignmentDirectional(-1.0, -1.0),
                                        end: AlignmentDirectional(1.0, 1.0),
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    child: Icon(
                                      Icons.event_rounded,
                                      color: Colors.white,
                                      size: 18.0,
                                    ),
                                  ),
                                  SizedBox(width: 12.0),
                                  Text(
                                    'Select Month',
                                    style: FlutterFlowTheme.of(context).bodyLarge.override(
                                          fontFamily: 'Inter',
                                          color: Color(0xFF0A92F8),
                                          fontSize: 16.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                        ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 12.0),
                              FlutterFlowDropDown<String>(
                                controller: _model.monthDropDownValueController ??=
                                    FormFieldController<String>(null),
                                options: monthList,
                                onChanged: (val) => safeSetState(() => _model.monthDropDownValue = val),
                                width: double.infinity,
                                height: 56.0,
                                textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                                      fontFamily: 'Inter',
                                      color: Color(0xFF101213),
                                      fontSize: 15.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w500,
                                    ),
                                hintText: 'Choose month',
                                icon: Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  color: Color(0xFF0A92F8),
                                  size: 24.0,
                                ),
                                fillColor: Color(0xFFF5F7FA),
                                elevation: 2.0,
                                borderColor: Color(0xFFE0E0E0),
                                borderWidth: 1.0,
                                borderRadius: 12.0,
                                margin: EdgeInsetsDirectional.fromSTEB(16.0, 4.0, 16.0, 4.0),
                                hidesUnderline: true,
                              ),
                            ],
                          ),
                          SizedBox(height: 32.0),

                          // Generate Button
                          FFButtonWidget(
                            onPressed: (_model.yearDropDownValue == null ||
                                    _model.monthDropDownValue == null)
                                ? null
                                : () async {
                                    // First check if salary is released
                                    _model.payrollStatusResult = await VistoraEmployeeApiGroup
                                        .getEmployeePayrollStatusCall
                                        .call(
                                      corpId: FFAppState().CorpId,
                                      companyName: FFAppState().UserCompanyName,
                                      year: _model.yearDropDownValue,
                                      month: _model.monthDropDownValue,
                                    );

                                    if (_model.payrollStatusResult?.succeeded ?? false) {
                                      // Check if employee's salary is released
                                      final statusData = (_model.payrollStatusResult?.jsonBody ?? {});
                                      final employees = statusData['data'] as List? ?? [];
                                      final myStatus = employees.firstWhere(
                                        (emp) => emp['empcode']?.toString() == FFAppState().UserEmpCode,
                                        orElse: () => null,
                                      );

                                      if (myStatus != null && myStatus['status']?.toString() == 'Released') {
                                        // Salary is released, download PDF
                                        final pdfUrl = 'http://vistora.sroy.es/public/api/salary-slip/download-pdf/' +
                                            '${FFAppState().CorpId}/' +
                                            '${FFAppState().UserEmpCode}/' +
                                            '${_model.yearDropDownValue}/' +
                                            '${_model.monthDropDownValue}/' +
                                            '${FFAppState().UserCompanyName}';
                                        
                                        await launchURL(pdfUrl);
                                        
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Opening salary slip...',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 14.0,
                                              ),
                                            ),
                                            duration: Duration(milliseconds: 2000),
                                            backgroundColor: Color(0xFF4CAF50),
                                          ),
                                        );
                                      } else {
                                        // Salary not released yet
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Salary slip not generated yet. Please contact HR.',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 14.0,
                                              ),
                                            ),
                                            duration: Duration(milliseconds: 4000),
                                            backgroundColor: Color(0xFFFFA726),
                                          ),
                                        );
                                      }
                                    } else {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Failed to check salary status. Please try again.',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 14.0,
                                            ),
                                          ),
                                          duration: Duration(milliseconds: 3000),
                                          backgroundColor: Color(0xFFF44336),
                                        ),
                                      );
                                    }

                                    safeSetState(() {});
                                  },
                            text: 'Generate & Download',
                            icon: Icon(
                              Icons.download_rounded,
                              size: 20.0,
                            ),
                            options: FFButtonOptions(
                              width: double.infinity,
                              height: 56.0,
                              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                              iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                              color: Color(0xFF0A92F8),
                              textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                    fontFamily: 'Inter Tight',
                                    color: Colors.white,
                                    fontSize: 16.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                  ),
                              elevation: 3.0,
                              borderSide: BorderSide(
                                color: Colors.transparent,
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(14.0),
                              disabledColor: Colors.grey[300],
                              disabledTextColor: Colors.grey[500],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Info Card
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 24.0),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFFEE8B42).withOpacity(0.1), Color(0xFFF25C1A).withOpacity(0.05)],
                        begin: AlignmentDirectional(-1.0, 0.0),
                        end: AlignmentDirectional(1.0, 0.0),
                      ),
                      borderRadius: BorderRadius.circular(16.0),
                      border: Border.all(
                        color: Color(0xFFEE8B42).withOpacity(0.3),
                        width: 1.0,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Icon(
                            Icons.info_outline_rounded,
                            color: Color(0xFFEE8B42),
                            size: 24.0,
                          ),
                          SizedBox(width: 12.0),
                          Expanded(
                            child: Text(
                              'Your salary slip will be downloaded as a PDF file. Make sure you have selected the correct month and year.',
                              style: FlutterFlowTheme.of(context).bodySmall.override(
                                    fontFamily: 'Inter',
                                    color: Color(0xFF424242),
                                    fontSize: 13.0,
                                    letterSpacing: 0.0,
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ),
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
