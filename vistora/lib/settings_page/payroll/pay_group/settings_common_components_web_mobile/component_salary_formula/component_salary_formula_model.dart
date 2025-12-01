import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/common_components/successful_deleted_component/successful_deleted_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/settings_components/component_successfully_added/component_successfully_added_widget.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'component_salary_formula_widget.dart' show ComponentSalaryFormulaWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ComponentSalaryFormulaModel
    extends FlutterFlowModel<ComponentSalaryFormulaWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for DropDownComponent widget.
  String? dropDownComponentValue;
  FormFieldController<String>? dropDownComponentValueController;
  // State field(s) for DropDownComponentFormula widget.
  String? dropDownComponentFormulaValue;
  FormFieldController<String>? dropDownComponentFormulaValueController;
  // State field(s) for TextFieldFormulaExpression widget.
  FocusNode? textFieldFormulaExpressionFocusNode;
  TextEditingController? textFieldFormulaExpressionTextController;
  String? Function(BuildContext, String?)?
      textFieldFormulaExpressionTextControllerValidator;
  String? _textFieldFormulaExpressionTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Formula Expression is required';
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (GeneratePublicUid)] action in Button widget.
  ApiCallResponse? apiResultxPublicUid;
  // Stores action output result for [Backend Call - API (AddUpdateFormulaBuilder)] action in Button widget.
  ApiCallResponse? apiResult9x8;
  // Stores action output result for [Backend Call - API (DeleteFormulaBuilder)] action in IconButton widget.
  ApiCallResponse? apiResultdps;

  @override
  void initState(BuildContext context) {
    textFieldFormulaExpressionTextControllerValidator =
        _textFieldFormulaExpressionTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldFormulaExpressionFocusNode?.dispose();
    textFieldFormulaExpressionTextController?.dispose();
  }
}
