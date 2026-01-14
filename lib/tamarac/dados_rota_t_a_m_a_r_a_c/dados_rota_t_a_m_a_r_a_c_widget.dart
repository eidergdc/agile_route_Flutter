import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dados_rota_t_a_m_a_r_a_c_model.dart';
export 'dados_rota_t_a_m_a_r_a_c_model.dart';

class DadosRotaTAMARACWidget extends StatefulWidget {
  const DadosRotaTAMARACWidget({super.key});

  static String routeName = 'DadosRota_TAMARAC';
  static String routePath = 'DadosRota_TAMARAC';

  @override
  State<DadosRotaTAMARACWidget> createState() => _DadosRotaTAMARACWidgetState();
}

class _DadosRotaTAMARACWidgetState extends State<DadosRotaTAMARACWidget> {
  late DadosRotaTAMARACModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DadosRotaTAMARACModel());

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
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 100.0, 0.0, 0.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Text(
                      'TAMARAC',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily:
                                FlutterFlowTheme.of(context).bodyMediumFamily,
                            color: Color(0xFF010000),
                            letterSpacing: 0.0,
                            useGoogleFonts: !FlutterFlowTheme.of(context)
                                .bodyMediumIsCustom,
                          ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(16.0),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 20.0, 0.0, 5.0),
                              child: StreamBuilder<List<UsersRecord>>(
                                stream: queryUsersRecord(
                                  queryBuilder: (usersRecord) =>
                                      usersRecord.orderBy('letra'),
                                  singleRecord: true,
                                ),
                                builder: (context, snapshot) {
                                  // Customize what your widget looks like when it's loading.
                                  if (!snapshot.hasData) {
                                    return Center(
                                      child: SizedBox(
                                        width: 35.0,
                                        height: 35.0,
                                        child: SpinKitSquareCircle(
                                          color: FlutterFlowTheme.of(context)
                                              .lineColor,
                                          size: 35.0,
                                        ),
                                      ),
                                    );
                                  }
                                  List<UsersRecord>
                                      dropDownTimerUsersRecordList =
                                      snapshot.data!;
                                  // Return an empty Container when the item does not exist.
                                  if (snapshot.data!.isEmpty) {
                                    return Container();
                                  }
                                  final dropDownTimerUsersRecord =
                                      dropDownTimerUsersRecordList.isNotEmpty
                                          ? dropDownTimerUsersRecordList.first
                                          : null;

                                  return FlutterFlowDropDown<String>(
                                    controller:
                                        _model.dropDownTimerValueController ??=
                                            FormFieldController<String>(null),
                                    options: [
                                      '3:00 AM – 8:00 AM',
                                      '4:00 AM – 9:00 AM',
                                      '5:00 AM – 10:00 AM',
                                      '6:00 AM – 11:00 AM',
                                      '7:00 AM – 12:00 PM',
                                      '8:00 AM – 1:00 PM',
                                      '9:00 AM – 2:00 PM',
                                      '10:00 AM – 3:00 PM',
                                      '11:00 AM – 4:00 PM',
                                      '12:00 PM – 5:00 PM',
                                      '1:00 PM – 6:00 PM',
                                      '2:00 PM – 7:00 PM',
                                      '3:00 PM – 8:00 PM',
                                      '4:00 PM – 9:00 PM',
                                      '5:00 PM – 10:00 PM'
                                    ],
                                    onChanged: (val) => safeSetState(
                                        () => _model.dropDownTimerValue = val),
                                    width: 300.0,
                                    height: 50.0,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMediumFamily,
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.normal,
                                          useGoogleFonts:
                                              !FlutterFlowTheme.of(context)
                                                  .bodyMediumIsCustom,
                                        ),
                                    hintText: 'Select Timer',
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 24.0,
                                    ),
                                    fillColor: FlutterFlowTheme.of(context)
                                        .primaryBtnText,
                                    elevation: 2.0,
                                    borderColor:
                                        FlutterFlowTheme.of(context).lineColor,
                                    borderWidth: 2.0,
                                    borderRadius: 8.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 4.0, 16.0, 4.0),
                                    hidesUnderline: true,
                                    isSearchable: false,
                                    isMultiSelect: false,
                                  );
                                },
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 20.0, 0.0, 5.0),
                              child: StreamBuilder<List<UsersRecord>>(
                                stream: queryUsersRecord(
                                  queryBuilder: (usersRecord) =>
                                      usersRecord.orderBy('letra'),
                                  singleRecord: true,
                                ),
                                builder: (context, snapshot) {
                                  // Customize what your widget looks like when it's loading.
                                  if (!snapshot.hasData) {
                                    return Center(
                                      child: SizedBox(
                                        width: 35.0,
                                        height: 35.0,
                                        child: SpinKitSquareCircle(
                                          color: FlutterFlowTheme.of(context)
                                              .lineColor,
                                          size: 35.0,
                                        ),
                                      ),
                                    );
                                  }
                                  List<UsersRecord> dropDownUsersRecordList =
                                      snapshot.data!;
                                  // Return an empty Container when the item does not exist.
                                  if (snapshot.data!.isEmpty) {
                                    return Container();
                                  }
                                  final dropDownUsersRecord =
                                      dropDownUsersRecordList.isNotEmpty
                                          ? dropDownUsersRecordList.first
                                          : null;

                                  return FlutterFlowDropDown<String>(
                                    controller:
                                        _model.dropDownValueController1 ??=
                                            FormFieldController<String>(null),
                                    options: [
                                      'A',
                                      'B',
                                      'C',
                                      'D',
                                      'E',
                                      'F',
                                      'G',
                                      'H',
                                      'I',
                                      'J',
                                      'L',
                                      'K',
                                      'M',
                                      'N',
                                      'O',
                                      'P',
                                      'Q',
                                      'R',
                                      'S',
                                      'T',
                                      'U',
                                      'V',
                                      'X',
                                      'Z'
                                    ],
                                    onChanged: (val) => safeSetState(
                                        () => _model.dropDownValue1 = val),
                                    width: 300.0,
                                    height: 50.0,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMediumFamily,
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.normal,
                                          useGoogleFonts:
                                              !FlutterFlowTheme.of(context)
                                                  .bodyMediumIsCustom,
                                        ),
                                    hintText: 'Select Letter',
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 24.0,
                                    ),
                                    fillColor: FlutterFlowTheme.of(context)
                                        .primaryBtnText,
                                    elevation: 2.0,
                                    borderColor:
                                        FlutterFlowTheme.of(context).lineColor,
                                    borderWidth: 2.0,
                                    borderRadius: 8.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 4.0, 16.0, 4.0),
                                    hidesUnderline: true,
                                    isSearchable: false,
                                    isMultiSelect: false,
                                  );
                                },
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 5.0, 0.0, 5.0),
                              child: StreamBuilder<List<UsersRecord>>(
                                stream: queryUsersRecord(
                                  queryBuilder: (usersRecord) =>
                                      usersRecord.orderBy('letra'),
                                  singleRecord: true,
                                ),
                                builder: (context, snapshot) {
                                  // Customize what your widget looks like when it's loading.
                                  if (!snapshot.hasData) {
                                    return Center(
                                      child: SizedBox(
                                        width: 35.0,
                                        height: 35.0,
                                        child: SpinKitSquareCircle(
                                          color: FlutterFlowTheme.of(context)
                                              .lineColor,
                                          size: 35.0,
                                        ),
                                      ),
                                    );
                                  }
                                  List<UsersRecord> dropDownUsersRecordList =
                                      snapshot.data!;
                                  // Return an empty Container when the item does not exist.
                                  if (snapshot.data!.isEmpty) {
                                    return Container();
                                  }
                                  final dropDownUsersRecord =
                                      dropDownUsersRecordList.isNotEmpty
                                          ? dropDownUsersRecordList.first
                                          : null;

                                  return FlutterFlowDropDown<String>(
                                    controller:
                                        _model.dropDownValueController2 ??=
                                            FormFieldController<String>(null),
                                    options: [
                                      'L01',
                                      'L02',
                                      'L03',
                                      'L04',
                                      'L05',
                                      'L06',
                                      'L07',
                                      'L08',
                                      'L09',
                                      'L10',
                                      'L11',
                                      'L12',
                                      'L13',
                                      'L14',
                                      'L15',
                                      'L16',
                                      'L17',
                                      'L18',
                                      'L19',
                                      'L20',
                                      'L21',
                                      'L22',
                                      'L23',
                                      'L24',
                                      'L25',
                                      'L26',
                                      'L27',
                                      'L28',
                                      'L29',
                                      'L30',
                                      'L31',
                                      'L32',
                                      'L33',
                                      'L34',
                                      'L35',
                                      'L36',
                                      'L37',
                                      'L38',
                                      'L39',
                                      'L40',
                                      'L41',
                                      'L42',
                                      'L43',
                                      'L44',
                                      'L45',
                                      'L46',
                                      'L47',
                                      'L48',
                                      'L49',
                                      'L50'
                                    ],
                                    onChanged: (val) => safeSetState(
                                        () => _model.dropDownValue2 = val),
                                    width: 300.0,
                                    height: 50.0,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMediumFamily,
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.normal,
                                          useGoogleFonts:
                                              !FlutterFlowTheme.of(context)
                                                  .bodyMediumIsCustom,
                                        ),
                                    hintText: 'Select Number',
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 24.0,
                                    ),
                                    fillColor: FlutterFlowTheme.of(context)
                                        .primaryBtnText,
                                    elevation: 2.0,
                                    borderColor:
                                        FlutterFlowTheme.of(context).alternate,
                                    borderWidth: 2.0,
                                    borderRadius: 8.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 4.0, 16.0, 4.0),
                                    hidesUnderline: true,
                                    isSearchable: false,
                                    isMultiSelect: false,
                                  );
                                },
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 5.0, 0.0, 5.0),
                              child: StreamBuilder<List<UsersRecord>>(
                                stream: queryUsersRecord(
                                  queryBuilder: (usersRecord) =>
                                      usersRecord.orderBy('letra'),
                                  singleRecord: true,
                                ),
                                builder: (context, snapshot) {
                                  // Customize what your widget looks like when it's loading.
                                  if (!snapshot.hasData) {
                                    return Center(
                                      child: SizedBox(
                                        width: 35.0,
                                        height: 35.0,
                                        child: SpinKitSquareCircle(
                                          color: FlutterFlowTheme.of(context)
                                              .lineColor,
                                          size: 35.0,
                                        ),
                                      ),
                                    );
                                  }
                                  List<UsersRecord> dropDownUsersRecordList =
                                      snapshot.data!;
                                  // Return an empty Container when the item does not exist.
                                  if (snapshot.data!.isEmpty) {
                                    return Container();
                                  }
                                  final dropDownUsersRecord =
                                      dropDownUsersRecordList.isNotEmpty
                                          ? dropDownUsersRecordList.first
                                          : null;

                                  return FlutterFlowDropDown<String>(
                                    controller:
                                        _model.dropDownValueController3 ??=
                                            FormFieldController<String>(null),
                                    options: [
                                      ' ACCOKEEK',
                                      ' ALEXANDRIA',
                                      'ARLINGTON',
                                      'ANNANDALE',
                                      'BETHESDA ',
                                      'BOWIE',
                                      'BRIANS ROAD',
                                      'BURKE',
                                      'CAPITOL HEIGHTS',
                                      ' CHEVY CHASE',
                                      'CLINTON',
                                      'DUMFRIES',
                                      'DEALE',
                                      'FALLS CHURCH',
                                      'FAIRFAX',
                                      'FAIRFAX  STATION',
                                      'FORT WASHINGTON ',
                                      'FRIENDSHIP',
                                      'GERMANTOWN',
                                      'GAITHERSBURG',
                                      'GREAT FALLS',
                                      'HYATTSVILLE',
                                      'KENSINGTON',
                                      'LANDOVER',
                                      'LORTON',
                                      'LOTHIAN',
                                      'MANASSAS',
                                      'MITCHELLVILLE',
                                      ' MC LEAN',
                                      ' OXON HILLS',
                                      'POTOMAC',
                                      'POOLESVILLE',
                                      'ROCKVILLE',
                                      'SILVER SPRING ',
                                      'SPRINGFIELD',
                                      'SUITLAND',
                                      ' TEMPLE HILLS',
                                      'UPPER MARLBORO',
                                      'VIENNA',
                                      'WASHINGTON',
                                      'WOODBRIDGE',
                                      '--------------------------',
                                      'ANNAPOLIS',
                                      'BALTIMORE',
                                      'BELTSVILLE',
                                      'CATONSVILLE',
                                      'COLUMBIA',
                                      'COLLEGE PARK',
                                      'EDGEWOOD',
                                      'ELKRIDGE',
                                      'FREDERICK',
                                      'GREENBELT',
                                      'HANOVER',
                                      'LAUREL',
                                      'PARKSVILLE',
                                      '--------------------------',
                                      'ALISO VIEJO  ',
                                      'ANAHEIM',
                                      'BUENA PARK  ',
                                      'CARSON',
                                      'COMPTON',
                                      'CORONA DEL MAR  ',
                                      'COSTA MESA  ',
                                      'CYPRESS',
                                      'DANA POINT  ',
                                      'DOWNEY',
                                      'FOUNTAIN VALLEY  ',
                                      'FULLERTON  ',
                                      'GARDEN GROVE  ',
                                      'HUNTINGTON BEACH  ',
                                      'IRVINE',
                                      'LADERA RANCH  ',
                                      'LAGUNA BEACH  ',
                                      'LAGUNA HILLS  ',
                                      'LAGUNA NIGUEL  ',
                                      'LAGUNA WOODS  ',
                                      'LAKE FOREST  ',
                                      'LAKEWOOD  ',
                                      'LONG BEACH  ',
                                      'LOS ALAMITOS  ',
                                      'MIDWAY CITY',
                                      'MISSION VIEJO  ',
                                      '  NEWPORT BEACH  ',
                                      'NEWPORT COAST',
                                      'ORANGE',
                                      'RANCHO SANTA MARGARITA  ',
                                      'REDONDO BEACH  ',
                                      'SAN CLEMENTE  ',
                                      'SAN JUAN CAPISTRANO  ',
                                      'SAN PEDRO  ',
                                      'SANTA ANA  ',
                                      'SEAL BEACH ',
                                      'SIGNAL HILL ',
                                      '  STANTON  ',
                                      '  SUNSET BEACH  ',
                                      'TORRANCE',
                                      'TUSTIN',
                                      'WESTMINSTER',
                                      'WHITTIER',
                                      '--------------------------',
                                      'ACTON',
                                      'ARLINGTON\n',
                                      'ASHLAND',
                                      'BEDFORD',
                                      'BELMONT',
                                      'BEVERLY',
                                      'BRAINTREE',
                                      'BROOKLINE',
                                      'BURLINGTON',
                                      'CAMBRIDGE',
                                      'CANTON',
                                      'CARLISLE',
                                      'CHELSEA',
                                      'COHASSET',
                                      'CONCORD',
                                      'DANVERS',
                                      'DEDHAM',
                                      'DOVER',
                                      'EVERETT',
                                      'FRAMINGHAM',
                                      'GLOUCESTER',
                                      'HAMILTON',
                                      'HINGHAM',
                                      'HOPKINTON',
                                      'HUDSON',
                                      'IPSWICH',
                                      'LEXINGTON',
                                      'LINCOLN',
                                      'LITTLETON',
                                      'LYNN',
                                      'LYNNFIELD',
                                      'MALDEN',
                                      'MARBLEHEAD',
                                      'MARLBOROUGH',
                                      'MEDFORD',
                                      'MELROSE',
                                      'MIDDLETON',
                                      'MILFORD',
                                      'MILLIS',
                                      'MILTON',
                                      'NAHANT',
                                      'NATICK',
                                      'NEEDHAM',
                                      'NEWTON',
                                      'NORWOOD',
                                      'PEABODY',
                                      'QUINCY',
                                      'REVERE',
                                      'SALEM',
                                      'SAUGUS',
                                      'SOMERVILLE',
                                      'STONEHAM',
                                      'STOUGHTON',
                                      'SUDBURY',
                                      'WALTHAM',
                                      'WATERTOWN',
                                      'WELLESLEY',
                                      'WEYMOUTH',
                                      'WINCHESTER',
                                      'WINTHROP',
                                      'WOBURN'
                                    ],
                                    onChanged: (val) => safeSetState(
                                        () => _model.dropDownValue3 = val),
                                    width: 300.0,
                                    height: 50.0,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMediumFamily,
                                          color: FlutterFlowTheme.of(context)
                                              .lineColor,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.normal,
                                          useGoogleFonts:
                                              !FlutterFlowTheme.of(context)
                                                  .bodyMediumIsCustom,
                                        ),
                                    hintText: 'Select City',
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 24.0,
                                    ),
                                    fillColor:
                                        FlutterFlowTheme.of(context).noaktive,
                                    elevation: 2.0,
                                    borderColor:
                                        FlutterFlowTheme.of(context).alternate,
                                    borderWidth: 2.0,
                                    borderRadius: 8.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 4.0, 16.0, 4.0),
                                    hidesUnderline: true,
                                    isSearchable: false,
                                    isMultiSelect: false,
                                  );
                                },
                              ),
                            ),
                            Divider(
                              thickness: 1.0,
                              color: FlutterFlowTheme.of(context).lineColor,
                            ),
                            AuthUserStreamWidget(
                              builder: (context) =>
                                  StreamBuilder<List<UsersRecord>>(
                                stream: queryUsersRecord(
                                  queryBuilder: (usersRecord) =>
                                      usersRecord.where(
                                    'display_name',
                                    isEqualTo: currentUserDisplayName,
                                  ),
                                  singleRecord: true,
                                ),
                                builder: (context, snapshot) {
                                  // Customize what your widget looks like when it's loading.
                                  if (!snapshot.hasData) {
                                    return Center(
                                      child: SizedBox(
                                        width: 35.0,
                                        height: 35.0,
                                        child: SpinKitSquareCircle(
                                          color: FlutterFlowTheme.of(context)
                                              .lineColor,
                                          size: 35.0,
                                        ),
                                      ),
                                    );
                                  }
                                  List<UsersRecord> listViewUsersRecordList =
                                      snapshot.data!;
                                  // Return an empty Container when the item does not exist.
                                  if (snapshot.data!.isEmpty) {
                                    return Container();
                                  }
                                  final listViewUsersRecord =
                                      listViewUsersRecordList.isNotEmpty
                                          ? listViewUsersRecordList.first
                                          : null;

                                  return ListView(
                                    padding: EdgeInsets.zero,
                                    shrinkWrap: true,
                                    scrollDirection: Axis.vertical,
                                    children: [
                                      Container(
                                        width: 0.0,
                                        height: 117.0,
                                        constraints: BoxConstraints(
                                          minWidth: 50.0,
                                          minHeight: 20.0,
                                          maxWidth: 50.0,
                                          maxHeight: 50.0,
                                        ),
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .primaryBtnText,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            if ((_model.dropDownValue1 != null && _model.dropDownValue1 != '') &&
                                                (_model.dropDownValue2 !=
                                                        null &&
                                                    _model.dropDownValue2 !=
                                                        '') &&
                                                (_model.dropDownValue3 !=
                                                        null &&
                                                    _model.dropDownValue3 !=
                                                        ''))
                                              Text(
                                                '${_model.dropDownValue1} - ${_model.dropDownValue2} - ${_model.dropDownValue3}',
                                                textAlign: TextAlign.center,
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      fontFamily:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMediumFamily,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .lineColor,
                                                      letterSpacing: 0.0,
                                                      useGoogleFonts:
                                                          !FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMediumIsCustom,
                                                    ),
                                              ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),
                            Divider(
                              thickness: 1.0,
                              color: FlutterFlowTheme.of(context).lineColor,
                            ),
                            Divider(
                              thickness: 1.0,
                              color: FlutterFlowTheme.of(context).lineColor,
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 100.0),
                              child: StreamBuilder<List<UsersRecord>>(
                                stream: queryUsersRecord(
                                  queryBuilder: (usersRecord) =>
                                      usersRecord.orderBy('letra'),
                                  singleRecord: true,
                                ),
                                builder: (context, snapshot) {
                                  // Customize what your widget looks like when it's loading.
                                  if (!snapshot.hasData) {
                                    return Center(
                                      child: SizedBox(
                                        width: 35.0,
                                        height: 35.0,
                                        child: SpinKitSquareCircle(
                                          color: FlutterFlowTheme.of(context)
                                              .lineColor,
                                          size: 35.0,
                                        ),
                                      ),
                                    );
                                  }
                                  List<UsersRecord>
                                      dropDownStopUsersRecordList =
                                      snapshot.data!;
                                  // Return an empty Container when the item does not exist.
                                  if (snapshot.data!.isEmpty) {
                                    return Container();
                                  }
                                  final dropDownStopUsersRecord =
                                      dropDownStopUsersRecordList.isNotEmpty
                                          ? dropDownStopUsersRecordList.first
                                          : null;

                                  return FlutterFlowDropDown<String>(
                                    controller:
                                        _model.dropDownStopValueController ??=
                                            FormFieldController<String>(
                                      _model.dropDownStopValue ??= '23',
                                    ),
                                    options: [
                                      '1',
                                      '2',
                                      '3',
                                      '4',
                                      '5',
                                      '6',
                                      '7',
                                      '8',
                                      '9',
                                      '10',
                                      '11',
                                      '12',
                                      '13',
                                      '14',
                                      '15',
                                      '16',
                                      '17',
                                      '18',
                                      '19',
                                      '20',
                                      '21',
                                      '22',
                                      '23'
                                    ],
                                    onChanged: (val) => safeSetState(
                                        () => _model.dropDownStopValue = val),
                                    width: 300.0,
                                    height: 50.0,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMediumFamily,
                                          color: FlutterFlowTheme.of(context)
                                              .lineColor,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.normal,
                                          useGoogleFonts:
                                              !FlutterFlowTheme.of(context)
                                                  .bodyMediumIsCustom,
                                        ),
                                    hintText: 'Number Stops',
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 24.0,
                                    ),
                                    fillColor:
                                        FlutterFlowTheme.of(context).noaktive,
                                    elevation: 2.0,
                                    borderColor:
                                        FlutterFlowTheme.of(context).alternate,
                                    borderWidth: 2.0,
                                    borderRadius: 8.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 4.0, 16.0, 4.0),
                                    hidesUnderline: true,
                                    isSearchable: false,
                                    isMultiSelect: false,
                                  );
                                },
                              ),
                            ),
                            Divider(
                              thickness: 1.0,
                              color: FlutterFlowTheme.of(context).lineColor,
                            ),
                            Align(
                              alignment: AlignmentDirectional(0.0, -1.0),
                              child: FFButtonWidget(
                                onPressed: () async {
                                  FFAppState().Litter = _model.dropDownValue1!;
                                  FFAppState().Number = _model.dropDownValue2!;
                                  FFAppState().City = _model.dropDownValue3!;
                                  FFAppState().Stops =
                                      _model.dropDownStopValue!;
                                  FFAppState().Timer =
                                      _model.dropDownTimerValue!;
                                  FFAppState().update(() {});

                                  context.pushNamed(
                                    CurrentStopTAMARAC2Widget.routeName,
                                    extra: <String, dynamic>{
                                      kTransitionInfoKey: TransitionInfo(
                                        hasTransition: true,
                                        transitionType: PageTransitionType.fade,
                                        duration: Duration(milliseconds: 0),
                                      ),
                                    },
                                  );
                                },
                                text: 'Acess App',
                                options: FFButtonOptions(
                                  width: double.infinity,
                                  height: 55.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color:
                                      FlutterFlowTheme.of(context).customColor1,
                                  textStyle: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .override(
                                        font: GoogleFonts.readexPro(
                                          fontWeight: FontWeight.w500,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleMedium
                                                  .fontStyle,
                                        ),
                                        color: Colors.white,
                                        fontSize: 16.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .fontStyle,
                                      ),
                                  elevation: 2.0,
                                  borderRadius: BorderRadius.circular(10.0),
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
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 50.0, 0.0, 0.0),
                child: Container(
                  width: 100.0,
                  height: 50.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                  ),
                  child: FFButtonWidget(
                    onPressed: () async {
                      context.safePop();
                    },
                    text: 'Go Back',
                    options: FFButtonOptions(
                      height: 3.0,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: FlutterFlowTheme.of(context).primaryBtnText,
                      textStyle: FlutterFlowTheme.of(context)
                          .titleSmall
                          .override(
                            fontFamily:
                                FlutterFlowTheme.of(context).titleSmallFamily,
                            color: FlutterFlowTheme.of(context).lineColor,
                            letterSpacing: 0.0,
                            useGoogleFonts: !FlutterFlowTheme.of(context)
                                .titleSmallIsCustom,
                          ),
                      elevation: 3.0,
                      borderSide: BorderSide(
                        color: FlutterFlowTheme.of(context).primaryBtnText,
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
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
