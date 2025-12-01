// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:http/http.dart' as http;
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

Future downloadPayrollExcelReleaseBySubBranch(
    BuildContext context,
    String corpId,
    String companyName,
    String year,
    String month,
    String subBranch) async {
  try {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Downloading sub branch payroll...')),
    );

    // Construct the API URL
    final apiUrl =
        'https://vistora.sroy.es/public/api/payroll/export-released-excel'
        '?corpId=$corpId'
        '&companyName=${Uri.encodeComponent(companyName)}'
        '&year=$year'
        '&month=$month'
        '&subBranch=$subBranch';

    // Download the file
    final response = await http.get(Uri.parse(apiUrl));
    
    if (response.statusCode == 200) {
      // Get downloads directory
      Directory? directory;
      if (Platform.isAndroid) {
        directory = Directory('/storage/emulated/0/Download');
        if (!await directory.exists()) {
          directory = await getExternalStorageDirectory();
        }
      } else {
        directory = await getApplicationDocumentsDirectory();
      }
      
      // Create filename
      final fileName = 'Payroll_${subBranch}_${year}_${month}_${DateTime.now().millisecondsSinceEpoch}.xlsx';
      final filePath = '${directory!.path}/$fileName';
      
      // Save file
      final file = File(filePath);
      await file.writeAsBytes(response.bodyBytes);
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Downloaded to: ${directory.path}'),
          duration: Duration(seconds: 5),
        ),
      );
    } else {
      throw 'Download failed with status: ${response.statusCode}';
    }
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Error: $e')),
    );
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
