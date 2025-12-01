// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

// Global map to store keys - accessible from widgets
final Map<String, GlobalKey> _componentKeys = {};

String initializeSalaryKey() {
  String keyId = 'salary_${DateTime.now().millisecondsSinceEpoch}';
  _componentKeys[keyId] = GlobalKey();
  return keyId;
}

// Helper function to get key - for use in widgets
GlobalKey? getSalaryGlobalKey(String keyId) {
  return _componentKeys[keyId];
}

Future<String> exportSalaryComponent(
  String keyId,
  String fileName,
  String title,
) async {
  try {
    GlobalKey? componentKey = _componentKeys[keyId];

    if (componentKey?.currentContext == null) {
      print('Component not ready for export');
      return 'Error: Component not ready';
    }

    await Future.delayed(const Duration(milliseconds: 300));

    RenderRepaintBoundary boundary = componentKey!.currentContext!
        .findRenderObject() as RenderRepaintBoundary;

    ui.Image image = await boundary.toImage(pixelRatio: 2.0);
    ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);

    if (byteData == null) {
      print('Failed to capture screenshot');
      return 'Error: Failed to capture screenshot';
    }

    Uint8List imageBytes = byteData.buffer.asUint8List();
    final pdf = pw.Document();
    final pdfImage = pw.MemoryImage(imageBytes);

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(20),
        build: (pw.Context context) {
          return pw.Column(
            children: [
              if (title.isNotEmpty) ...[
                pw.Text(
                  title,
                  style: pw.TextStyle(
                      fontSize: 24, fontWeight: pw.FontWeight.bold),
                ),
                pw.SizedBox(height: 20),
              ],
              pw.Expanded(
                child: pw.Image(pdfImage, fit: pw.BoxFit.contain),
              ),
              pw.SizedBox(height: 20),
              pw.Text(
                'Generated on: ${DateTime.now().toString().substring(0, 19)}',
                style: pw.TextStyle(fontSize: 10),
              ),
            ],
          );
        },
      ),
    );

    final pdfBytes = await pdf.save();
    final String finalFileName = fileName.isNotEmpty
        ? fileName
        : 'salary_${DateTime.now().millisecondsSinceEpoch}.pdf';

    if (Platform.isAndroid || Platform.isIOS) {
      await Printing.sharePdf(bytes: pdfBytes, filename: finalFileName);
    } else {
      try {
        final directory = await getDownloadsDirectory();
        if (directory != null) {
          final file = File('${directory.path}/$finalFileName');
          await file.writeAsBytes(pdfBytes);
          print('PDF saved to: ${file.path}');
        } else {
          await Printing.sharePdf(bytes: pdfBytes, filename: finalFileName);
        }
      } catch (e) {
        await Printing.sharePdf(bytes: pdfBytes, filename: finalFileName);
      }
    }

    print('PDF export completed successfully');
    return 'Success: PDF exported successfully';
  } catch (e) {
    print('Export error: $e');
    return 'Error: $e';
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
