// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<bool> deleteDeductionItemByIndex(int index) async {
  try {
    // Get current list
    final currentList = List<dynamic>.from(FFAppState().deductionsList);

    // Check if index is valid
    if (index < 0 || index >= currentList.length) {
      print('Invalid index: $index. List length: ${currentList.length}');
      return false;
    }

    // Remove item at specified index
    currentList.removeAt(index);

    // Update app state
    FFAppState().update(() {
      FFAppState().deductionsList = currentList;
    });

    print('Successfully deleted deduction item at index: $index');
    return true;
  } catch (e) {
    print('Error deleting deduction item at index $index: $e');
    return false;
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
