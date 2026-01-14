import '/flutter_flow/flutter_flow_util.dart';
import '/geral/foto/foto_widget.dart';
import '/index.dart';
import 'current_stop_v_i_r_g_i_n_i_a_b_e_a_c_h_widget.dart'
    show CurrentStopVIRGINIABEACHWidget;
import 'package:flutter/material.dart';

class CurrentStopVIRGINIABEACHModel
    extends FlutterFlowModel<CurrentStopVIRGINIABEACHWidget> {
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
