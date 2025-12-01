// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
Future<String> convertListViewsToJson(
  List<dynamic> grossItems,
  List<dynamic> allowancesItems,
  List<dynamic> deductionsItems,
) async {
  // Convert Gross items
  List<Map<String, dynamic>> grossArray = grossItems.map((item) {
    return {
      'componentName': item['componentName'] ?? '',
      'paymentNature': item['paymentNature'] ?? '',
      'formula': item['formula'] ?? '',
      'calculatedValue': item['calculatedValue'] ?? 0.0,
    };
  }).toList();

  // Convert Allowances items
  List<Map<String, dynamic>> allowancesArray = allowancesItems.map((item) {
    return {
      'componentName': item['componentName'] ?? '',
      'monthlyRemuneration': item['MonthlyRemuneration'] ?? 0.0,
    };
  }).toList();

  // Convert Deductions items
  List<Map<String, dynamic>> deductionsArray = deductionsItems.map((item) {
    return {
      'componentName': item['componentName'] ?? '',
      'paymentNature': item['paymentNature'] ?? '',
      'formula': item['formula'] ?? '',
      'calculatedValue': item['calculatedValue'] ?? 0.0,
    };
  }).toList();

  // Create final JSON structure
  Map<String, dynamic> finalJson = {
    'Gross': grossArray,
    'Allowances': allowancesArray,
    'Deductions': deductionsArray,
  };

  // Convert to JSON string
  return jsonEncode(finalJson);
}
