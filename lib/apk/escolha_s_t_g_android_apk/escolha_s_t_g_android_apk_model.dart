import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'escolha_s_t_g_android_apk_widget.dart' show EscolhaSTGAndroidApkWidget;
import 'package:flutter/material.dart';

class EscolhaSTGAndroidApkModel
    extends FlutterFlowModel<EscolhaSTGAndroidApkWidget> {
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
