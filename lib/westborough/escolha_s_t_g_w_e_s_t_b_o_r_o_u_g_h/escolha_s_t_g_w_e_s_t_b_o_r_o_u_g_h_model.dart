import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'escolha_s_t_g_w_e_s_t_b_o_r_o_u_g_h_widget.dart'
    show EscolhaSTGWESTBOROUGHWidget;
import 'package:flutter/material.dart';

class EscolhaSTGWESTBOROUGHModel
    extends FlutterFlowModel<EscolhaSTGWESTBOROUGHWidget> {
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
