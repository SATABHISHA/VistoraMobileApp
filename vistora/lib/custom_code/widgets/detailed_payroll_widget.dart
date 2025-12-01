// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:convert';
import 'package:http/http.dart' as http;

class DetailedPayrollWidget extends StatefulWidget {
  const DetailedPayrollWidget({
    Key? key,
    this.width,
    this.height,
    required this.corpId,
    required this.companyName,
    this.year,
    this.month,
    this.branch,
    this.subBranch,
    this.status,
    required this.apiBaseUrl,
  }) : super(key: key);

  final double? width;
  final double? height;
  final String corpId;
  final String companyName;
  final String? year;
  final String? month;
  final String? branch;
  final String? subBranch;
  final String? status;
  final String apiBaseUrl;

  @override
  _DetailedPayrollWidgetState createState() => _DetailedPayrollWidgetState();
}

class _DetailedPayrollWidgetState extends State<DetailedPayrollWidget> {
  List<dynamic> payrollData = [];
  Map<String, dynamic>? summaryData;
  List<dynamic> branchSummary = [];
  List<String> grossComponents = [];
  List<String> benefitComponents = [];
  List<String> deductionComponents = [];
  bool isLoading = true;
  String? errorMessage;
  bool showFilters = false;

  // Filter controllers
  TextEditingController yearController = TextEditingController();
  TextEditingController monthController = TextEditingController();
  TextEditingController branchController = TextEditingController();
  String? selectedStatus;

  @override
  void initState() {
    super.initState();
    // Initialize filter controllers with provided values
    yearController.text = widget.year ?? '';
    monthController.text = widget.month ?? '';
    branchController.text = widget.branch ?? '';
    selectedStatus = widget.status;

    fetchPayrollData();
  }

  @override
  void dispose() {
    yearController.dispose();
    monthController.dispose();
    branchController.dispose();
    super.dispose();
  }

  Future<void> fetchPayrollData() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final url = Uri.parse(
          '${widget.apiBaseUrl}/api/employee-payroll/detailed-payroll-with-branches');

      Map<String, dynamic> requestBody = {
        'corpId': widget.corpId,
        'companyName': widget.companyName,
      };

      // Add optional filters
      if (yearController.text.isNotEmpty) {
        requestBody['year'] = yearController.text;
      }
      if (monthController.text.isNotEmpty) {
        requestBody['month'] = monthController.text;
      }
      if (branchController.text.isNotEmpty) {
        requestBody['branch'] = branchController.text;
      }
      if (selectedStatus != null && selectedStatus!.isNotEmpty) {
        requestBody['status'] = selectedStatus;
      }

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: json.encode(requestBody),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['status'] == true) {
          setState(() {
            payrollData = data['data'] ?? [];
            summaryData = data['summary'];
            branchSummary = data['branch_summary'] ?? [];

            // Extract dynamic components
            final dynamicComponents = data['dynamic_components'] ?? {};
            grossComponents =
                List<String>.from(dynamicComponents['gross_components'] ?? []);
            benefitComponents = List<String>.from(
                dynamicComponents['benefit_components'] ?? []);
            deductionComponents = List<String>.from(
                dynamicComponents['deduction_components'] ?? []);

            isLoading = false;
          });
        } else {
          setState(() {
            errorMessage = data['message'] ?? 'Failed to fetch data';
            isLoading = false;
          });
        }
      } else {
        setState(() {
          errorMessage = 'HTTP Error: ${response.statusCode}';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Error: $e';
        isLoading = false;
      });
    }
  }

  void _showEditDialog(String empCode, String empName) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Edit Employee'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Employee: $empName'),
              Text('Employee Code: $empCode'),
              SizedBox(height: 16),
              Text('What would you like to do?'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Navigate to edit page or perform edit action
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                        'Edit functionality for $empCode - Implement navigation here'),
                    duration: Duration(seconds: 3),
                  ),
                );
              },
              child: Text('Edit Details'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Show salary details
                _showSalaryDetails(empCode, empName);
              },
              child: Text('View Salary'),
            ),
          ],
        );
      },
    );
  }

  void _showSalaryDetails(String empCode, String empName) {
    // Find employee data
    final employeeData = payrollData.firstWhere(
      (emp) => emp['employee_details']['empcode'] == empCode,
      orElse: () => null,
    );

    if (employeeData == null) return;

    final salaryBreakdown = employeeData['salary_breakdown'] ?? {};
    final salarySummary = employeeData['salary_summary'] ?? {};

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Salary Details - $empName'),
          content: Container(
            width: double.maxFinite,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Employee Code: $empCode',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 16),

                  // Gross Components
                  if (grossComponents.isNotEmpty) ...[
                    Text('Gross Components:',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.green)),
                    SizedBox(height: 8),
                    ...grossComponents.map((component) {
                      final amount =
                          salaryBreakdown['gross_components']?[component] ?? 0;
                      return Padding(
                        padding: EdgeInsets.only(left: 8, bottom: 4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(component),
                            Text('₹${_formatAmount(amount)}'),
                          ],
                        ),
                      );
                    }).toList(),
                    SizedBox(height: 16),
                  ],

                  // Benefit Components
                  if (benefitComponents.isNotEmpty) ...[
                    Text('Benefit Components:',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.blue)),
                    SizedBox(height: 8),
                    ...benefitComponents.map((component) {
                      final amount = salaryBreakdown['benefit_components']
                              ?[component] ??
                          0;
                      return Padding(
                        padding: EdgeInsets.only(left: 8, bottom: 4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(component),
                            Text('₹${_formatAmount(amount)}'),
                          ],
                        ),
                      );
                    }).toList(),
                    SizedBox(height: 16),
                  ],

                  // Deduction Components
                  if (deductionComponents.isNotEmpty) ...[
                    Text('Deduction Components:',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.red)),
                    SizedBox(height: 8),
                    ...deductionComponents.map((component) {
                      final amount = salaryBreakdown['deduction_components']
                              ?[component] ??
                          0;
                      return Padding(
                        padding: EdgeInsets.only(left: 8, bottom: 4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(component),
                            Text('₹${_formatAmount(amount)}'),
                          ],
                        ),
                      );
                    }).toList(),
                    SizedBox(height: 16),
                  ],

                  // Summary
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Summary:',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Gross Total:'),
                            Text(
                                '₹${_formatAmount(salarySummary['monthly_gross_total'])}',
                                style: TextStyle(
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Benefits Total:'),
                            Text(
                                '₹${_formatAmount(salarySummary['monthly_benefits_total'])}',
                                style: TextStyle(
                                    color: Colors.blue,
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Deductions Total:'),
                            Text(
                                '₹${_formatAmount(salarySummary['monthly_deductions_total'])}',
                                style: TextStyle(
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                        Divider(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Net Salary:',
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            Text(
                                '₹${_formatAmount(salarySummary['monthly_net_salary'])}',
                                style: TextStyle(
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Close'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height,
      child: Column(
        children: [
          // Header with filters
          _buildHeader(),

          // Summary cards
          if (summaryData != null) _buildSummaryCards(),

          // Branch summary
          if (branchSummary.isNotEmpty) _buildBranchSummary(),

          // Main data table
          Expanded(
            child: isLoading
                ? Center(child: CircularProgressIndicator())
                : errorMessage != null
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.error, color: Colors.red, size: 48),
                            SizedBox(height: 16),
                            Text(
                              errorMessage!,
                              style: TextStyle(color: Colors.red),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: fetchPayrollData,
                              child: Text('Retry'),
                            ),
                          ],
                        ),
                      )
                    : payrollData.isEmpty
                        ? Center(child: Text('No payroll data found'))
                        : _buildDataTable(),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Card(
      margin: EdgeInsets.all(8),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Detailed Payroll Report',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        setState(() {
                          showFilters = !showFilters;
                        });
                      },
                      icon: Icon(showFilters
                          ? Icons.filter_list_off
                          : Icons.filter_list),
                    ),
                    IconButton(
                      onPressed: fetchPayrollData,
                      icon: Icon(Icons.refresh),
                    ),
                  ],
                ),
              ],
            ),
            if (showFilters) _buildFilterSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterSection() {
    return Column(
      children: [
        SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: yearController,
                decoration: InputDecoration(
                  labelText: 'Year',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: monthController,
                decoration: InputDecoration(
                  labelText: 'Month',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: branchController,
                decoration: InputDecoration(
                  labelText: 'Branch',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: DropdownButtonFormField<String>(
                value: selectedStatus,
                decoration: InputDecoration(
                  labelText: 'Status',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
                items: ['', 'Initiated', 'Released', 'On Hold', 'Pending']
                    .map((status) => DropdownMenuItem(
                          value: status.isEmpty ? null : status,
                          child: Text(status.isEmpty ? 'All' : status),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedStatus = value;
                  });
                },
              ),
            ),
          ],
        ),
        SizedBox(height: 16),
        ElevatedButton(
          onPressed: fetchPayrollData,
          child: Text('Apply Filters'),
        ),
      ],
    );
  }

  Widget _buildSummaryCards() {
    return Container(
      height: 120,
      margin: EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          _buildSummaryCard(
            'Total Employees',
            summaryData!['total_employees'].toString(),
            Icons.people,
            Colors.blue,
          ),
          _buildSummaryCard(
            'Total Branches',
            summaryData!['total_branches'].toString(),
            Icons.location_city,
            Colors.green,
          ),
          _buildSummaryCard(
            'Gross Amount',
            '₹${_formatAmount(summaryData!['total_gross_amount'])}',
            Icons.attach_money,
            Colors.orange,
          ),
          _buildSummaryCard(
            'Net Salary',
            '₹${_formatAmount(summaryData!['total_net_salary_amount'])}',
            Icons.account_balance_wallet,
            Colors.purple,
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(
      String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Card(
        margin: EdgeInsets.all(4),
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 24),
              SizedBox(height: 4),
              Text(
                title,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                    fontSize: 14, fontWeight: FontWeight.bold, color: color),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBranchSummary() {
    return Container(
      height: 100,
      margin: EdgeInsets.symmetric(horizontal: 8),
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Branch Summary',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Expanded(
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: branchSummary.length,
                  itemBuilder: (context, index) {
                    final branch = branchSummary[index];
                    return Container(
                      width: 150,
                      margin: EdgeInsets.only(right: 8),
                      child: Card(
                        color: Colors.grey[100],
                        child: Padding(
                          padding: EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                branch['branch'] ?? 'N/A',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 12),
                              ),
                              Text(
                                '${branch['employee_count']} employees',
                                style: TextStyle(fontSize: 10),
                              ),
                              Text(
                                '₹${_formatAmount(branch['total_gross'])}',
                                style: TextStyle(
                                    fontSize: 10, color: Colors.green),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDataTable() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SingleChildScrollView(
        child: DataTable(
          columnSpacing: 16,
          horizontalMargin: 16,
          columns: _buildColumns(),
          rows: _buildRows(),
        ),
      ),
    );
  }

  List<DataColumn> _buildColumns() {
    List<DataColumn> columns = [
      DataColumn(
          label:
              Text('Actions', style: TextStyle(fontWeight: FontWeight.bold))),
      DataColumn(
          label: Text('S.No', style: TextStyle(fontWeight: FontWeight.bold))),
      DataColumn(
          label:
              Text('Emp Code', style: TextStyle(fontWeight: FontWeight.bold))),
      DataColumn(
          label: Text('Employee Name',
              style: TextStyle(fontWeight: FontWeight.bold))),
      DataColumn(
          label: Text('Mobile', style: TextStyle(fontWeight: FontWeight.bold))),
      DataColumn(
          label: Text('Email', style: TextStyle(fontWeight: FontWeight.bold))),
      DataColumn(
          label: Text('Designation',
              style: TextStyle(fontWeight: FontWeight.bold))),
      DataColumn(
          label: Text('Department',
              style: TextStyle(fontWeight: FontWeight.bold))),
      DataColumn(
          label: Text('Branch', style: TextStyle(fontWeight: FontWeight.bold))),
      DataColumn(
          label: Text('Sub Branch',
              style: TextStyle(fontWeight: FontWeight.bold))),
      DataColumn(
          label: Text('Joining Date',
              style: TextStyle(fontWeight: FontWeight.bold))),
      DataColumn(
          label: Text('Status', style: TextStyle(fontWeight: FontWeight.bold))),
      DataColumn(
          label: Text('Gross Total',
              style: TextStyle(fontWeight: FontWeight.bold))),
      DataColumn(
          label:
              Text('Benefits', style: TextStyle(fontWeight: FontWeight.bold))),
      DataColumn(
          label: Text('Deductions',
              style: TextStyle(fontWeight: FontWeight.bold))),
      DataColumn(
          label: Text('Net Salary',
              style: TextStyle(fontWeight: FontWeight.bold))),
    ];

    // Add dynamic gross component columns
    for (String component in grossComponents) {
      columns.add(DataColumn(
        label: Text(component,
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
      ));
    }

    // Add dynamic benefit component columns
    for (String component in benefitComponents) {
      columns.add(DataColumn(
        label: Text(component,
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
      ));
    }

    // Add dynamic deduction component columns
    for (String component in deductionComponents) {
      columns.add(DataColumn(
        label: Text(component,
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
      ));
    }

    return columns;
  }

  List<DataRow> _buildRows() {
    return payrollData.map<DataRow>((employee) {
      final employeeDetails = employee['employee_details'] ?? {};
      final payrollDetails = employee['payroll_details'] ?? {};
      final salaryBreakdown = employee['salary_breakdown'] ?? {};
      final salarySummary = employee['salary_summary'] ?? {};

      List<DataCell> cells = [
        // Actions column
        DataCell(
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: Icon(Icons.edit, color: Colors.blue, size: 20),
                onPressed: () {
                  _showEditDialog(
                    employeeDetails['empcode'] ?? '',
                    employeeDetails['employee_full_name'] ?? 'N/A',
                  );
                },
                tooltip: 'Edit Employee',
              ),
              IconButton(
                icon: Icon(Icons.visibility, color: Colors.green, size: 20),
                onPressed: () {
                  _showSalaryDetails(
                    employeeDetails['empcode'] ?? '',
                    employeeDetails['employee_full_name'] ?? 'N/A',
                  );
                },
                tooltip: 'View Salary Details',
              ),
            ],
          ),
        ),
        // Basic employee info
        DataCell(Text(employee['serial_no'].toString())),
        DataCell(Text(employeeDetails['empcode'] ?? 'N/A')),
        DataCell(
          Container(
            width: 150,
            child: Text(
              employeeDetails['employee_full_name'] ?? 'N/A',
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        DataCell(Text(employeeDetails['mobile_number'] ?? 'N/A')),
        DataCell(
          Container(
            width: 120,
            child: Text(
              employeeDetails['work_email'] ?? 'N/A',
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        DataCell(Text(employeeDetails['designation'] ?? 'N/A')),
        DataCell(Text(employeeDetails['department'] ?? 'N/A')),
        DataCell(Text(employeeDetails['branch'] ?? 'N/A')),
        DataCell(Text(employeeDetails['sub_branch'] ?? 'N/A')),
        DataCell(Text(employeeDetails['date_of_joining'] ?? 'N/A')),
        DataCell(
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: _getStatusColor(payrollDetails['status']),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              payrollDetails['status'] ?? 'N/A',
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
        ),
        // Salary summary
        DataCell(
            Text('₹${_formatAmount(salarySummary['monthly_gross_total'])}')),
        DataCell(
            Text('₹${_formatAmount(salarySummary['monthly_benefits_total'])}')),
        DataCell(Text(
            '₹${_formatAmount(salarySummary['monthly_deductions_total'])}')),
        DataCell(
          Text(
            '₹${_formatAmount(salarySummary['monthly_net_salary'])}',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green),
          ),
        ),
      ];

      // Add dynamic gross component values
      final grossComponents = salaryBreakdown['gross_components'] ?? {};
      for (String component in this.grossComponents) {
        cells.add(DataCell(
          Text('₹${_formatAmount(grossComponents[component] ?? 0)}'),
        ));
      }

      // Add dynamic benefit component values
      final benefitComponents = salaryBreakdown['benefit_components'] ?? {};
      for (String component in this.benefitComponents) {
        cells.add(DataCell(
          Text('₹${_formatAmount(benefitComponents[component] ?? 0)}'),
        ));
      }

      // Add dynamic deduction component values
      final deductionComponents = salaryBreakdown['deduction_components'] ?? {};
      for (String component in this.deductionComponents) {
        cells.add(DataCell(
          Text('₹${_formatAmount(deductionComponents[component] ?? 0)}'),
        ));
      }

      return DataRow(cells: cells);
    }).toList();
  }

  Color _getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'initiated':
        return Colors.orange;
      case 'released':
        return Colors.green;
      case 'on hold':
        return Colors.red;
      case 'pending':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  String _formatAmount(dynamic amount) {
    if (amount == null) return '0';
    final numAmount = double.tryParse(amount.toString()) ?? 0;
    if (numAmount >= 100000) {
      return '${(numAmount / 100000).toStringAsFixed(1)}L';
    } else if (numAmount >= 1000) {
      return '${(numAmount / 1000).toStringAsFixed(1)}K';
    } else {
      return numAmount.toStringAsFixed(0);
    }
  }
}
// Set your widget name, define your parameter, and then add the
// boilerplate code using the green button on the right!
