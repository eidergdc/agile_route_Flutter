import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'escolha_s_t_g_s_p_r_i_n_g_f_i_e_l_d_widget.dart'
    show EscolhaSTGSPRINGFIELDWidget;
import 'package:flutter/material.dart';

class EscolhaSTGSPRINGFIELDModel
    extends FlutterFlowModel<EscolhaSTGSPRINGFIELDWidget> {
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
