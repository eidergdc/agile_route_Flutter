import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'escolha_s_t_g_b_a_l_t_i_m_o_r_e_widget.dart'
    show EscolhaSTGBALTIMOREWidget;
import 'package:flutter/material.dart';

class EscolhaSTGBALTIMOREModel
    extends FlutterFlowModel<EscolhaSTGBALTIMOREWidget> {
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
