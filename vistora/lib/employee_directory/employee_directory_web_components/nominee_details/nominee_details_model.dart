import '/employee_directory/employee_directory_web_components/nominee_details_component/nominee_details_component_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'nominee_details_widget.dart' show NomineeDetailsWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class NomineeDetailsModel extends FlutterFlowModel<NomineeDetailsWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for NomineeDetailsComponent component.
  late NomineeDetailsComponentModel nomineeDetailsComponentModel;

  @override
  void initState(BuildContext context) {
    nomineeDetailsComponentModel =
        createModel(context, () => NomineeDetailsComponentModel());
  }

  @override
  void dispose() {
    nomineeDetailsComponentModel.dispose();
  }
}
