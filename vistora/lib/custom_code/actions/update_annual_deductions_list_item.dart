// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future updateAnnualDeductionsListItem(
  int indexFromList,
  double textFieldValue,
) async {
  // Get current App State data
  List<dynamic> currentDeductionsList =
      List.from(FFAppState().deductionsList ?? []);

  // Check if index is valid
  if (indexFromList >= 0 && indexFromList < currentDeductionsList.length) {
    // Update the calculatedValue for the specific index
    Map<String, dynamic> currentItem =
        Map<String, dynamic>.from(currentDeductionsList[indexFromList]);
    currentItem['annualCalculatedValue'] = textFieldValue;

    // Replace the item at the specific index
    currentDeductionsList[indexFromList] = currentItem;

    // Update App State with the modified list
    FFAppState().update(() {
      FFAppState().deductionsList = currentDeductionsList;
    });
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
