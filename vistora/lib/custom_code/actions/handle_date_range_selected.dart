// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future handleDateRangeSelected() async {
  // The dates are already saved in AppState by the widget
  // You can do additional processing here if needed

  // Example: Format the dates for display
  String startDateFormatted =
      DateFormat('MM/dd/yyyy').format(FFAppState().selectedStartDate!);
  String endDateFormatted =
      DateFormat('MM/dd/yyyy').format(FFAppState().selectedEndDate!);

  print('Selected date range: $startDateFormatted to $endDateFormatted');

  // You can also update other AppState variables or do API calls here
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
