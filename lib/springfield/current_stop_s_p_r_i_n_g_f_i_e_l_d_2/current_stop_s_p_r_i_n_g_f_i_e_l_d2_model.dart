import '/flutter_flow/flutter_flow_util.dart';
import '/geral/foto/foto_widget.dart';
import '/index.dart';
import 'current_stop_s_p_r_i_n_g_f_i_e_l_d2_widget.dart'
    show CurrentStopSPRINGFIELD2Widget;
import 'package:flutter/material.dart';

class CurrentStopSPRINGFIELD2Model
    extends FlutterFlowModel<CurrentStopSPRINGFIELD2Widget> {
  ///  State fields for stateful widgets in this page.

  var ok = '';
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tabBarController?.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }

  /// Action blocks.
  Future clicarNaFotinha(BuildContext context) async {
    Navigator.pop(context);
    await showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) {
        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Padding(
            padding: MediaQuery.viewInsetsOf(context),
            child: FotoWidget(),
          ),
        );
      },
    );
  }
}
