import '/employee_directory/employee_directory_web_components/nominee_details_component/nominee_details_component_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'nominee_details_model.dart';
export 'nominee_details_model.dart';

/// Create a Nominee Details lucrative colorful web component having Listview
/// and the list items are
/// Nominee for: Provident Fund/ ESI / Gratuity, Nominee Name, Nominee
/// Relation, Nominee Date of Birth, Nominee Gender, Percentage Share,
/// Address, Nominee Remarks, Nominee Contact No, Minor having tick/cross and
/// having add and delete button for each row
class NomineeDetailsWidget extends StatefulWidget {
  const NomineeDetailsWidget({super.key});

  static String routeName = 'NomineeDetails';
  static String routePath = '/nomineeDetails';

  @override
  State<NomineeDetailsWidget> createState() => _NomineeDetailsWidgetState();
}

class _NomineeDetailsWidgetState extends State<NomineeDetailsWidget> {
  late NomineeDetailsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NomineeDetailsModel());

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
            model: _model.nomineeDetailsComponentModel,
            updateCallback: () => safeSetState(() {}),
            child: NomineeDetailsComponentWidget(),
          ),
        ),
      ),
    );
  }
}
