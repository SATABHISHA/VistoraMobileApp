// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

final GlobalKey section1Key = GlobalKey();
final GlobalKey section2Key = GlobalKey();

class MultiSectionExportWidget extends StatelessWidget {
  const MultiSectionExportWidget({Key? key}) : super(key: key);

  static GlobalKey get key1 => section1Key;
  static GlobalKey get key2 => section2Key;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RepaintBoundary(
          key: section1Key,
          child: SingleChildScrollView(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                children: List.generate(20, (i) => Text('Section 1 - Item $i')),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        RepaintBoundary(
          key: section2Key,
          child: SingleChildScrollView(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                children: List.generate(20, (i) => Text('Section 2 - Item $i')),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// Set your widget name, define your parameter, and then add the
// boilerplate code using the green button on the right!
