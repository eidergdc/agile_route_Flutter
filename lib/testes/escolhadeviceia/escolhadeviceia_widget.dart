import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'escolhadeviceia_model.dart';
export 'escolhadeviceia_model.dart';

/// import '/flutter_flow/flutter_flow_theme.dart';
/// import '/flutter_flow/flutter_flow_util.dart';
/// import '/flutter_flow/flutter_flow_widgets.dart';
/// import 'dart:ui';
/// import '/index.dart';
/// import 'package:flutter/material.dart';
/// import 'package:flutter_spinkit/flutter_spinkit.dart';
/// import 'package:google_fonts/google_fonts.dart';
/// import 'package:provider/provider.dart';
///
/// import 'escolha_device_copy_model.dart';
/// export 'escolha_device_copy_model.dart';
///
/// class EscolhaDeviceCopyWidget extends StatefulWidget {
///   const EscolhaDeviceCopyWidget({super.key});
///
///   static String routeName = 'EscolhaDeviceCopy';
///   static String routePath = 'escolhaDeviceCopy';
///
///   @override
///   State<EscolhaDeviceCopyWidget> createState() =>
///       _EscolhaDeviceCopyWidgetState();
/// }
///
/// class _EscolhaDeviceCopyWidgetState extends State<EscolhaDeviceCopyWidget>
/// {
///   late EscolhaDeviceCopyModel _model;
///
///   final scaffoldKey = GlobalKey<ScaffoldState>();
///
///   @override
///   void initState() {
///     super.initState();
///     _model = createModel(context, () => EscolhaDeviceCopyModel());
///
///     WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(()
/// {}));
///   }
///
///   @override
///   void dispose() {
///     _model.dispose();
///     super.dispose();
///   }
///
///   // --- Widgets privados para manter o build mais limpo e evitar rebuilds
/// desnecessários ---
///   Widget _header(BuildContext context) {
///     final theme = FlutterFlowTheme.of(context);
///     return Column(
///       crossAxisAlignment: CrossAxisAlignment.start,
///       children: [
///         Text(
///           'Which device is the Route on?',
///           textAlign: TextAlign.left,
///           style: theme.displayMedium.override(
///             font: GoogleFonts.inter(
///               fontWeight: FontWeight.w600,
///               fontStyle: theme.displayMedium.fontStyle,
///             ),
///             color: const Color(0xFF0F172A),
///             fontSize: 28,
///             letterSpacing: 0.0,
///             fontWeight: FontWeight.w600,
///           ),
///         ),
///         const SizedBox(height: 8),
///         Text(
///           'Choose your device to continue the setup.',
///           style: theme.labelLarge.override(
///             font: GoogleFonts.readexPro(
///               fontWeight: FontWeight.w400,
///               fontStyle: theme.labelLarge.fontStyle,
///             ),
///             color: theme.secondaryText,
///             letterSpacing: 0.2,
///           ),
///         ),
///       ],
///     );
///   }
///
///   Widget _deviceButton({
///     required BuildContext context,
///     required String label,
///     required IconData icon,
///     required VoidCallback onPressed,
///   }) {
///     final theme = FlutterFlowTheme.of(context);
///     return FFButtonWidget(
///       onPressed: onPressed,
///       text: label,
///       icon: Icon(icon, size: 22, color: Colors.white),
///       options: FFButtonOptions(
///         width: double.infinity,
///         height: 56,
///         padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 0),
///         iconPadding: const EdgeInsetsDirectional.fromSTEB(0, 0, 8, 0),
///         color: const Color(0xFF19DB8A),
///         textStyle: theme.titleMedium.override(
///           font: GoogleFonts.readexPro(
///             fontWeight: FontWeight.w600,
///             fontStyle: theme.titleMedium.fontStyle,
///           ),
///           color: Colors.white,
///           fontSize: 16,
///           letterSpacing: 0.2,
///           fontWeight: FontWeight.w600,
///         ),
///         elevation: 6,
///         borderRadius: BorderRadius.circular(14),
///       ),
///     );
///   }
///
///   @override
///   Widget build(BuildContext context) {
///     final theme = FlutterFlowTheme.of(context);
///
///     return GestureDetector(
///       onTap: () {
///         FocusScope.of(context).unfocus();
///         FocusManager.instance.primaryFocus?.unfocus();
///       },
///       child: Scaffold(
///         key: scaffoldKey,
///         backgroundColor: const Color(0xFFF1F4F8),
///         body: SafeArea(
///           top: true,
///           child: Stack(
///             children: [
///               // Gradiente sutil de fundo (mantém compatibilidade; apenas
/// visual)
///               Positioned.fill(
///                 child: IgnorePointer(
///                   ignoring: true,
///                   child: DecoratedBox(
///                     decoration: const BoxDecoration(
///                       gradient: LinearGradient(
///                         begin: Alignment.topCenter,
///                         end: Alignment.bottomCenter,
///                         colors: [
///                           Color(0x11FFFFFF),
///                           Color(0x00FFFFFF),
///                         ],
///                       ),
///                     ),
///                   ),
///                 ),
///               ),
///
///               // Conteúdo
///               Center(
///                 child: Padding(
///                   padding: const EdgeInsets.all(16),
///                   child: ConstrainedBox(
///                     constraints: const BoxConstraints(maxWidth: 520),
///                     child: SingleChildScrollView(
///                       child: Column(
///                         children: [
///                           const SizedBox(height: 40),
///                           // Card principal
///                           Container(
///                             decoration: BoxDecoration(
///                               color: theme.secondaryBackground,
///                               borderRadius: BorderRadius.circular(20),
///                               boxShadow: const [
///                                 BoxShadow(
///                                   color: Color(0x15000000),
///                                   blurRadius: 24,
///                                   offset: Offset(0, 8),
///                                 ),
///                               ],
///                               border: Border.all(
///                                 color: theme.lineColor.withOpacity(0.6),
///                                 width: 1,
///                               ),
///                             ),
///                             padding: const EdgeInsets.fromLTRB(20, 24, 20,
/// 20),
///                             child: Column(
///                               crossAxisAlignment:
/// CrossAxisAlignment.stretch,
///                               children: [
///                                 _header(context),
///                                 const SizedBox(height: 28),
///
///                                 // BOTÃO ANDROID
///                                 _deviceButton(
///                                   context: context,
///                                   label: 'ANDROID',
///                                   icon: Icons.android_rounded,
///                                   onPressed: () async {
///                                     context.pushNamed(
///
/// SelectStationAndroidWidget.routeName,
///                                       extra: <String, dynamic>{
///                                         kTransitionInfoKey:
/// TransitionInfo(
///                                           hasTransition: true,
///                                           transitionType:
///                                               PageTransitionType.fade,
///                                           duration:
///                                               const Duration(milliseconds:
/// 0),
///                                         ),
///                                       },
///                                     );
///                                   },
///                                 ),
///
///                                 const SizedBox(height: 14),
///
///                                 // Divisor sutil entre opções
///                                 Row(
///                                   children: [
///                                     Expanded(
///                                       child: Container(
///                                         height: 1,
///                                         color:
///
/// theme.lineColor.withOpacity(0.6),
///                                       ),
///                                     ),
///                                     Padding(
///                                       padding: const EdgeInsets.symmetric(
///                                           horizontal: 10),
///                                       child: Text(
///                                         'or',
///                                         style: theme.labelMedium.override(
///                                           font: GoogleFonts.readexPro(
///                                             fontWeight: FontWeight.w500,
///                                             fontStyle:
///
/// theme.labelMedium.fontStyle,
///                                           ),
///                                           color: theme.secondaryText,
///                                           letterSpacing: 0.2,
///                                         ),
///                                       ),
///                                     ),
///                                     Expanded(
///                                       child: Container(
///                                         height: 1,
///                                         color:
///
/// theme.lineColor.withOpacity(0.6),
///                                       ),
///                                     ),
///                                   ],
///                                 ),
///
///                                 const SizedBox(height: 14),
///
///                                 // BOTÃO IPHONE
///                                 _deviceButton(
///                                   context: context,
///                                   label: 'IPHONE',
///                                   icon: Icons.phone_iphone_rounded,
///                                   onPressed: () async {
///                                     context.pushNamed(
///                                       SelectStationIphoneWidget.routeName,
///                                       extra: <String, dynamic>{
///                                         kTransitionInfoKey:
/// TransitionInfo(
///                                           hasTransition: true,
///                                           transitionType:
///                                               PageTransitionType.fade,
///                                           duration:
///                                               const Duration(milliseconds:
/// 0),
///                                         ),
///                                       },
///                                     );
///                                   },
///                                 ),
///
///                                 const SizedBox(height: 8),
///                               ],
///                             ),
///                           ),
///
///                           const SizedBox(height: 24),
///
///                           // Botão "Go Back"
///                           FFButtonWidget(
///                             onPressed: () async {
///                               context.safePop();
///                             },
///                             text: 'Go Back',
///                             icon: Icon(
///                               Icons.arrow_back_rounded,
///                               color: theme.searchColor,
///                               size: 20,
///                             ),
///                             options: FFButtonOptions(
///                               height: 44,
///                               padding: const
/// EdgeInsetsDirectional.fromSTEB(
///                                   16, 0, 16, 0),
///                               iconPadding:
///                                   const EdgeInsetsDirectional.fromSTEB(
///                                       0, 0, 8, 0),
///                               color: theme.primaryBtnText,
///                               textStyle: theme.titleSmall.override(
///                                 fontFamily: theme.titleSmallFamily,
///                                 color: theme.searchColor,
///                                 letterSpacing: 0.1,
///                                 useGoogleFonts: !theme.titleSmallIsCustom,
///                               ),
///                               elevation: 3,
///                               borderSide: const BorderSide(
///                                 color: Colors.transparent,
///                                 width: 1,
///                               ),
///                               borderRadius: BorderRadius.circular(12),
///                             ),
///                           ),
///
///                           const SizedBox(height: 12),
///                         ],
///                       ),
///                     ),
///                   ),
///                 ),
///               ),
///             ],
///           ),
///         ),
///       ),
///     );
///   }
/// }
///
class EscolhadeviceiaWidget extends StatefulWidget {
  const EscolhadeviceiaWidget({super.key});

  static String routeName = 'escolhadeviceia';
  static String routePath = 'escolhadeviceia';

  @override
  State<EscolhadeviceiaWidget> createState() => _EscolhadeviceiaWidgetState();
}

class _EscolhadeviceiaWidgetState extends State<EscolhadeviceiaWidget> {
  late EscolhadeviceiaModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EscolhadeviceiaModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFFF1F4F8),
        body: SafeArea(
          top: true,
          child: Stack(
            children: [
              Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0x11FFFFFF), Color(0x00FFFFFF)],
                    stops: [0.0, 1.0],
                    begin: AlignmentDirectional(0.0, -1.0),
                    end: AlignmentDirectional(0, 1.0),
                  ),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            20.0, 64.0, 20.0, 20.0),
                        child: Container(
                          width: double.infinity,
                          constraints: BoxConstraints(
                            maxWidth: 520.0,
                          ),
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 24.0,
                                color: Color(0x15000000),
                                offset: Offset(
                                  0.0,
                                  8.0,
                                ),
                              )
                            ],
                            borderRadius: BorderRadius.circular(20.0),
                            border: Border.all(
                              color: FlutterFlowTheme.of(context).alternate,
                              width: 1.0,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Column(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Which device is the Route on?',
                                      textAlign: TextAlign.start,
                                      style: FlutterFlowTheme.of(context)
                                          .displayMedium
                                          .override(
                                            fontFamily:
                                                FlutterFlowTheme.of(context)
                                                    .displayMediumFamily,
                                            color: Color(0xFF0F172A),
                                            fontSize: 28.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            useGoogleFonts:
                                                !FlutterFlowTheme.of(context)
                                                    .displayMediumIsCustom,
                                          ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 8.0, 0.0, 0.0),
                                      child: Text(
                                        'Choose your device to continue the setup.',
                                        style: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .override(
                                              fontFamily:
                                                  FlutterFlowTheme.of(context)
                                                      .labelLargeFamily,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              letterSpacing: 0.0,
                                              useGoogleFonts:
                                                  !FlutterFlowTheme.of(context)
                                                      .labelLargeIsCustom,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 28.0, 0.0, 0.0),
                                  child: FFButtonWidget(
                                    onPressed: () {
                                      print('Button pressed ...');
                                    },
                                    text: 'ANDROID',
                                    icon: Icon(
                                      Icons.android_rounded,
                                      size: 22.0,
                                    ),
                                    options: FFButtonOptions(
                                      width: double.infinity,
                                      height: 56.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          16.0, 0.0, 16.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 8.0, 0.0),
                                      iconColor: Colors.white,
                                      color: Color(0xFF19DB8A),
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .override(
                                            fontFamily:
                                                FlutterFlowTheme.of(context)
                                                    .titleMediumFamily,
                                            color: Colors.white,
                                            fontSize: 16.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            useGoogleFonts:
                                                !FlutterFlowTheme.of(context)
                                                    .titleMediumIsCustom,
                                          ),
                                      elevation: 6.0,
                                      borderSide: BorderSide(
                                        color: Colors.transparent,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(14.0),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 14.0, 0.0, 14.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Expanded(
                                        child: Container(
                                          height: 1.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .alternate,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            10.0, 0.0, 10.0, 0.0),
                                        child: Text(
                                          'or',
                                          style: FlutterFlowTheme.of(context)
                                              .labelMedium
                                              .override(
                                                fontFamily:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMediumFamily,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w500,
                                                useGoogleFonts:
                                                    !FlutterFlowTheme.of(
                                                            context)
                                                        .labelMediumIsCustom,
                                              ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Container(
                                          height: 1.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .alternate,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                FFButtonWidget(
                                  onPressed: () {
                                    print('Button pressed ...');
                                  },
                                  text: 'IPHONE',
                                  icon: Icon(
                                    Icons.phone_iphone_rounded,
                                    size: 22.0,
                                  ),
                                  options: FFButtonOptions(
                                    width: double.infinity,
                                    height: 56.0,
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 0.0, 16.0, 0.0),
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 8.0, 0.0),
                                    iconColor: Colors.white,
                                    color: Color(0xFF19DB8A),
                                    textStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .override(
                                          fontFamily:
                                              FlutterFlowTheme.of(context)
                                                  .titleMediumFamily,
                                          color: Colors.white,
                                          fontSize: 16.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          useGoogleFonts:
                                              !FlutterFlowTheme.of(context)
                                                  .titleMediumIsCustom,
                                        ),
                                    elevation: 6.0,
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(14.0),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            20.0, 24.0, 20.0, 12.0),
                        child: FFButtonWidget(
                          onPressed: () {
                            print('Button pressed ...');
                          },
                          text: 'Go Back',
                          icon: Icon(
                            Icons.arrow_back_rounded,
                            size: 20.0,
                          ),
                          options: FFButtonOptions(
                            height: 44.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 8.0, 0.0),
                            iconColor: FlutterFlowTheme.of(context).primaryText,
                            color:
                                FlutterFlowTheme.of(context).primaryBackground,
                            textStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                                  fontFamily: FlutterFlowTheme.of(context)
                                      .titleSmallFamily,
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                  letterSpacing: 0.0,
                                  useGoogleFonts: !FlutterFlowTheme.of(context)
                                      .titleSmallIsCustom,
                                ),
                            elevation: 3.0,
                            borderSide: BorderSide(
                              color: Colors.transparent,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
