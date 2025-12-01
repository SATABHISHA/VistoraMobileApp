import '/flutter_flow/flutter_flow_checkbox_group.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'component_test_model.dart';
export 'component_test_model.dart';

class ComponentTestWidget extends StatefulWidget {
  const ComponentTestWidget({super.key});

  @override
  State<ComponentTestWidget> createState() => _ComponentTestWidgetState();
}

class _ComponentTestWidgetState extends State<ComponentTestWidget> {
  late ComponentTestModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ComponentTestModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
      ),
      child: FlutterFlowCheckboxGroup(
        options: ['Option 1', 'Option 2', 'Option 3'],
        onChanged: (val) =>
            safeSetState(() => _model.checkboxGroupValues = val),
        controller: _model.checkboxGroupValueController ??=
            FormFieldController<List<String>>(
          [],
        ),
        activeColor: FlutterFlowTheme.of(context).primary,
        checkColor: FlutterFlowTheme.of(context).info,
        checkboxBorderColor: FlutterFlowTheme.of(context).secondaryText,
        textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
              font: GoogleFonts.inter(
                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
              ),
              letterSpacing: 0.0,
              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
            ),
        checkboxBorderRadius: BorderRadius.circular(4.0),
        initialized: _model.checkboxGroupValues != null,
      ),
    );
  }
}
