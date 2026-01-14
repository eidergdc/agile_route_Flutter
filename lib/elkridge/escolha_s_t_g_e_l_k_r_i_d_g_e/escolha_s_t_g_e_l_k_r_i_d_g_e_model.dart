import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'escolha_s_t_g_e_l_k_r_i_d_g_e_widget.dart'
    show EscolhaSTGELKRIDGEWidget;
import 'package:flutter/material.dart';

class EscolhaSTGELKRIDGEModel
    extends FlutterFlowModel<EscolhaSTGELKRIDGEWidget> {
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
