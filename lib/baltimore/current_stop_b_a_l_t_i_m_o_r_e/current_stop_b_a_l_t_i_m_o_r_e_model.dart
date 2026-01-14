import '/flutter_flow/flutter_flow_util.dart';
import '/geral/foto/foto_widget.dart';
import '/index.dart';
import 'current_stop_b_a_l_t_i_m_o_r_e_widget.dart'
    show CurrentStopBALTIMOREWidget;
import 'package:flutter/material.dart';

class CurrentStopBALTIMOREModel
    extends FlutterFlowModel<CurrentStopBALTIMOREWidget> {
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
        return Padding(
          padding: MediaQuery.viewInsetsOf(context),
          child: FotoWidget(),
        );
      },
    );
  }
}
