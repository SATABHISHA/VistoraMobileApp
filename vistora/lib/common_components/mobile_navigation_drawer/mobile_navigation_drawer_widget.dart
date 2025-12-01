import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as path;
import 'dart:io';
import 'dart:typed_data';
import 'mobile_navigation_drawer_model.dart';
export 'mobile_navigation_drawer_model.dart';

class MobileNavigationDrawerWidget extends StatefulWidget {
  const MobileNavigationDrawerWidget({super.key});

  @override
  State<MobileNavigationDrawerWidget> createState() =>
      _MobileNavigationDrawerWidgetState();
}

class _MobileNavigationDrawerWidgetState
    extends State<MobileNavigationDrawerWidget> {
  late MobileNavigationDrawerModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MobileNavigationDrawerModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();
    final isAdmin = FFAppState().UserAdminYN == 1;

    return Container(
      width: 280.0,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0A92F8), Color(0xFF0566A8)],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(0.0, -1.0),
          end: AlignmentDirectional(0, 1.0),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          // Header Section
          Container(
            width: double.infinity,
            padding: EdgeInsetsDirectional.fromSTEB(20.0, 50.0, 20.0, 30.0),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0566A8), Color(0xFF0A92F8)],
                stops: [0.0, 1.0],
                begin: AlignmentDirectional(-1.0, 0.0),
                end: AlignmentDirectional(1.0, 0),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => _showImageSourceDialog(context),
                  child: Stack(
                    children: [
                      Container(
                        width: 70.0,
                        height: 70.0,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Color(0xFFEE8B42),
                            width: 3.0,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(35.0),
                          child: FutureBuilder<Uint8List?>(
                            future: _loadProfileImage(),
                            builder: (context, snapshot) {
                              if (snapshot.hasData && snapshot.data != null) {
                                return Image.memory(
                                  snapshot.data!,
                                  fit: BoxFit.cover,
                                );
                              }
                              return Image.network(
                                'https://images.unsplash.com/photo-1499952127939-9bbf5af6c51c?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHJhbmRvbXx8fHx8fHx8fDE3NDgxNDE4NDV8&ixlib=rb-4.1.0&q=80&w=1080',
                                fit: BoxFit.cover,
                              );
                            },
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 24.0,
                          height: 24.0,
                          decoration: BoxDecoration(
                            color: Color(0xFFEE8B42),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white,
                              width: 2.0,
                            ),
                          ),
                          child: Icon(
                            Icons.camera_alt,
                            color: Colors.white,
                            size: 12.0,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16.0),
                Text(
                  FFAppState().LoginUserName,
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
                  FFAppState().UserLoginEmail,
                  style: FlutterFlowTheme.of(context).bodySmall.override(
                        fontFamily: 'Inter',
                        color: Color(0xFFE0E0E0),
                        fontSize: 13.0,
                        letterSpacing: 0.0,
                      ),
                ),
                SizedBox(height: 4.0),
                Container(
                  padding: EdgeInsetsDirectional.fromSTEB(10.0, 4.0, 10.0, 4.0),
                  decoration: BoxDecoration(
                    color: isAdmin ? Color(0xFFEE8B42) : Color(0xFF4CAF50),
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Text(
                    isAdmin ? 'Admin' : 'User',
                    style: FlutterFlowTheme.of(context).bodySmall.override(
                          fontFamily: 'Inter',
                          color: Colors.white,
                          fontSize: 11.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
              ],
            ),
          ),

          // Menu Items
          Expanded(
            child: Container(
              width: double.infinity,
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  // Home
                  _buildMenuItem(
                    context: context,
                    icon: Icons.home_rounded,
                    title: 'Home',
                    onTap: () {
                      Navigator.pop(context);
                      context.pushNamed('Home1');
                    },
                  ),

                  // Attendance
                  _buildMenuItem(
                    context: context,
                    icon: Icons.access_time_rounded,
                    title: 'Attendance',
                    onTap: () {
                      Navigator.pop(context);
                      context.pushNamed('myAttendance');
                    },
                  ),

                  // Holidays
                  _buildMenuItem(
                    context: context,
                    icon: Icons.calendar_today_rounded,
                    title: 'Holidays',
                    onTap: () async {
                      Navigator.pop(context);
                      // Fetch holidays data
                      _model.holidaysApiResult = await VistoraEmployeeApiGroup
                          .fetchAllHolidayListByCorpIdCall
                          .call(corpId: FFAppState().CorpId);
                      
                      // Show holidays bottom sheet with data
                      showModalBottomSheet(
                        context: context,
                        backgroundColor: Colors.transparent,
                        isScrollControlled: true,
                        builder: (context) => _buildHolidaysBottomSheet(
                          context, 
                          _model.holidaysApiResult,
                        ),
                      );
                    },
                  ),

                  // Salary Slip
                  _buildMenuItem(
                    context: context,
                    icon: Icons.receipt_long_rounded,
                    title: 'Salary Slip',
                    onTap: () {
                      Navigator.pop(context);
                      context.pushNamed('mySalarySlip');
                    },
                  ),

                  // Admin-only menu items
                  if (isAdmin) ...[
                    Divider(color: Colors.white30, thickness: 1.0, height: 20.0),
                    
                    // Payroll
                    _buildMenuItem(
                      context: context,
                      icon: Icons.account_balance_wallet_rounded,
                      title: 'Payroll',
                      onTap: () {
                        Navigator.pop(context);
                        context.pushNamed('PayrollMonthSelection');
                      },
                    ),

                    // HR Desk - Hidden as per requirement
                    // _buildMenuItem(
                    //   context: context,
                    //   icon: Icons.business_center_rounded,
                    //   title: 'HR Desk',
                    //   onTap: () {
                    //     Navigator.pop(context);
                    //     // Show HR Desk quick actions
                    //     showModalBottomSheet(
                    //       context: context,
                    //       backgroundColor: Colors.transparent,
                    //       isScrollControlled: true,
                    //       builder: (context) => _buildHrDeskBottomSheet(context),
                    //     );
                    //   },
                    // ),
                  ],
                ],
              ),
            ),
          ),

          // Footer
          Container(
            padding: EdgeInsetsDirectional.fromSTEB(20.0, 20.0, 20.0, 30.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Divider(color: Colors.white30, thickness: 1.0),
                SizedBox(height: 12.0),
                Text(
                  'Vistora HRMS',
                  style: FlutterFlowTheme.of(context).bodySmall.override(
                        fontFamily: 'Inter',
                        color: Colors.white70,
                        fontSize: 12.0,
                        letterSpacing: 0.0,
                      ),
                ),
                SizedBox(height: 4.0),
                Text(
                  'Version 1.0.0',
                  style: FlutterFlowTheme.of(context).bodySmall.override(
                        fontFamily: 'Inter',
                        color: Colors.white54,
                        fontSize: 10.0,
                        letterSpacing: 0.0,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      splashColor: Colors.white24,
      highlightColor: Colors.white12,
      child: Container(
        padding: EdgeInsetsDirectional.fromSTEB(20.0, 16.0, 20.0, 16.0),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Container(
              width: 40.0,
              height: 40.0,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Icon(
                icon,
                color: Colors.white,
                size: 22.0,
              ),
            ),
            SizedBox(width: 16.0),
            Expanded(
              child: Text(
                title,
                style: FlutterFlowTheme.of(context).bodyLarge.override(
                      fontFamily: 'Inter',
                      color: Colors.white,
                      fontSize: 16.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: Colors.white70,
              size: 20.0,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHolidaysBottomSheet(BuildContext context, ApiCallResponse? holidaysResult) {
    // Extract holidays data
    final holidaysData = holidaysResult?.jsonBody ?? {};
    final dataList = (holidaysData['data'] as List?) ?? [];
    
    // Find company holidays
    List<dynamic> companyHolidays = [];
    for (var yearData in dataList) {
      final companies = (yearData['companies'] as List?) ?? [];
      for (var company in companies) {
        if (company['companyName'] == FFAppState().UserCompanyName) {
          companyHolidays = (company['holidays'] as List?) ?? [];
          break;
        }
      }
      if (companyHolidays.isNotEmpty) break;
    }

    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.5,
      maxChildSize: 0.9,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24.0),
              topRight: Radius.circular(24.0),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle bar
              Container(
                margin: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 12.0),
                width: 50.0,
                height: 4.0,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
              // Title
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20.0, 8.0, 20.0, 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Company Holidays',
                      style: FlutterFlowTheme.of(context).headlineSmall.override(
                            fontFamily: 'Inter Tight',
                            color: Color(0xFF0A92F8),
                            fontSize: 20.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.close, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              Divider(height: 1.0),
              // Content - scrollable
              Expanded(
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(20.0, 16.0, 20.0, 16.0),
                  child: companyHolidays.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.event_available_rounded,
                                size: 64.0,
                                color: Colors.grey[400],
                              ),
                              SizedBox(height: 16.0),
                              Text(
                                'No holidays scheduled',
                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                      fontFamily: 'Inter',
                                      color: Colors.grey[600],
                                      letterSpacing: 0.0,
                                    ),
                              ),
                            ],
                          ),
                        )
                      : ListView.separated(
                          controller: scrollController,
                          itemCount: companyHolidays.length,
                          separatorBuilder: (context, index) => SizedBox(height: 12.0),
                          itemBuilder: (context, index) {
                            final holiday = companyHolidays[index];
                            final holidayName = holiday['holidayName']?.toString() ?? 'Holiday';
                            final holidayDate = holiday['holidayDate']?.toString() ?? '';
                            final description = holiday['description']?.toString() ?? '';
                            
                            return Container(
                              decoration: BoxDecoration(
                                color: Color(0xFFF5F7FA),
                                borderRadius: BorderRadius.circular(12.0),
                                border: Border.all(
                                  color: Color(0xFF0A92F8).withOpacity(0.2),
                                  width: 1.0,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(16.0),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 48.0,
                                      height: 48.0,
                                      decoration: BoxDecoration(
                                        color: Color(0xFF0A92F8).withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(12.0),
                                      ),
                                      child: Icon(
                                        Icons.celebration_rounded,
                                        color: Color(0xFF0A92F8),
                                        size: 24.0,
                                      ),
                                    ),
                                    SizedBox(width: 12.0),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            holidayName,
                                            style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                  fontFamily: 'Inter',
                                                  color: Color(0xFF14181B),
                                                  fontSize: 15.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                          ),
                                          SizedBox(height: 4.0),
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.calendar_today,
                                                size: 14.0,
                                                color: Colors.grey[600],
                                              ),
                                              SizedBox(width: 4.0),
                                              Text(
                                                holidayDate,
                                                style: FlutterFlowTheme.of(context).bodySmall.override(
                                                      fontFamily: 'Inter',
                                                      color: Colors.grey[600],
                                                      fontSize: 13.0,
                                                      letterSpacing: 0.0,
                                                    ),
                                              ),
                                            ],
                                          ),
                                          if (description.isNotEmpty) ...[
                                            SizedBox(height: 4.0),
                                            Text(
                                              description,
                                              style: FlutterFlowTheme.of(context).bodySmall.override(
                                                    fontFamily: 'Inter',
                                                    color: Colors.grey[700],
                                                    fontSize: 12.0,
                                                    letterSpacing: 0.0,
                                                  ),
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHrDeskBottomSheet(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.4,
      maxChildSize: 0.85,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24.0),
              topRight: Radius.circular(24.0),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle bar
              Container(
                margin: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 12.0),
                width: 50.0,
                height: 4.0,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
              // Title
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20.0, 8.0, 20.0, 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'HR Desk Quick Actions',
                      style: FlutterFlowTheme.of(context).headlineSmall.override(
                            fontFamily: 'Inter Tight',
                            color: Color(0xFF0A92F8),
                            fontSize: 18.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.close, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              Divider(height: 1.0),
              // Quick Actions Grid - scrollable
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(16.0, 20.0, 16.0, 20.0),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: _buildQuickActionCard(
                                context: context,
                                icon: Icons.people_alt_rounded,
                                title: 'Employees',
                                color: Color(0xFF4CAF50),
                                onTap: () {
                                  Navigator.pop(context);
                                  context.pushNamed('EmplloyeeDirectory');
                                },
                              ),
                            ),
                            SizedBox(width: 12.0),
                            Expanded(
                              child: _buildQuickActionCard(
                                context: context,
                                icon: Icons.assignment_turned_in_rounded,
                                title: 'Attendance',
                                color: Color(0xFF2196F3),
                                onTap: () {
                                  Navigator.pop(context);
                                  context.pushNamed('AttendanceCompanyDashboard');
                                },
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12.0),
                        Row(
                          children: [
                            Expanded(
                              child: _buildQuickActionCard(
                                context: context,
                                icon: Icons.description_rounded,
                                title: 'Reports',
                                color: Color(0xFFFF9800),
                                onTap: () {
                                  Navigator.pop(context);
                                  context.pushNamed('AttendanceManagement');
                                },
                              ),
                            ),
                            SizedBox(width: 12.0),
                            Expanded(
                              child: _buildQuickActionCard(
                                context: context,
                                icon: Icons.settings_rounded,
                                title: 'Settings',
                                color: Color(0xFF9C27B0),
                                onTap: () {
                                  Navigator.pop(context);
                                  context.pushNamed('SettingsPage');
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildQuickActionCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.0),
      child: Container(
        height: 110.0,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color, color.withOpacity(0.7)],
            begin: AlignmentDirectional(-1.0, -1.0),
            end: AlignmentDirectional(1.0, 1.0),
          ),
          borderRadius: BorderRadius.circular(16.0),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 8.0,
              offset: Offset(0.0, 4.0),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 50.0,
              height: 50.0,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: Colors.white,
                size: 26.0,
              ),
            ),
            SizedBox(height: 12.0),
            Text(
              title,
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'Inter',
                    color: Colors.white,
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

  // Show dialog to select image source
  void _showImageSourceDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          title: Text(
            'Update Profile Picture',
            style: FlutterFlowTheme.of(context).headlineSmall.override(
              fontFamily: 'Inter Tight',
              color: Color(0xFF0A92F8),
              fontSize: 18.0,
              letterSpacing: 0.0,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Container(
                  width: 48.0,
                  height: 48.0,
                  decoration: BoxDecoration(
                    color: Color(0xFF4CAF50).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Icon(
                    Icons.camera_alt_rounded,
                    color: Color(0xFF4CAF50),
                    size: 24.0,
                  ),
                ),
                title: Text(
                  'Take Photo',
                  style: FlutterFlowTheme.of(context).bodyLarge.override(
                    fontFamily: 'Inter',
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                onTap: () {
                  Navigator.pop(dialogContext);
                  _pickImage(ImageSource.camera);
                },
              ),
              SizedBox(height: 8.0),
              ListTile(
                leading: Container(
                  width: 48.0,
                  height: 48.0,
                  decoration: BoxDecoration(
                    color: Color(0xFF2196F3).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Icon(
                    Icons.photo_library_rounded,
                    color: Color(0xFF2196F3),
                    size: 24.0,
                  ),
                ),
                title: Text(
                  'Choose from Gallery',
                  style: FlutterFlowTheme.of(context).bodyLarge.override(
                    fontFamily: 'Inter',
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                onTap: () {
                  Navigator.pop(dialogContext);
                  _pickImage(ImageSource.gallery);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(
                'Cancel',
                style: TextStyle(color: Colors.grey[600]),
              ),
            ),
          ],
        );
      },
    );
  }

  // Pick image from camera or gallery
  Future<void> _pickImage(ImageSource source) async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: source,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 85,
      );

      if (image != null) {
        // Show confirmation dialog
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (BuildContext dialogContext) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.0),
              ),
              title: Text(
                'Confirm Profile Picture',
                style: FlutterFlowTheme.of(context).headlineSmall.override(
                  fontFamily: 'Inter Tight',
                  color: Color(0xFF0A92F8),
                  fontSize: 18.0,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12.0),
                    child: Image.file(
                      File(image.path),
                      width: 200.0,
                      height: 200.0,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(height: 16.0),
                  Text(
                    'Use this photo as your profile picture?',
                    textAlign: TextAlign.center,
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'Inter',
                      letterSpacing: 0.0,
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext, false),
                  child: Text(
                    'Cancel',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.pop(dialogContext, true),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF0A92F8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  child: Text(
                    'Confirm',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            );
          },
        );

        if (confirmed == true) {
          // Save to SQLite
          final bytes = await File(image.path).readAsBytes();
          await _saveProfileImage(bytes);
          
          // Refresh UI
          setState(() {});
          
          // Show success message
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Profile picture updated successfully'),
              backgroundColor: Color(0xFF4CAF50),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
          );
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error picking image: $e'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
      );
    }
  }

  // Get database instance
  Future<Database> _getDatabase() async {
    final databasesPath = await getDatabasesPath();
    final dbPath = path.join(databasesPath, 'vistora_profile.db');
    
    return await openDatabase(
      dbPath,
      version: 1,
      onCreate: (Database db, int version) async {
        await db.execute(
          'CREATE TABLE profile (id INTEGER PRIMARY KEY, user_id TEXT, image_data BLOB)',
        );
      },
    );
  }

  // Save profile image to SQLite
  Future<void> _saveProfileImage(Uint8List imageBytes) async {
    final db = await _getDatabase();
    final userId = FFAppState().UserLoginEmail;
    
    // Check if profile exists
    final existing = await db.query(
      'profile',
      where: 'user_id = ?',
      whereArgs: [userId],
    );
    
    if (existing.isNotEmpty) {
      // Update existing
      await db.update(
        'profile',
        {'image_data': imageBytes},
        where: 'user_id = ?',
        whereArgs: [userId],
      );
    } else {
      // Insert new
      await db.insert(
        'profile',
        {
          'user_id': userId,
          'image_data': imageBytes,
        },
      );
    }
  }

  // Load profile image from SQLite
  Future<Uint8List?> _loadProfileImage() async {
    try {
      final db = await _getDatabase();
      final userId = FFAppState().UserLoginEmail;
      
      final results = await db.query(
        'profile',
        where: 'user_id = ?',
        whereArgs: [userId],
      );
      
      if (results.isNotEmpty) {
        return results.first['image_data'] as Uint8List?;
      }
      return null;
    } catch (e) {
      print('Error loading profile image: $e');
      return null;
    }
  }
}
