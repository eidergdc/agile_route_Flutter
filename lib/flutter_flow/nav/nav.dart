import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '/auth/base_auth_user_provider.dart';

import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? WelcomeWidget() : LoginWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) =>
              appStateNotifier.loggedIn ? WelcomeWidget() : LoginWidget(),
          routes: [
            FFRoute(
              name: LogintestWidget.routeName,
              path: LogintestWidget.routePath,
              builder: (context, params) => LogintestWidget(),
            ),
            FFRoute(
              name: CriarContaWidget.routeName,
              path: CriarContaWidget.routePath,
              builder: (context, params) => CriarContaWidget(),
            ),
            FFRoute(
              name: DadosWidget.routeName,
              path: DadosWidget.routePath,
              builder: (context, params) => DadosWidget(),
            ),
            FFRoute(
              name: PaginaDaFotoWidget.routeName,
              path: PaginaDaFotoWidget.routePath,
              builder: (context, params) => PaginaDaFotoWidget(),
            ),
            FFRoute(
              name: MapsWidget.routeName,
              path: MapsWidget.routePath,
              builder: (context, params) => MapsWidget(),
            ),
            FFRoute(
              name: TrocarFotoWidget.routeName,
              path: TrocarFotoWidget.routePath,
              builder: (context, params) => TrocarFotoWidget(),
            ),
            FFRoute(
              name: CurrentStop2Widget.routeName,
              path: CurrentStop2Widget.routePath,
              requireAuth: true,
              builder: (context, params) => CurrentStop2Widget(),
            ),
            FFRoute(
              name: UpdatesWidget.routeName,
              path: UpdatesWidget.routePath,
              builder: (context, params) => UpdatesWidget(),
            ),
            FFRoute(
              name: ScheduleWidget.routeName,
              path: ScheduleWidget.routePath,
              builder: (context, params) => ScheduleWidget(),
            ),
            FFRoute(
              name: EarningsWidget.routeName,
              path: EarningsWidget.routePath,
              builder: (context, params) => EarningsWidget(),
            ),
            FFRoute(
              name: FeedbackWidget.routeName,
              path: FeedbackWidget.routePath,
              builder: (context, params) => FeedbackWidget(),
            ),
            FFRoute(
              name: SettingsWidget.routeName,
              path: SettingsWidget.routePath,
              builder: (context, params) => SettingsWidget(),
            ),
            FFRoute(
              name: HelpWidget.routeName,
              path: HelpWidget.routePath,
              builder: (context, params) => HelpWidget(),
            ),
            FFRoute(
              name: PickupWidget.routeName,
              path: PickupWidget.routePath,
              builder: (context, params) => PickupWidget(),
            ),
            FFRoute(
              name: YourDashboardWidget.routeName,
              path: YourDashboardWidget.routePath,
              builder: (context, params) => YourDashboardWidget(),
            ),
            FFRoute(
              name: CalendarWidget.routeName,
              path: CalendarWidget.routePath,
              builder: (context, params) => CalendarWidget(),
            ),
            FFRoute(
              name: OffersWidget.routeName,
              path: OffersWidget.routePath,
              builder: (context, params) => OffersWidget(),
            ),
            FFRoute(
              name: LearningPortalWidget.routeName,
              path: LearningPortalWidget.routePath,
              builder: (context, params) => LearningPortalWidget(),
            ),
            FFRoute(
              name: TodaysitineraryWidget.routeName,
              path: TodaysitineraryWidget.routePath,
              builder: (context, params) => TodaysitineraryWidget(),
            ),
            FFRoute(
              name: PAGINADAFOTOCopyWidget.routeName,
              path: PAGINADAFOTOCopyWidget.routePath,
              builder: (context, params) => PAGINADAFOTOCopyWidget(),
            ),
            FFRoute(
              name: PaginaSTGAndroidWidget.routeName,
              path: PaginaSTGAndroidWidget.routePath,
              requireAuth: true,
              builder: (context, params) => PaginaSTGAndroidWidget(),
            ),
            FFRoute(
              name: EscolhaSTGAndroidWidget.routeName,
              path: EscolhaSTGAndroidWidget.routePath,
              builder: (context, params) => EscolhaSTGAndroidWidget(),
            ),
            FFRoute(
              name: EscolhaDeviceWidget.routeName,
              path: EscolhaDeviceWidget.routePath,
              builder: (context, params) => EscolhaDeviceWidget(),
            ),
            FFRoute(
              name: EscolhaSTGIphoneWidget.routeName,
              path: EscolhaSTGIphoneWidget.routePath,
              builder: (context, params) => EscolhaSTGIphoneWidget(),
            ),
            FFRoute(
              name: PaginaSTGIphoneWidget.routeName,
              path: PaginaSTGIphoneWidget.routePath,
              builder: (context, params) => PaginaSTGIphoneWidget(),
            ),
            FFRoute(
              name: AssinaturaSucessoWidget.routeName,
              path: AssinaturaSucessoWidget.routePath,
              builder: (context, params) => AssinaturaSucessoWidget(),
            ),
            FFRoute(
              name: AssinaturaAtivaWidget.routeName,
              path: AssinaturaAtivaWidget.routePath,
              builder: (context, params) => AssinaturaAtivaWidget(),
            ),
            FFRoute(
              name: AssinaturaDesativadaWidget.routeName,
              path: AssinaturaDesativadaWidget.routePath,
              builder: (context, params) => AssinaturaDesativadaWidget(),
            ),
            FFRoute(
              name: DadosSemFotoWidget.routeName,
              path: DadosSemFotoWidget.routePath,
              requireAuth: true,
              builder: (context, params) => DadosSemFotoWidget(),
            ),
            FFRoute(
              name: LoginWidget.routeName,
              path: LoginWidget.routePath,
              builder: (context, params) => LoginWidget(),
            ),
            FFRoute(
              name: InserirFotoWidget.routeName,
              path: InserirFotoWidget.routePath,
              builder: (context, params) => InserirFotoWidget(),
            ),
            FFRoute(
              name: InformaoEmailWidget.routeName,
              path: InformaoEmailWidget.routePath,
              builder: (context, params) => InformaoEmailWidget(),
            ),
            FFRoute(
              name: WelcomeWidget.routeName,
              path: WelcomeWidget.routePath,
              builder: (context, params) => WelcomeWidget(),
            ),
            FFRoute(
              name: PaginaSTGAndroidAPKWidget.routeName,
              path: PaginaSTGAndroidAPKWidget.routePath,
              builder: (context, params) => PaginaSTGAndroidAPKWidget(),
            ),
            FFRoute(
              name: CurrentStopWidget.routeName,
              path: CurrentStopWidget.routePath,
              builder: (context, params) => CurrentStopWidget(),
            ),
            FFRoute(
              name: DadosRotaIphoneWidget.routeName,
              path: DadosRotaIphoneWidget.routePath,
              builder: (context, params) => DadosRotaIphoneWidget(),
            ),
            FFRoute(
              name: EscolhaSTGAndroidApkWidget.routeName,
              path: EscolhaSTGAndroidApkWidget.routePath,
              builder: (context, params) => EscolhaSTGAndroidApkWidget(),
            ),
            FFRoute(
              name: DadosRotaAndroidApkWidget.routeName,
              path: DadosRotaAndroidApkWidget.routePath,
              builder: (context, params) => DadosRotaAndroidApkWidget(),
            ),
            FFRoute(
              name: SelectStationAndroidWidget.routeName,
              path: SelectStationAndroidWidget.routePath,
              builder: (context, params) => SelectStationAndroidWidget(),
            ),
            FFRoute(
              name: CurrentStop222CopyWidget.routeName,
              path: CurrentStop222CopyWidget.routePath,
              builder: (context, params) => CurrentStop222CopyWidget(),
            ),
            FFRoute(
              name: RegrasdeUsoWidget.routeName,
              path: RegrasdeUsoWidget.routePath,
              builder: (context, params) => RegrasdeUsoWidget(),
            ),
            FFRoute(
              name: PrimeWidget.routeName,
              path: PrimeWidget.routePath,
              builder: (context, params) => PrimeWidget(),
            ),
            FFRoute(
              name: SelectStationBASEWidget.routeName,
              path: SelectStationBASEWidget.routePath,
              builder: (context, params) => SelectStationBASEWidget(),
            ),
            FFRoute(
              name: DadosRotaAndroidWidget.routeName,
              path: DadosRotaAndroidWidget.routePath,
              builder: (context, params) => DadosRotaAndroidWidget(),
            ),
            FFRoute(
              name: TelaTesteSenhaWidget.routeName,
              path: TelaTesteSenhaWidget.routePath,
              builder: (context, params) => TelaTesteSenhaWidget(),
            ),
            FFRoute(
              name: AvisoWidget.routeName,
              path: AvisoWidget.routePath,
              builder: (context, params) => AvisoWidget(),
            ),
            FFRoute(
              name: DadosRotaIphoneCopyWidget.routeName,
              path: DadosRotaIphoneCopyWidget.routePath,
              builder: (context, params) => DadosRotaIphoneCopyWidget(),
            ),
            FFRoute(
              name: PaginaSTGAndroidCopyWidget.routeName,
              path: PaginaSTGAndroidCopyWidget.routePath,
              requireAuth: true,
              builder: (context, params) => PaginaSTGAndroidCopyWidget(),
            ),
            FFRoute(
              name: DadosSemFotoCopyWidget.routeName,
              path: DadosSemFotoCopyWidget.routePath,
              requireAuth: true,
              builder: (context, params) => DadosSemFotoCopyWidget(),
            ),
            FFRoute(
              name: EscolhaDeviceCopyWidget.routeName,
              path: EscolhaDeviceCopyWidget.routePath,
              builder: (context, params) => EscolhaDeviceCopyWidget(),
            ),
            FFRoute(
              name: EscolhadeviceiaWidget.routeName,
              path: EscolhadeviceiaWidget.routePath,
              builder: (context, params) => EscolhadeviceiaWidget(),
            ),
            FFRoute(
              name: DadosRotaELKRIDGEWidget.routeName,
              path: DadosRotaELKRIDGEWidget.routePath,
              builder: (context, params) => DadosRotaELKRIDGEWidget(),
            ),
            FFRoute(
              name: DadosRotaIRVINEWidget.routeName,
              path: DadosRotaIRVINEWidget.routePath,
              builder: (context, params) => DadosRotaIRVINEWidget(),
            ),
            FFRoute(
              name: DadosRotaORLANDOWidget.routeName,
              path: DadosRotaORLANDOWidget.routePath,
              builder: (context, params) => DadosRotaORLANDOWidget(),
            ),
            FFRoute(
              name: DadosRotaTAMPAWidget.routeName,
              path: DadosRotaTAMPAWidget.routePath,
              builder: (context, params) => DadosRotaTAMPAWidget(),
            ),
            FFRoute(
              name: DadosRotaTAMARACWidget.routeName,
              path: DadosRotaTAMARACWidget.routePath,
              builder: (context, params) => DadosRotaTAMARACWidget(),
            ),
            FFRoute(
              name: DadosRotaSPRINGFIELDWidget.routeName,
              path: DadosRotaSPRINGFIELDWidget.routePath,
              builder: (context, params) => DadosRotaSPRINGFIELDWidget(),
            ),
            FFRoute(
              name: DadosRotaWESTBOROUGHWidget.routeName,
              path: DadosRotaWESTBOROUGHWidget.routePath,
              builder: (context, params) => DadosRotaWESTBOROUGHWidget(),
            ),
            FFRoute(
              name: DadosRotaBALTIMOREWidget.routeName,
              path: DadosRotaBALTIMOREWidget.routePath,
              builder: (context, params) => DadosRotaBALTIMOREWidget(),
            ),
            FFRoute(
              name: EscolhaSTGBALTIMOREWidget.routeName,
              path: EscolhaSTGBALTIMOREWidget.routePath,
              builder: (context, params) => EscolhaSTGBALTIMOREWidget(),
            ),
            FFRoute(
              name: EscolhaSTGELKRIDGEWidget.routeName,
              path: EscolhaSTGELKRIDGEWidget.routePath,
              builder: (context, params) => EscolhaSTGELKRIDGEWidget(),
            ),
            FFRoute(
              name: EscolhaSTGORLANDOWidget.routeName,
              path: EscolhaSTGORLANDOWidget.routePath,
              builder: (context, params) => EscolhaSTGORLANDOWidget(),
            ),
            FFRoute(
              name: EscolhaSTGTAMPAWidget.routeName,
              path: EscolhaSTGTAMPAWidget.routePath,
              builder: (context, params) => EscolhaSTGTAMPAWidget(),
            ),
            FFRoute(
              name: EscolhaSTGTAMARACWidget.routeName,
              path: EscolhaSTGTAMARACWidget.routePath,
              builder: (context, params) => EscolhaSTGTAMARACWidget(),
            ),
            FFRoute(
              name: EscolhaSTGSPRINGFIELDWidget.routeName,
              path: EscolhaSTGSPRINGFIELDWidget.routePath,
              builder: (context, params) => EscolhaSTGSPRINGFIELDWidget(),
            ),
            FFRoute(
              name: EscolhaSTGWESTBOROUGHWidget.routeName,
              path: EscolhaSTGWESTBOROUGHWidget.routePath,
              builder: (context, params) => EscolhaSTGWESTBOROUGHWidget(),
            ),
            FFRoute(
              name: EscolhaSTGIRVINEWidget.routeName,
              path: EscolhaSTGIRVINEWidget.routePath,
              builder: (context, params) => EscolhaSTGIRVINEWidget(),
            ),
            FFRoute(
              name: PaginaSTGELKRIDGEWidget.routeName,
              path: PaginaSTGELKRIDGEWidget.routePath,
              requireAuth: true,
              builder: (context, params) => PaginaSTGELKRIDGEWidget(),
            ),
            FFRoute(
              name: PaginaSTGIRVINEWidget.routeName,
              path: PaginaSTGIRVINEWidget.routePath,
              requireAuth: true,
              builder: (context, params) => PaginaSTGIRVINEWidget(),
            ),
            FFRoute(
              name: PaginaSTGBALTIMOREWidget.routeName,
              path: PaginaSTGBALTIMOREWidget.routePath,
              requireAuth: true,
              builder: (context, params) => PaginaSTGBALTIMOREWidget(),
            ),
            FFRoute(
              name: PaginaSTGORLANDOWidget.routeName,
              path: PaginaSTGORLANDOWidget.routePath,
              requireAuth: true,
              builder: (context, params) => PaginaSTGORLANDOWidget(),
            ),
            FFRoute(
              name: PaginaSTGTAMPAWidget.routeName,
              path: PaginaSTGTAMPAWidget.routePath,
              requireAuth: true,
              builder: (context, params) => PaginaSTGTAMPAWidget(),
            ),
            FFRoute(
              name: PaginaSTGTAMARACWidget.routeName,
              path: PaginaSTGTAMARACWidget.routePath,
              requireAuth: true,
              builder: (context, params) => PaginaSTGTAMARACWidget(),
            ),
            FFRoute(
              name: PaginaSTGSPRINGFIELDWidget.routeName,
              path: PaginaSTGSPRINGFIELDWidget.routePath,
              requireAuth: true,
              builder: (context, params) => PaginaSTGSPRINGFIELDWidget(),
            ),
            FFRoute(
              name: PaginaSTGWESTBOROUGHWidget.routeName,
              path: PaginaSTGWESTBOROUGHWidget.routePath,
              requireAuth: true,
              builder: (context, params) => PaginaSTGWESTBOROUGHWidget(),
            ),
            FFRoute(
              name: CurrentStopBALTIMOREWidget.routeName,
              path: CurrentStopBALTIMOREWidget.routePath,
              requireAuth: true,
              builder: (context, params) => CurrentStopBALTIMOREWidget(),
            ),
            FFRoute(
              name: CurrentStopELKRIDGEWidget.routeName,
              path: CurrentStopELKRIDGEWidget.routePath,
              requireAuth: true,
              builder: (context, params) => CurrentStopELKRIDGEWidget(),
            ),
            FFRoute(
              name: CurrentStopIRVINEWidget.routeName,
              path: CurrentStopIRVINEWidget.routePath,
              requireAuth: true,
              builder: (context, params) => CurrentStopIRVINEWidget(),
            ),
            FFRoute(
              name: CurrentStopORLANDOWidget.routeName,
              path: CurrentStopORLANDOWidget.routePath,
              requireAuth: true,
              builder: (context, params) => CurrentStopORLANDOWidget(),
            ),
            FFRoute(
              name: CurrentStopTAMPAWidget.routeName,
              path: CurrentStopTAMPAWidget.routePath,
              requireAuth: true,
              builder: (context, params) => CurrentStopTAMPAWidget(),
            ),
            FFRoute(
              name: CurrentStopSPRINGFIELDWidget.routeName,
              path: CurrentStopSPRINGFIELDWidget.routePath,
              requireAuth: true,
              builder: (context, params) => CurrentStopSPRINGFIELDWidget(),
            ),
            FFRoute(
              name: CurrentStopWESTBOROUGHWidget.routeName,
              path: CurrentStopWESTBOROUGHWidget.routePath,
              requireAuth: true,
              builder: (context, params) => CurrentStopWESTBOROUGHWidget(),
            ),
            FFRoute(
              name: CurrentStopTAMARACWidget.routeName,
              path: CurrentStopTAMARACWidget.routePath,
              requireAuth: true,
              builder: (context, params) => CurrentStopTAMARACWidget(),
            ),
            FFRoute(
              name: CurrentStopIRVINE2Widget.routeName,
              path: CurrentStopIRVINE2Widget.routePath,
              builder: (context, params) => CurrentStopIRVINE2Widget(),
            ),
            FFRoute(
              name: CurrentStopOrlando2Widget.routeName,
              path: CurrentStopOrlando2Widget.routePath,
              builder: (context, params) => CurrentStopOrlando2Widget(),
            ),
            FFRoute(
              name: CurrentStopOrlando2CopyWidget.routeName,
              path: CurrentStopOrlando2CopyWidget.routePath,
              builder: (context, params) => CurrentStopOrlando2CopyWidget(),
            ),
            FFRoute(
              name: CurrentStopIRVINE2CopyWidget.routeName,
              path: CurrentStopIRVINE2CopyWidget.routePath,
              builder: (context, params) => CurrentStopIRVINE2CopyWidget(),
            ),
            FFRoute(
              name: CurrentStopIRVINE4Widget.routeName,
              path: CurrentStopIRVINE4Widget.routePath,
              builder: (context, params) => CurrentStopIRVINE4Widget(),
            ),
            FFRoute(
              name: CurrentStopIRVINE6Widget.routeName,
              path: CurrentStopIRVINE6Widget.routePath,
              builder: (context, params) => CurrentStopIRVINE6Widget(),
            ),
            FFRoute(
              name: CurrentStopIRVINE7Widget.routeName,
              path: CurrentStopIRVINE7Widget.routePath,
              builder: (context, params) => CurrentStopIRVINE7Widget(),
            ),
            FFRoute(
              name: CurrentStopBASEWidget.routeName,
              path: CurrentStopBASEWidget.routePath,
              builder: (context, params) => CurrentStopBASEWidget(),
            ),
            FFRoute(
              name: DadosRotaBASEWidget.routeName,
              path: DadosRotaBASEWidget.routePath,
              builder: (context, params) => DadosRotaBASEWidget(),
            ),
            FFRoute(
              name: CurrentStopBASESpringfieldWidget.routeName,
              path: CurrentStopBASESpringfieldWidget.routePath,
              builder: (context, params) => CurrentStopBASESpringfieldWidget(),
            ),
            FFRoute(
              name: DadosRotaBASESpringfieldWidget.routeName,
              path: DadosRotaBASESpringfieldWidget.routePath,
              builder: (context, params) => DadosRotaBASESpringfieldWidget(),
            ),
            FFRoute(
              name: CurrentStopBALTIMORE2Widget.routeName,
              path: CurrentStopBALTIMORE2Widget.routePath,
              builder: (context, params) => CurrentStopBALTIMORE2Widget(),
            ),
            FFRoute(
              name: CurrentStopELKRIDGE2Widget.routeName,
              path: CurrentStopELKRIDGE2Widget.routePath,
              builder: (context, params) => CurrentStopELKRIDGE2Widget(),
            ),
            FFRoute(
              name: CurrentStopORLANDO2Widget.routeName,
              path: CurrentStopORLANDO2Widget.routePath,
              builder: (context, params) => CurrentStopORLANDO2Widget(),
            ),
            FFRoute(
              name: CurrentStopTAMPA2Widget.routeName,
              path: CurrentStopTAMPA2Widget.routePath,
              builder: (context, params) => CurrentStopTAMPA2Widget(),
            ),
            FFRoute(
              name: CurrentStopTAMARAC2Widget.routeName,
              path: CurrentStopTAMARAC2Widget.routePath,
              builder: (context, params) => CurrentStopTAMARAC2Widget(),
            ),
            FFRoute(
              name: CurrentStopSPRINGFIELD2Widget.routeName,
              path: CurrentStopSPRINGFIELD2Widget.routePath,
              builder: (context, params) => CurrentStopSPRINGFIELD2Widget(),
            ),
            FFRoute(
              name: CurrentStopWESTBOROUGH2Widget.routeName,
              path: CurrentStopWESTBOROUGH2Widget.routePath,
              builder: (context, params) => CurrentStopWESTBOROUGH2Widget(),
            ),
            FFRoute(
              name: DadosRotaBALTIMORE2Widget.routeName,
              path: DadosRotaBALTIMORE2Widget.routePath,
              builder: (context, params) => DadosRotaBALTIMORE2Widget(),
            ),
            FFRoute(
              name: DadosRotaELKRIDGE2Widget.routeName,
              path: DadosRotaELKRIDGE2Widget.routePath,
              builder: (context, params) => DadosRotaELKRIDGE2Widget(),
            ),
            FFRoute(
              name: DadosRotaORLANDO2Widget.routeName,
              path: DadosRotaORLANDO2Widget.routePath,
              builder: (context, params) => DadosRotaORLANDO2Widget(),
            ),
            FFRoute(
              name: DadosRotaTAMPA3Widget.routeName,
              path: DadosRotaTAMPA3Widget.routePath,
              builder: (context, params) => DadosRotaTAMPA3Widget(),
            ),
            FFRoute(
              name: CurrentStopVIRGINIABEACHWidget.routeName,
              path: CurrentStopVIRGINIABEACHWidget.routePath,
              builder: (context, params) => CurrentStopVIRGINIABEACHWidget(),
            ),
            FFRoute(
              name: DadosRotaIVIRGINIABEACHWidget.routeName,
              path: DadosRotaIVIRGINIABEACHWidget.routePath,
              builder: (context, params) => DadosRotaIVIRGINIABEACHWidget(),
            )
          ].map((r) => r.toRoute(appStateNotifier)).toList(),
        ),
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/Login2';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Container(
                  color: Color(0x00E8E8E8),
                  child: Center(
                    child: Image.asset(
                      'assets/images/Icone_solucoes.png',
                      width: 400.0,
                      height: 400.0,
                      fit: BoxFit.contain,
                    ),
                  ),
                )
              : page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
