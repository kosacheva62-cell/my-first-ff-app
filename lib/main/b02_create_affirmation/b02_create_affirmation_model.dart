import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'b02_create_affirmation_widget.dart' show B02CreateAffirmationWidget;
import 'package:flutter/material.dart';

class B02CreateAffirmationModel
    extends FlutterFlowModel<B02CreateAffirmationWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for affirmationTF widget.
  FocusNode? affirmationTFFocusNode;
  TextEditingController? affirmationTFTextController;
  String? Function(BuildContext, String?)? affirmationTFTextControllerValidator;
  // State field(s) for RadioButton widget.
  FormFieldController<String>? radioButtonValueController;
  // Stores action output result for [Backend Call - API (Create Affirmation)] action in Button widget.
  ApiCallResponse? apiResultCreateAffirmation;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    affirmationTFFocusNode?.dispose();
    affirmationTFTextController?.dispose();
  }

  /// Additional helper methods.
  String? get radioButtonValue => radioButtonValueController?.value;
}
