import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'inserir_foto_widget.dart' show InserirFotoWidget;
import 'package:flutter/material.dart';

class InserirFotoModel extends FlutterFlowModel<InserirFotoWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataKtq = false;
  FFUploadedFile uploadedLocalFile_uploadDataKtq =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataKtq = '';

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
