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

Future downloadAllMacoCustomSalarySlipsPdf(
  BuildContext context,
  String corpId,
  String companyName,
  String year,
  String month,
  String? status,
) async {
  try {
    const String baseUrl = 'https://vistora.sroy.es/public';
    const String apiUrl = '$baseUrl/api/salary-slips/download-all-custom-pdf';

    // Build query parameters
    final Map<String, String> queryParams = {
      'corpId': corpId,
      'companyName': companyName,
      'year': year,
      'month': month,
    };

    // Add status filter if provided
    if (status != null && status.isNotEmpty) {
      queryParams['status'] = status;
    }

    // Build the complete URL with query parameters
    final uri = Uri.parse(apiUrl).replace(queryParameters: queryParams);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Downloading custom salary slips...')),
    );

    // Download the file
    final response = await http.get(uri);
    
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
      final fileName = 'CustomSalarySlips_${corpId}_${year}_${month}_${DateTime.now().millisecondsSinceEpoch}.pdf';
      final filePath = '${directory!.path}/$fileName';
      
      // Save file
      final file = File(filePath);
      await file.writeAsBytes(response.bodyBytes);
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Downloaded successfully to Downloads folder'),
          duration: Duration(seconds: 5),
          backgroundColor: Colors.green,
        ),
      );
      return true;
    } else {
      throw 'Download failed with status: ${response.statusCode}';
    }
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Error: $e'),
        backgroundColor: Colors.red,
      ),
    );
    return false;
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
