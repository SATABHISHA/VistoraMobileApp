// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:ui';

import 'package:vistora/custom_code/widgets/multi_section_export_widget.dart';

import 'dart:typed_data';
import 'package:flutter/rendering.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
// Import the widget that holds the keys

Future<void> generateMultiSectionPDF(BuildContext context) async {
  try {
    final pdf = pw.Document();
    final keys = [MultiSectionExportWidget.key1, MultiSectionExportWidget.key2];

    for (var key in keys) {
      final boundary =
          key.currentContext!.findRenderObject() as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ImageByteFormat.png);
      final pngBytes = byteData!.buffer.asUint8List();
      final imageProvider = pw.MemoryImage(pngBytes);

      pdf.addPage(pw.Page(
        build: (pw.Context context) =>
            pw.Center(child: pw.Image(imageProvider)),
      ));
    }

    await Printing.sharePdf(
        bytes: await pdf.save(), filename: 'multi_section.pdf');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('PDF generated and shared successfully.')),
    );
  } catch (e) {
    print("PDF generation error: $e");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Error generating PDF.')),
    );
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
