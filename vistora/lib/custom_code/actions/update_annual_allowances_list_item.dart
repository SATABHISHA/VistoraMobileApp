// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future updateAnnualAllowancesListItem(
  int indexFromList,
  double textFieldValue,
) async {
  // Get current App State data
  List<dynamic> currentAllowancesList =
      List.from(FFAppState().allowancesList ?? []);

  // Check if index is valid
  if (indexFromList >= 0 && indexFromList < currentAllowancesList.length) {
    // Update the calculatedValue for the specific index
    Map<String, dynamic> currentItem =
        Map<String, dynamic>.from(currentAllowancesList[indexFromList]);
    currentItem['annualCalculatedValue'] = textFieldValue;

    // Replace the item at the specific index
    currentAllowancesList[indexFromList] = currentItem;

    // Update App State with the modified list
    FFAppState().update(() {
      FFAppState().allowancesList = currentAllowancesList;
    });
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
