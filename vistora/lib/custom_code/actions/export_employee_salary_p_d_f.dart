// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import '/custom_code/actions/index.dart';
import '/flutter_flow/custom_functions.dart';

import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:universal_html/html.dart' as html;

// For mobile platforms only (not needed in this solution)
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

Future<String> exportEmployeeSalaryPDF(String apiResponseJson) async {
  try {
    print('Starting HTML export process');

    // Parse the API response with error handling
    Map<String, dynamic> data;
    try {
      final parsed = json.decode(apiResponseJson);
      if (parsed is Map<String, dynamic>) {
        if (parsed.containsKey('status') && parsed.containsKey('data')) {
          data = parsed['data'] ?? {};
        } else {
          data = parsed;
        }
      } else {
        return 'Error: Invalid data format';
      }
    } catch (e) {
      return 'Error: Invalid JSON - $e';
    }

    // Extract basic employee info
    final empCode = data['empCode']?.toString() ?? 'N/A';
    final companyName = data['companyName']?.toString() ?? 'N/A';
    final corpId = data['corpId']?.toString() ?? 'N/A';
    final ctc = data['ctc']?.toString() ?? '0';
    final ctcYearly = data['ctcYearly']?.toString() ?? '0';
    final monthlyBasic = data['monthlyBasic']?.toString() ?? '0';
    final payGroup = data['payGroup']?.toString() ?? '';
    final salaryRevisionMonth = data['salaryRevisionMonth']?.toString() ?? '';
    final arrearWithEffectFrom = data['arrearWithEffectFrom']?.toString() ?? '';
    final leaveEnchashOnGross = data['leaveEnchashOnGross']?.toString() ?? '0';
    final performanceBonus = data['performanceBonus']?.toString() ?? '0';

    // Extract array data
    List<dynamic> grossList = _extractArray(data, 'grossList');
    List<dynamic> otherBenefits = _extractArray(data, 'otherBenifits');
    List<dynamic> deductions = _extractArray(data, 'recurringDeductions');

    print(
        'Arrays extracted - Gross: ${grossList.length}, Benefits: ${otherBenefits.length}, Deductions: ${deductions.length}');

    // Calculate summary totals
    double totalGross = 0;
    double totalDeductions = 0;

    for (var item in grossList) {
      if (item is Map && item['calculatedValue'] != null) {
        totalGross += double.tryParse(item['calculatedValue'].toString()) ?? 0;
      }
    }

    for (var item in deductions) {
      if (item is Map && item['calculatedValue'] != null) {
        totalDeductions +=
            double.tryParse(item['calculatedValue'].toString()) ?? 0;
      }
    }

    double netSalary = totalGross - totalDeductions;

    // For web platform - Create full HTML report
    if (kIsWeb) {
      try {
        // Create HTML content
        String htmlContent = '''
        <!DOCTYPE html>
        <html>
        <head>
          <title>Salary Structure - $empCode</title>
          <style>
            body { 
              font-family: Arial, sans-serif; 
              margin: 30px; 
              color: #333;
              line-height: 1.4;
            }
            h1 { 
              color: #2c3e50; 
              text-align: center; 
              padding-bottom: 10px;
              border-bottom: 1px solid #eee;
            }
            h2 {
              color: #3498db;
              margin-top: 20px;
              font-size: 18px;
              padding-bottom: 5px;
              border-bottom: 1px dashed #ddd;
            }
            .info-box {
              background: #f8f9fa;
              padding: 15px;
              border-radius: 5px;
              margin-bottom: 20px;
              box-shadow: 0 1px 3px rgba(0,0,0,0.1);
            }
            .section {
              margin-bottom: 25px;
            }
            .label {
              font-weight: bold;
              min-width: 150px;
              display: inline-block;
            }
            .value {
              color: #2c3e50;
            }
            .row {
              margin-bottom: 8px;
            }
            table {
              width: 100%;
              border-collapse: collapse;
              margin-top: 10px;
            }
            th, td {
              padding: 8px;
              text-align: left;
              border-bottom: 1px solid #ddd;
            }
            th {
              background-color: #f2f2f2;
              font-weight: bold;
            }
            tr:nth-child(even) {
              background-color: #f9f9f9;
            }
            .summary {
              background-color: #fff8e1;
              padding: 15px;
              border-radius: 5px;
              margin-top: 20px;
              border: 1px solid #ffe082;
            }
            .total {
              font-weight: bold;
              color: #e65100;
            }
            .footer {
              margin-top: 30px;
              text-align: center;
              font-size: 12px;
              color: #7f8c8d;
              border-top: 1px solid #eee;
              padding-top: 10px;
            }
            .currency {
              white-space: nowrap;
            }
            @media print {
              body {
                margin: 1cm;
              }
              .no-print {
                display: none;
              }
              button {
                display: none;
              }
            }
          </style>
        </head>
        <body>
          <h1>EMPLOYEE SALARY STRUCTURE</h1>
          
          <div class="section">
            <div class="info-box">
              <div class="row"><span class="label">Employee Code:</span> <span class="value">$empCode</span></div>
              <div class="row"><span class="label">Company Name:</span> <span class="value">$companyName</span></div>
              <div class="row"><span class="label">Corp ID:</span> <span class="value">$corpId</span></div>
              <div class="row"><span class="label">Pay Group:</span> <span class="value">$payGroup</span></div>
            </div>
          </div>
          
          <div class="section">
            <h2>Salary Details</h2>
            <div class="info-box">
              <div class="row"><span class="label">CTC Monthly:</span> <span class="value currency">Rs. $ctc</span></div>
              <div class="row"><span class="label">CTC Yearly:</span> <span class="value currency">Rs. $ctcYearly</span></div>
              <div class="row"><span class="label">Monthly Basic:</span> <span class="value currency">Rs. $monthlyBasic</span></div>
              <div class="row"><span class="label">Leave Encashment:</span> <span class="value currency">Rs. $leaveEnchashOnGross</span></div>
              <div class="row"><span class="label">Performance Bonus:</span> <span class="value currency">Rs. $performanceBonus</span></div>
              <div class="row"><span class="label">Salary Revision:</span> <span class="value">$salaryRevisionMonth</span></div>
              <div class="row"><span class="label">Arrear Effect From:</span> <span class="value">$arrearWithEffectFrom</span></div>
            </div>
          </div>
        ''';

        // Add Gross Benefits section if available
        if (grossList.isNotEmpty) {
          htmlContent += '''
          <div class="section">
            <h2>Gross Benefits</h2>
            <table>
              <tr>
                <th>Component</th>
                <th>Payment Nature</th>
                <th>Formula</th>
                <th>Amount</th>
              </tr>
          ''';

          for (var item in grossList) {
            if (item is Map) {
              final name = item['componentName']?.toString() ?? 'Unknown';
              final nature = item['paymentNature']?.toString() ?? '';
              final formula = item['formula']?.toString() ?? '';
              final value = item['calculatedValue']?.toString() ?? '0';

              htmlContent += '''
              <tr>
                <td>$name</td>
                <td>$nature</td>
                <td>$formula</td>
                <td class="currency">Rs. $value</td>
              </tr>
              ''';
            }
          }

          htmlContent += '</table></div>';
        }

        // Add Other Benefits section if available
        if (otherBenefits.isNotEmpty) {
          htmlContent += '''
          <div class="section">
            <h2>Other Benefits</h2>
            <table>
              <tr>
                <th>Component</th>
                <th>Amount</th>
              </tr>
          ''';

          for (var item in otherBenefits) {
            if (item is Map) {
              final name = item['componentName']?.toString() ?? 'Unknown';
              final value = item['calculatedValue']?.toString() ?? '0';

              htmlContent += '''
              <tr>
                <td>$name</td>
                <td class="currency">Rs. $value</td>
              </tr>
              ''';
            }
          }

          htmlContent += '</table></div>';
        }

        // Add Deductions section if available
        if (deductions.isNotEmpty) {
          htmlContent += '''
          <div class="section">
            <h2>Deductions</h2>
            <table>
              <tr>
                <th>Component</th>
                <th>Payment Nature</th>
                <th>Formula</th>
                <th>Amount</th>
              </tr>
          ''';

          for (var item in deductions) {
            if (item is Map) {
              final name = item['componentName']?.toString() ?? 'Unknown';
              final nature = item['paymentNature']?.toString() ?? '';
              final formula = item['formula']?.toString() ?? '';
              final value = item['calculatedValue']?.toString() ?? '0';

              htmlContent += '''
              <tr>
                <td>$name</td>
                <td>$nature</td>
                <td>$formula</td>
                <td class="currency">Rs. $value</td>
              </tr>
              ''';
            }
          }

          htmlContent += '</table></div>';
        }

        // Add Summary section
        htmlContent += '''
          <div class="section">
            <h2>Summary</h2>
            <div class="summary">
              <div class="row"><span class="label">Total Gross:</span> <span class="value currency">Rs. ${totalGross.toStringAsFixed(2)}</span></div>
              <div class="row"><span class="label">Total Deductions:</span> <span class="value currency">Rs. ${totalDeductions.toStringAsFixed(2)}</span></div>
              <div class="row"><span class="label total">Net Salary:</span> <span class="value total currency">Rs. ${netSalary.toStringAsFixed(2)}</span></div>
            </div>
          </div>
          
          <div class="footer">
            <p>Generated on ${DateTime.now().toString().substring(0, 19)}</p>
            <p>This document contains confidential salary information</p>
            <button class="no-print" onclick="window.print()">Print this report</button>
          </div>
        </body>
        </html>
        ''';

        // Create blob and download link
        final blob = html.Blob([htmlContent], 'text/html');
        final url = html.Url.createObjectUrlFromBlob(blob);

        // Open the HTML in a new tab
        html.window.open(url, '_blank');

        // Clean up
        html.Url.revokeObjectUrl(url);

        return 'Success: Detailed salary report opened in a new tab';
      } catch (e) {
        print('HTML generation error: $e');
        return 'Error generating HTML report: $e';
      }
    }
    // For mobile platforms - Create simple PDF (this won't be used in web)
    else {
      final pdf = pw.Document();

      pdf.addPage(
        pw.Page(
          build: (context) => pw.Center(
            child: pw.Text('PDF for mobile - not needed for web'),
          ),
        ),
      );

      final bytes = await pdf.save();
      final fileName = 'Salary_$empCode.pdf';

      await Printing.sharePdf(bytes: bytes, filename: fileName);
      return 'Success: PDF shared as $fileName';
    }
  } catch (e) {
    print('Export Error: $e');
    return 'Error: $e';
  }
}

// Helper function to extract arrays from data
List<dynamic> _extractArray(Map<String, dynamic> data, String key) {
  try {
    final value = data[key];
    if (value == null) return [];

    if (value is List) {
      return value;
    } else if (value is String && value.isNotEmpty) {
      try {
        final decoded = json.decode(value);
        if (decoded is List) {
          return decoded;
        }
      } catch (e) {
        print('Error parsing JSON for $key: $e');
      }
    }
  } catch (e) {
    print('Error extracting $key: $e');
  }

  return [];
}
