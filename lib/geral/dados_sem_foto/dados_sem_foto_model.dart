import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dados_sem_foto_widget.dart' show DadosSemFotoWidget;
import 'package:flutter/material.dart';

class DadosSemFotoModel extends FlutterFlowModel<DadosSemFotoWidget> {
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
