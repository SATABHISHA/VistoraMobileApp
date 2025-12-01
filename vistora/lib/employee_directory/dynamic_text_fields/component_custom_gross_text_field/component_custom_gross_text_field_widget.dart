import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'component_custom_gross_text_field_model.dart';
export 'component_custom_gross_text_field_model.dart';

/// Create a component of custom textfield
class ComponentCustomGrossTextFieldWidget extends StatefulWidget {
  const ComponentCustomGrossTextFieldWidget({
    super.key,
    required this.textfieldValue,
    required this.indexFromList,
    this.grossJsonData,
  });

  final double? textfieldValue;
  final int? indexFromList;
  final dynamic grossJsonData;

  @override
  State<ComponentCustomGrossTextFieldWidget> createState() =>
      _ComponentCustomGrossTextFieldWidgetState();
}

class _ComponentCustomGrossTextFieldWidgetState
    extends State<ComponentCustomGrossTextFieldWidget> {
  late ComponentCustomGrossTextFieldModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ComponentCustomGrossTextFieldModel());

    _model.textFieldGrossTextController ??=
        TextEditingController(text: widget!.textfieldValue?.toString());
    _model.textFieldGrossFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Container(
      decoration: BoxDecoration(
        color: Colors.transparent,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Flexible(
            child: Container(
              width: 200.0,
              height: 56.0,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _model.textFieldGrossTextController,
                      focusNode: _model.textFieldGrossFocusNode,
                      onChanged: (_) => EasyDebounce.debounce(
                        '_model.textFieldGrossTextController',
                        Duration(milliseconds: 2000),
                        () async {
                          await actions.updateGrossListItem(
                            widget!.indexFromList!,
                            functions.stringToDouble(
                                _model.textFieldGrossTextController.text)!,
                          );
                          await actions.updateAnnualGrossListItem(
                            widget!.indexFromList!,
                            functions.calculateGrossAnnualValue(
                                functions.stringToDouble(
                                    _model.textFieldGrossTextController.text)!),
                          );
                          FFAppState().TextFieldEmployeeOtherAllowances =
                              valueOrDefault<String>(
                            functions.calculateOtherAllowances(
                                FFAppState().grossList.toList(),
                                FFAppState().TextFieldEmployeeMonthlyBasic),
                            '0',
                          );
                          FFAppState().totalMonthlyGrossCalculatedValue =
                              functions.calculateTotal(
                                  FFAppState().grossList.toList(),
                                  'calculatedValue');
                          FFAppState().totalAnnualGrossCalculatedValue =
                              functions.calculateTotal(
                                  FFAppState().grossList.toList(),
                                  'annualCalculatedValue');
                          _model.updatePage(() {});
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                '${functions.intToString(widget!.indexFromList)}: ${_model.textFieldGrossTextController.text}',
                                style: TextStyle(
                                  color: Color(0xFF14181B),
                                ),
                              ),
                              duration: Duration(milliseconds: 4000),
                              backgroundColor:
                                  FlutterFlowTheme.of(context).secondary,
                            ),
                          );
                        },
                      ),
                      autofocus: false,
                      obscureText: false,
                      decoration: InputDecoration(
                        isDense: true,
                        labelStyle:
                            FlutterFlowTheme.of(context).labelMedium.override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  color: Color(0xFF57636C),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                        hintText: '0',
                        hintStyle:
                            FlutterFlowTheme.of(context).labelMedium.override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  color: Color(0xFF57636C),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xFF5B5B5B),
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xFF1F1F1F),
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: FlutterFlowTheme.of(context).error,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: FlutterFlowTheme.of(context).error,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: Color(0xFF14181B),
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      cursorColor: Color(0xFF14181B),
                      enableInteractiveSelection: true,
                      validator: _model.textFieldGrossTextControllerValidator
                          .asValidator(context),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ].divide(SizedBox(height: 8.0)),
      ),
    );
  }
}
