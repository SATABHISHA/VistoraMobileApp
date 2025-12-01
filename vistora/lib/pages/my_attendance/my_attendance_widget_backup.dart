import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'my_attendance_model.dart';
export 'my_attendance_model.dart';

class MyAttendanceWidget extends StatefulWidget {
  const MyAttendanceWidget({super.key});

  static String routeName = 'myAttendance';
  static String routePath = '/myAttendance';

  @override
  State<MyAttendanceWidget> createState() => _MyAttendanceWidgetState();
}

class _MyAttendanceWidgetState extends State<MyAttendanceWidget> {
  late MyAttendanceModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MyAttendanceModel());
    
    // Initialize with current month and year
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        _model.monthDropDownValue = DateTime.now().month.toString();
        _model.yearDropDownValue = DateTime.now().year.toString();
      });
    });
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  Future<void> _loadAttendanceData() async {
    if (_model.monthDropDownValue == null || _model.yearDropDownValue == null) return;
    
    // Fetch attendance data
    _model.attendanceApiResult = await VistoraEmployeeApiGroup
        .fetchIndividualEmployeeAttendanceCall
        .call(
      corpId: FFAppState().CorpId,
      userName: FFAppState().LoginUserName,
      empCode: FFAppState().UserEmpCode,
      companyName: FFAppState().UserCompanyName,
      month: int.parse(_model.monthDropDownValue!),
      year: int.parse(_model.yearDropDownValue!),
    );
    
    // Fetch holidays data
    _model.holidaysApiResult = await VistoraEmployeeApiGroup
        .fetchAllHolidayListByCorpIdCall
        .call(corpId: FFAppState().CorpId);
    
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    // Generate month and year lists
    final monthList = [
      {'value': '1', 'name': 'January'},
      {'value': '2', 'name': 'February'},
      {'value': '3', 'name': 'March'},
      {'value': '4', 'name': 'April'},
      {'value': '5', 'name': 'May'},
      {'value': '6', 'name': 'June'},
      {'value': '7', 'name': 'July'},
      {'value': '8', 'name': 'August'},
      {'value': '9', 'name': 'September'},
      {'value': '10', 'name': 'October'},
      {'value': '11', 'name': 'November'},
      {'value': '12', 'name': 'December'},
    ];
    
    final currentYear = DateTime.now().year;
    final yearList = List.generate(5, (index) => (currentYear - index).toString());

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
            'My Attendance',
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
                        Text(
                          'Hello, ${FFAppState().LoginUserName}',
                          style: FlutterFlowTheme.of(context).headlineSmall.override(
                                fontFamily: 'Inter Tight',
                                color: Colors.white,
                                fontSize: 20.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        SizedBox(height: 8.0),
                        Text(
                          'Track your attendance history',
                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                fontFamily: 'Inter',
                                color: Color(0xFFE0E0E0),
                                fontSize: 14.0,
                                letterSpacing: 0.0,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Filter Section
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 4.0,
                        color: Color(0x0F000000),
                        offset: Offset(0.0, 2.0),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Select Month & Year',
                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                fontFamily: 'Inter',
                                color: Color(0xFF14181B),
                                fontSize: 14.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        SizedBox(height: 12.0),
                        Row(
                          children: [
                            Expanded(
                              child: FlutterFlowDropDown<String>(
                                controller: _model.monthDropDownValueController ??=
                                    FormFieldController<String>(
                                  _model.monthDropDownValue ??= DateTime.now().month.toString(),
                                ),
                                options: monthList.map((e) => e['value'] as String).toList(),
                                optionLabels: monthList.map((e) => e['name'] as String).toList(),
                                onChanged: (val) async {
                                  setState(() => _model.monthDropDownValue = val);
                                  await _loadAttendanceData();
                                },
                                width: double.infinity,
                                height: 50.0,
                                textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                                      fontFamily: 'Inter',
                                      color: Color(0xFF14181B),
                                      letterSpacing: 0.0,
                                    ),
                                hintText: 'Month',
                                icon: Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  color: Color(0xFF757575),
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
                            ),
                            SizedBox(width: 12.0),
                            Expanded(
                              child: FlutterFlowDropDown<String>(
                                controller: _model.yearDropDownValueController ??=
                                    FormFieldController<String>(
                                  _model.yearDropDownValue ??= DateTime.now().year.toString(),
                                ),
                                options: yearList,
                                onChanged: (val) async {
                                  setState(() => _model.yearDropDownValue = val);
                                  await _loadAttendanceData();
                                },
                                width: double.infinity,
                                height: 50.0,
                                textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                                      fontFamily: 'Inter',
                                      color: Color(0xFF14181B),
                                      letterSpacing: 0.0,
                                    ),
                                hintText: 'Year',
                                icon: Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  color: Color(0xFF757575),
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
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // Attendance List
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 20.0, 16.0, 20.0),
                  child: (_model.monthDropDownValue == null || _model.yearDropDownValue == null)
                      ? Center(
                          child: Padding(
                            padding: EdgeInsets.all(40.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.event_note_rounded,
                                  size: 64.0,
                                  color: Colors.grey[400],
                                ),
                                SizedBox(height: 16.0),
                                Text(
                                  'Select month and year to view attendance',
                                  style: FlutterFlowTheme.of(context).bodyLarge.override(
                                        fontFamily: 'Inter',
                                        color: Colors.grey[600],
                                        letterSpacing: 0.0,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        )
                      : FutureBuilder<List<dynamic>>(\n                          future: Future.wait([\n                            _loadAttendanceData().then((_) => _model.attendanceApiResult),\n                          ]),
                          builder: (context, snapshot) {
                      // Customize what your widget looks like when it's loading.
                      if (!snapshot.hasData) {
                        return Center(
                          child: SizedBox(
                            width: 50.0,
                            height: 50.0,
                            child: CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Color(0xFF0A92F8),
                              ),
                            ),
                          ),
                        );
                      }
                      final attendanceResponse = snapshot.data!;
                      return Builder(
                        builder: (context) {
                          final attendanceData = VistoraEmployeeApiGroup
                                  .fetchIndividualEmployeeAttendanceCall
                                  .attendance(
                                    attendanceResponse.jsonBody,
                                  )
                                  ?.toList() ??
                              [];
                          
                          if (attendanceData.isEmpty) {
                            return Center(
                              child: Padding(
                                padding: EdgeInsets.all(40.0),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.event_busy_rounded,
                                      size: 64.0,
                                      color: Colors.grey[400],
                                    ),
                                    SizedBox(height: 16.0),
                                    Text(
                                      'No attendance records found',
                                      style: FlutterFlowTheme.of(context).bodyLarge.override(
                                            fontFamily: 'Inter',
                                            color: Colors.grey[600],
                                            letterSpacing: 0.0,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }

                          return ListView.builder(
                            padding: EdgeInsets.zero,
                            primary: false,
                            shrinkWrap: true,
                            scrollDirection: Axis.vertical,
                            itemCount: attendanceData.length,
                            itemBuilder: (context, attendanceDataIndex) {
                              final attendanceDataItem = attendanceData[attendanceDataIndex];
                              final checkIn = getJsonField(attendanceDataItem, r'''$.checkIn''')?.toString() ?? 'N/A';
                              final checkOut = getJsonField(attendanceDataItem, r'''$.checkOut''')?.toString() ?? 'N/A';
                              final status = getJsonField(attendanceDataItem, r'''$.status''')?.toString() ?? 'N/A';
                              final dateOnly = getJsonField(attendanceDataItem, r'''$.dateOnly''')?.toString() ?? '';
                              final fullDate = getJsonField(attendanceDataItem, r'''$.fullDate''')?.toString() ?? '';

                              Color statusColor;
                              IconData statusIcon;
                              if (status.toLowerCase().contains('present')) {
                                statusColor = Color(0xFF4CAF50);
                                statusIcon = Icons.check_circle_rounded;
                              } else if (status.toLowerCase().contains('absent')) {
                                statusColor = Color(0xFFF44336);
                                statusIcon = Icons.cancel_rounded;
                              } else if (status.toLowerCase().contains('leave')) {
                                statusColor = Color(0xFFFF9800);
                                statusIcon = Icons.event_busy_rounded;
                              } else {
                                statusColor = Color(0xFF9E9E9E);
                                statusIcon = Icons.help_outline_rounded;
                              }

                              return Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 12.0),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(16.0),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Color(0x0F000000),
                                        blurRadius: 8.0,
                                        offset: Offset(0.0, 2.0),
                                      ),
                                    ],
                                  ),
                                  child: Padding(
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
                                                    dateOnly,
                                                    style: FlutterFlowTheme.of(context).headlineSmall.override(
                                                          fontFamily: 'Inter Tight',
                                                          color: Color(0xFF0A92F8),
                                                          fontSize: 18.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight: FontWeight.bold,
                                                        ),
                                                  ),
                                                  SizedBox(height: 4.0),
                                                  Text(
                                                    fullDate,
                                                    style: FlutterFlowTheme.of(context).bodySmall.override(
                                                          fontFamily: 'Inter',
                                                          color: Colors.grey[600],
                                                          fontSize: 12.0,
                                                          letterSpacing: 0.0,
                                                        ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Container(
                                              padding: EdgeInsetsDirectional.fromSTEB(12.0, 6.0, 12.0, 6.0),
                                              decoration: BoxDecoration(
                                                color: statusColor.withOpacity(0.1),
                                                borderRadius: BorderRadius.circular(20.0),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Icon(
                                                    statusIcon,
                                                    color: statusColor,
                                                    size: 16.0,
                                                  ),
                                                  SizedBox(width: 6.0),
                                                  Text(
                                                    status,
                                                    style: FlutterFlowTheme.of(context).bodySmall.override(
                                                          fontFamily: 'Inter',
                                                          color: statusColor,
                                                          fontSize: 12.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight: FontWeight.w600,
                                                        ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 16.0),
                                        Divider(height: 1.0, color: Colors.grey[200]),
                                        SizedBox(height: 16.0),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: _buildTimeCard(
                                                context: context,
                                                title: 'Check In',
                                                time: checkIn,
                                                icon: Icons.login_rounded,
                                                color: Color(0xFF4CAF50),
                                              ),
                                            ),
                                            SizedBox(width: 12.0),
                                            Expanded(
                                              child: _buildTimeCard(
                                                context: context,
                                                title: 'Check Out',
                                                time: checkOut,
                                                icon: Icons.logout_rounded,
                                                color: Color(0xFFFF5722),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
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
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTimeCard({
    required BuildContext context,
    required String title,
    required String time,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withOpacity(0.1), color.withOpacity(0.05)],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0.0),
        ),
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 32.0,
                  height: 32.0,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Icon(
                    icon,
                    color: color,
                    size: 18.0,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.0),
            Text(
              title,
              style: FlutterFlowTheme.of(context).bodySmall.override(
                    fontFamily: 'Inter',
                    color: Colors.grey[600],
                    fontSize: 11.0,
                    letterSpacing: 0.0,
                  ),
            ),
            SizedBox(height: 4.0),
            Text(
              time,
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'Inter',
                    color: color,
                    fontSize: 14.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
