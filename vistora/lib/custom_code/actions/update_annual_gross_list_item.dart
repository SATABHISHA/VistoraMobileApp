// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:convert';

// Update Gross List Item
Future updateAnnualGrossListItem(
  int indexFromList,
  double textFieldValue,
) async {
  // Get current App State data
  List<dynamic> currentGrossList = List.from(FFAppState().grossList ?? []);

  // Check if index is valid
  if (indexFromList >= 0 && indexFromList < currentGrossList.length) {
    // Update the calculatedValue for the specific index
    Map<String, dynamic> currentItem =
        Map<String, dynamic>.from(currentGrossList[indexFromList]);
    currentItem['annualCalculatedValue'] = textFieldValue;

    // Replace the item at the specific index
    currentGrossList[indexFromList] = currentItem;

    // Update App State with the modified list
    FFAppState().update(() {
      FFAppState().grossList = currentGrossList;
    });
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
