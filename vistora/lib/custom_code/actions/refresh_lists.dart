// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future refreshLists() async {
  // Force refresh by updating any state variable
  FFAppState().update(() {
    // Update a temporary variable with current timestamp
    FFAppState().grossList = List.from(FFAppState().grossList);
    FFAppState().deductionsList = List.from(FFAppState().deductionsList);
    FFAppState().allowancesList = List.from(FFAppState().allowancesList);
  });
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
