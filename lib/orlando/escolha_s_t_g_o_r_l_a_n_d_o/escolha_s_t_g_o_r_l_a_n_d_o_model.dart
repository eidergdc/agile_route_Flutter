import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'escolha_s_t_g_o_r_l_a_n_d_o_widget.dart' show EscolhaSTGORLANDOWidget;
import 'package:flutter/material.dart';

class EscolhaSTGORLANDOModel extends FlutterFlowModel<EscolhaSTGORLANDOWidget> {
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
