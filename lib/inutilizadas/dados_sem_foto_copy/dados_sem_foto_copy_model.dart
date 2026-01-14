import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dados_sem_foto_copy_widget.dart' show DadosSemFotoCopyWidget;
import 'package:flutter/material.dart';

class DadosSemFotoCopyModel extends FlutterFlowModel<DadosSemFotoCopyWidget> {
  ///  State fields for stateful widgets in this page.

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
