import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';

String? intToString(int? number) {
  if (number == null) return null;
  return number.toString();
}

String? customDateFormat(String? dateInput) {
  try {
    // Clean and parse ISO date
    final cleanedInput = dateInput!.trim();
    final dateTime = DateTime.parse(cleanedInput);
    return DateFormat('dd-MM-yyyy').format(dateTime);
  } catch (e) {
    return 'Invalid Date';
  }
}

String? getUploadedFileName(FFUploadedFile? file) {
  if (file != null && file.name != null && file.name!.isNotEmpty) {
    return file.name;
  }
  return null;
}

bool? searchFromList(
  String? textSearchFor,
  String? textSearchIn,
) {
  if (textSearchIn == null || textSearchFor == null) {
    return false;
  }
  return textSearchIn.toLowerCase().contains(textSearchFor.toLowerCase());
}

int? getIdByNameFromDropDown(
  List<dynamic>? dataList,
  String? selectedName,
  String? columnIdName,
  String? columnNameToMatchSelectedName,
) {
  if (dataList == null || selectedName == null) return null;

  final match = dataList.firstWhere(
    (item) => item[columnNameToMatchSelectedName] == selectedName,
    orElse: () => null,
  );

  return match?[columnIdName];
}

String? getEmpCodesByNamesFromDropDown(
  List<dynamic>? dataList,
  List<String>? selectedNames,
  String? empCodeColumnName,
  String? nameColumnName,
) {
  if (dataList == null ||
      selectedNames == null ||
      empCodeColumnName == null ||
      nameColumnName == null) return null;

  final empCodes = dataList
      .where((item) => selectedNames.contains(item[nameColumnName]))
      .map((item) => item[empCodeColumnName]?.toString())
      .where((code) => code != null && code.isNotEmpty)
      .toList();

  return empCodes.join(',');
}

String? getNamesBySelectionFromDropDown(List<String>? selectedNames) {
  if (selectedNames == null || selectedNames.isEmpty) return null;
  return selectedNames.join(',');
}

List<String> splitCommaSeparated(String? input) {
  if (input == null || input.trim().isEmpty) return [];
  return input.split(',').map((e) => e.trim()).toList();
}

String? deleteLastCharacter(String? input) {
  if (input == null || input.isEmpty) return input;
  return input.substring(0, input.length - 1);
}

String jsonToString(List<dynamic> jsonList) {
  return jsonEncode(jsonList);
}

double? stringToDouble(String? value) {
  if (value == null || value.isEmpty) {
    return 0.0;
  }
  return double.tryParse(value) ?? 0.0;
}

String calculateOtherAllowances(
  List<dynamic> grossList,
  String grossSalary,
) {
  double sumWithoutOther = 0.0;
  double otherAllowance = 0.0;

  // Convert grossSalary string to double safely
  double gross = double.tryParse(grossSalary) ?? 0.0;

  for (var item in grossList) {
    if (item is Map<String, dynamic>) {
      // final compName = item['componentName']?.toString().toLowerCase() ?? '';
      final value =
          double.tryParse(item['calculatedValue']?.toString() ?? '0') ?? 0;

      /*if (compName == 'other allowance') {
        // Skip "Other Allowance"
        continue;
      } else {
        sumWithoutOther += value;
      }*/
      sumWithoutOther += value;
    }
  }

  // Formula: Other Allowance = Gross Salary - Sum(all except other)
  otherAllowance = gross - sumWithoutOther;

  // Ensure client’s rule (no negative values)
  if (otherAllowance < 0) {
    otherAllowance = 0;
  }

  // Return as string
  return otherAllowance.toStringAsFixed(2);
}

String? convertApiResponseToJson(dynamic apiResponse) {
  return json.encode(apiResponse);
}

double calculateGrossAnnualValue(double monthlyValue) {
// Handle null or negative values
  if (monthlyValue == null || monthlyValue < 0) {
    return 0.0;
  }

  // Calculate and return annual value
  return monthlyValue * 12;
}

String calculateTotal(
  List<dynamic> dataList,
  String fieldName,
) {
  double total = 0.0;

  // Handle empty or null list
  if (dataList == null || dataList.isEmpty) {
    return "0.00";
  }

  // Calculate total for the specified field
  for (var item in dataList) {
    if (item != null && item is Map<String, dynamic>) {
      // Get value from the item using fieldName
      var value = item[fieldName];

      // Convert to double safely
      if (value != null) {
        if (value is num) {
          total += value.toDouble();
        } else if (value is String) {
          total += double.tryParse(value) ?? 0.0;
        }
      }
    }
  }

  // Return as formatted string with 2 decimal places
  return total.toStringAsFixed(2);
}

int? paginationIndex(
  int? currentPage,
  int? nextPage,
) {
  if (currentPage == null || nextPage == null) return null;
  return currentPage + nextPage;
}

String? downloadEmployeeSalarySlipPdf(
  String corpId,
  String empCode,
  String year,
  String month,
  String companyName,
) {
  try {
    // Validate inputs
    if (corpId.isEmpty || empCode.isEmpty || year.isEmpty || month.isEmpty) {
      return null;
    }

    const String baseUrl = 'http://vistora.sroy.es/public';
    String apiUrl =
        '$baseUrl/api/salary-slip/download-pdf/$corpId/$empCode/$year/$month';

    if (companyName.isNotEmpty) {
      String encodedCompanyName = Uri.encodeComponent(companyName);
      apiUrl += '/$encodedCompanyName';
    }

    // Validate URL format
    Uri.parse(apiUrl); // This will throw if URL is invalid

    return apiUrl;
  } catch (e) {
    return null;
  }
}

List<String>? getFilteredEmployeeOption(
  List<dynamic>? apiData,
  String? searchText,
) {
  if (apiData == null) return [];

  List<dynamic> filtered = apiData;

  if (searchText != null && searchText.isNotEmpty) {
    filtered = apiData.where((employee) {
      String display = employee['formatted_display'] ?? '';
      return display.toLowerCase().contains(searchText.toLowerCase());
    }).toList();
  }

  // Return list of formatted_display values for CheckboxGroup
  return filtered.map((e) => e['formatted_display'].toString()).toList();
}

List<String>? getSelectedEmployeeCodes(
  dynamic apiData,
  List<String>? selectedDisplayNames,
) {
  if (apiData == null || selectedDisplayNames == null) return [];

  List<String> selectedCodes = [];

  for (String displayName in selectedDisplayNames) {
    var employee = apiData.firstWhere(
      (emp) => emp['formatted_display'] == displayName,
      orElse: () => null,
    );
    if (employee != null) {
      selectedCodes.add(employee['empcode_with_hyphen']);
    }
  }

  return selectedCodes;
}

List<String>? extractEmpcodeFromFormattedString(
    List<String> formattedDisplayList) {
  try {
    List<String> empcodeList = [];

    for (String displayItem in formattedDisplayList) {
      // Split by ' - ' and take the first part (empcode)
      List<String> parts = displayItem.split(' - ');
      if (parts.isNotEmpty) {
        empcodeList.add(parts[0].trim());
      }
    }

    return empcodeList;
  } catch (e) {
    print('Error in extractEmpcodeFromFormattedString: $e');
    return [];
  }
}

String? downloadEmployeeMacoCustomSalarySlip(
  String corpId,
  String empCode,
  String year,
  String month,
  String companyName,
) {
  try {
    // Validate inputs
    if (corpId.isEmpty || empCode.isEmpty || year.isEmpty || month.isEmpty) {
      return null;
    }

    const String baseUrl = 'http://vistora.sroy.es/public';
    String apiUrl =
        '$baseUrl/api/salary-slip/download-custom-pdf/$corpId/$empCode/$year/$month';

    if (companyName.isNotEmpty) {
      String encodedCompanyName = Uri.encodeComponent(companyName);
      apiUrl += '/$encodedCompanyName';
    }

    // Validate URL format
    Uri.parse(apiUrl); // This will throw if URL is invalid

    return apiUrl;
  } catch (e) {
    return null;
  }
}
