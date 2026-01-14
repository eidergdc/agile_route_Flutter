import 'dart:convert';
import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start Stripe Group Code

class StripeGroup {
  static String getBaseUrl() => 'https://api.stripe.com/v1';
  static Map<String, String> headers = {
    'Authorization': 'Bearer YOUR_STRIPE_TEST_SECRET_KEY',
  };
  static RetrieveBalanceBuscarSaldoCall retrieveBalanceBuscarSaldoCall =
      RetrieveBalanceBuscarSaldoCall();
  static CreateCHECKOUTSessionCall createCHECKOUTSessionCall =
      CreateCHECKOUTSessionCall();
  static RetrievePaymentIntentCall retrievePaymentIntentCall =
      RetrievePaymentIntentCall();
  static ListCustumersCall listCustumersCall = ListCustumersCall();
}

class RetrieveBalanceBuscarSaldoCall {
  Future<ApiCallResponse> call() async {
    final baseUrl = StripeGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Retrieve balance  Buscar Saldo',
      apiUrl: '${baseUrl}/balance',
      callType: ApiCallType.GET,
      headers: {'Authorization': 'Bearer YOUR_STRIPE_TEST_SECRET_KEY'},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CreateCHECKOUTSessionCall {
  Future<ApiCallResponse> call({
    String? lineItems0price = 'price_1NxCrHDgzqRUuIvDMxVtG7w6',
    int? lineItems0quantity = 1,
    String? mode = 'payment',
    String? custumerEmail = '',
    String? successUrl = '',
  }) async {
    final baseUrl = StripeGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Create CHECKOUT  Session',
      apiUrl: '${baseUrl}/checkout/sessions',
      callType: ApiCallType.POST,
      headers: {'Authorization': 'Bearer YOUR_STRIPE_TEST_SECRET_KEY'},
      params: {
        'line_items[0][price]': lineItems0price,
        'line_items[0][quantity]': lineItems0quantity,
        'mode': "subscription",
        'success_url': successUrl,
        'Custumer Email': custumerEmail,
      },
      bodyType: BodyType.X_WWW_FORM_URL_ENCODED,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: true,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class RetrievePaymentIntentCall {
  Future<ApiCallResponse> call({String? idPaymentIntent = ''}) async {
    final baseUrl = StripeGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Retrieve PaymentIntent',
      apiUrl: '${baseUrl}/payment_intents${idPaymentIntent}',
      callType: ApiCallType.GET,
      headers: {'Authorization': 'Bearer YOUR_STRIPE_TEST_SECRET_KEY'},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ListCustumersCall {
  Future<ApiCallResponse> call({String? email = ''}) async {
    final baseUrl = StripeGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'List Custumers',
      apiUrl: '${baseUrl}/customers',
      callType: ApiCallType.GET,
      headers: {'Authorization': 'Bearer YOUR_STRIPE_TEST_SECRET_KEY'},
      params: {'email': email},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End Stripe Group Code

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DocumentReference) {
    return item.path;
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}
