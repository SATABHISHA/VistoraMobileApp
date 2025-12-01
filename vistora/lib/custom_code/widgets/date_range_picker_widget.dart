// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:vistora/flutter_flow/flutter_flow_widgets.dart';

import 'package:syncfusion_flutter_datepicker/datepicker.dart';

class DateRangePickerWidget extends StatefulWidget {
  const DateRangePickerWidget({
    Key? key,
    this.width,
    this.height, // Optional parameter
    this.onRangeSelected,
  }) : super(key: key);

  final double? width;
  final double? height; // Height is optional
  final Future<dynamic> Function()? onRangeSelected;

  @override
  _DateRangePickerWidgetState createState() => _DateRangePickerWidgetState();
}

class _DateRangePickerWidgetState extends State<DateRangePickerWidget>
    with SingleTickerProviderStateMixin {
  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now().add(Duration(days: 7));
  bool _isRangeSelected = false;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  // Define light theme colors
  final Color backgroundColor = Colors.white;
  final Color cardColor = Colors.white;
  final Color borderColor = Color(0xFFE0E0E0);
  final Color footerColor = Color(0xFFF5F5F5);
  final Color primaryColor = Color(0xFF3B82F6); // Bright blue
  final Color accentColor = Color(0xFF8B5CF6); // Purple
  final Color primaryLightColor = Color(0xFFDBEAFE); // Light blue
  final Color textColor = Color(0xFF1F2937); // Dark gray
  final Color secondaryTextColor = Color(0xFF6B7280); // Medium gray

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 400),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Calculate an appropriate default height based on available space
    final defaultHeight = MediaQuery.of(context).size.height * 0.6;

    // Format dates for display
    // final dateFormat = DateFormat('MMM dd, yyyy');
    final dateFormat = DateFormat('dd/MM/yyyy');
    final startDateStr = dateFormat.format(_startDate);
    final endDateStr = dateFormat.format(_endDate);

    return FadeTransition(
      opacity: _fadeAnimation,
      child: Container(
        width: widget.width ?? double.infinity,
        height: widget.height ??
            defaultHeight, // Use provided height or calculate default
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              blurRadius: 20,
              color: Color(0x19000000),
              offset: Offset(0, 5),
              spreadRadius: 1,
            ),
            BoxShadow(
              blurRadius: 4,
              color: Color(0x0C000000),
              offset: Offset(0, 2),
              spreadRadius: 0,
            ),
          ],
          border: Border.all(
            color: borderColor,
            width: 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            // Premium header with gradient
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [primaryColor, accentColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              padding: EdgeInsets.symmetric(vertical: 18),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.calendar_today_rounded,
                      color: Colors.white,
                      size: 22,
                    ),
                    SizedBox(width: 10),
                    Text(
                      'Select Date Range\nFor Leave Request',
                      style: TextStyle(
                        fontFamily: 'Readex Pro',
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Date Range Display
            AnimatedContainer(
              duration: Duration(milliseconds: 300),
              height: _isRangeSelected ? null : 0,
              margin: EdgeInsets.only(
                top: _isRangeSelected ? 14 : 0,
                left: 16,
                right: 16,
                bottom: _isRangeSelected ? 6 : 0,
              ),
              padding: EdgeInsets.symmetric(
                vertical: _isRangeSelected ? 12 : 0,
                horizontal: _isRangeSelected ? 16 : 0,
              ),
              decoration: BoxDecoration(
                color: primaryLightColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: primaryColor.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: _isRangeSelected
                  ? Row(
                      children: [
                        Icon(
                          Icons.date_range_rounded,
                          color: primaryColor,
                          size: 20,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            '$startDateStr to $endDateStr',
                            style: TextStyle(
                              fontFamily: 'Readex Pro',
                              color: textColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Material(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(15),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(15),
                            onTap: () {
                              setState(() {
                                _isRangeSelected = false;
                                _startDate = DateTime.now();
                                _endDate =
                                    DateTime.now().add(Duration(days: 7));
                              });
                            },
                            child: Padding(
                              padding: EdgeInsets.all(5),
                              child: Icon(
                                Icons.clear,
                                color: secondaryTextColor,
                                size: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  : SizedBox(),
            ),

            // Calendar
            Expanded(
              child: Theme(
                // Force light theme for the calendar
                data: ThemeData.light().copyWith(
                  colorScheme: ColorScheme.light(
                    primary: primaryColor,
                    onPrimary: Colors.white,
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  child: SfDateRangePicker(
                    onSelectionChanged: _onSelectionChanged,
                    selectionMode: DateRangePickerSelectionMode.range,
                    initialSelectedRange: PickerDateRange(
                      _startDate,
                      _endDate,
                    ),
                    startRangeSelectionColor: primaryColor,
                    endRangeSelectionColor: primaryColor,
                    rangeSelectionColor: primaryLightColor,
                    selectionColor: primaryColor,
                    todayHighlightColor: accentColor,
                    showNavigationArrow: true,
                    enablePastDates: true,
                    monthViewSettings: DateRangePickerMonthViewSettings(
                      firstDayOfWeek: 1,
                      viewHeaderStyle: DateRangePickerViewHeaderStyle(
                        textStyle: TextStyle(
                          fontFamily: 'Readex Pro',
                          fontWeight: FontWeight.w500,
                          color: secondaryTextColor,
                          fontSize: 12,
                        ),
                      ),
                      dayFormat: 'EEE',
                    ),
                    monthCellStyle: DateRangePickerMonthCellStyle(
                      textStyle: TextStyle(
                        color: textColor,
                        fontSize: 13,
                      ),
                      todayTextStyle: TextStyle(
                        color: accentColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                      leadingDatesTextStyle: TextStyle(
                        color: secondaryTextColor.withOpacity(0.5),
                        fontSize: 13,
                      ),
                      trailingDatesTextStyle: TextStyle(
                        color: secondaryTextColor.withOpacity(0.5),
                        fontSize: 13,
                      ),
                    ),
                    headerStyle: DateRangePickerHeaderStyle(
                      textStyle: TextStyle(
                        fontFamily: 'Readex Pro',
                        fontWeight: FontWeight.w600,
                        color: textColor,
                        fontSize: 16,
                      ),
                      backgroundColor: Colors.transparent,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ),

            // Buttons section with premium styling
            Container(
              padding: EdgeInsets.fromLTRB(16, 10, 16, 20),
              decoration: BoxDecoration(
                color: footerColor,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: Row(
                children: [
                  // Cancel Button
                  Expanded(
                    flex: 2,
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: borderColor,
                          width: 1,
                        ),
                      ),
                      child: TextButton(
                        onPressed: () {
                          setState(() {
                            _startDate = DateTime.now();
                            _endDate = DateTime.now().add(Duration(days: 7));
                            _isRangeSelected = false;
                          });
                        },
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        child: Text(
                          'Reset',
                          style: TextStyle(
                            fontFamily: 'Readex Pro',
                            color: secondaryTextColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),

                  // Apply Button
                  Expanded(
                    flex: 3,
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: primaryColor.withOpacity(0.3),
                            blurRadius: 8,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          // Store the dates in FlutterFlow AppState
                          FFAppState().update(() {
                            FFAppState().selectedStartDate = _startDate;
                            FFAppState().selectedEndDate = _endDate;
                          });

                          // Call the callback if provided
                          if (widget.onRangeSelected != null) {
                            widget.onRangeSelected!();
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          padding: EdgeInsets.zero,
                          elevation: 0,
                        ),
                        child: Text(
                          'Request For Leave',
                          style: TextStyle(
                            fontFamily: 'Readex Pro',
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onSelectionChanged(DateRangePickerSelectionChangedArgs args) {
    setState(() {
      if (args.value is PickerDateRange) {
        _startDate = args.value.startDate ?? _startDate;
        _endDate = args.value.endDate ?? _startDate;
        _isRangeSelected = true;
      }
    });
  }
}
// Set your widget name, define your parameter, and then add the
// boilerplate code using the green button on the right!
