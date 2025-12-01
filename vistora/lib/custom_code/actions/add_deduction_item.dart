// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future addDeductionItem(String componentName, String payType,
    String paymentNature, String formula, double calculatedValue) async {
  // Automatically calculate annual value (calculatedValue * 12)
  double annualCalculatedValue = calculatedValue * 12;

  // Create new item
  final newItem = {
    "componentName": componentName,
    "payType": payType,
    "paymentNature": paymentNature,
    "formula": formula,
    "calculatedValue": calculatedValue,
    "annualCalculatedValue": annualCalculatedValue,
    "isNewAddedYn": true
  };

  // Get current list
  final currentList = List<dynamic>.from(FFAppState().deductionsList);

  // Add new item
  currentList.add(newItem);

  // Update app state
  FFAppState().update(() {
    FFAppState().deductionsList = currentList;
  });
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
