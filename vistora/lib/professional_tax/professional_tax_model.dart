import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/settings_page/payroll/statutory/component_profession_tax/component_profession_tax_widget.dart';
import 'professional_tax_widget.dart' show ProfessionalTaxWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ProfessionalTaxModel extends FlutterFlowModel<ProfessionalTaxWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for ComponentProfessionTax component.
  late ComponentProfessionTaxModel componentProfessionTaxModel;

  @override
  void initState(BuildContext context) {
    componentProfessionTaxModel =
        createModel(context, () => ComponentProfessionTaxModel());
  }

  @override
  void dispose() {
    componentProfessionTaxModel.dispose();
  }
}
