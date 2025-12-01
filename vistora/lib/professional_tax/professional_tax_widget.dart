import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/settings_page/payroll/statutory/component_profession_tax/component_profession_tax_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'professional_tax_model.dart';
export 'professional_tax_model.dart';

/// Create a vibrant and user-friendly Profession Tax component.
///
/// Include the following input fields:
/// - Company Name (Dropdown)
/// - State (Dropdown)
/// - Min Income (TextField)
/// - Max Income (TextField)
/// - Above Income (TextField) with a Checkbox to enable/disable it
/// Add a prominent "Add" button to save the entry.
/// Below the form, display a scrollable list of all saved profession tax
/// records, each row showing full details with a Delete button.
/// Place a Close button at the top-right corner of the component.
/// Use a colorful, modern design with clean spacing, card-style layout, and
/// responsive behavior for mobile and desktop.
class ProfessionalTaxWidget extends StatefulWidget {
  const ProfessionalTaxWidget({super.key});

  static String routeName = 'ProfessionalTax';
  static String routePath = '/professionalTax';

  @override
  State<ProfessionalTaxWidget> createState() => _ProfessionalTaxWidgetState();
}

class _ProfessionalTaxWidgetState extends State<ProfessionalTaxWidget> {
  late ProfessionalTaxModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProfessionalTaxModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          top: true,
          child: wrapWithModel(
            model: _model.componentProfessionTaxModel,
            updateCallback: () => safeSetState(() {}),
            child: ComponentProfessionTaxWidget(),
          ),
        ),
      ),
    );
  }
}
