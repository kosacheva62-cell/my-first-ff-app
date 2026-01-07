import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'd02_profile_settings_widget.dart' show D02ProfileSettingsWidget;
import 'package:flutter/material.dart';

class D02ProfileSettingsModel
    extends FlutterFlowModel<D02ProfileSettingsWidget> {
  ///  Local state fields for this page.

  String? photo;

  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataLs5 = false;
  FFUploadedFile uploadedLocalFile_uploadDataLs5 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataLs5 = '';

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
