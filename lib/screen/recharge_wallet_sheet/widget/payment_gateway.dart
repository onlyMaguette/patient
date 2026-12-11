import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:flutterwave_standard/flutterwave.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/user/registration.dart';
import 'package:patient_flutter/services/api_service.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:paypal_payment/paypal_payment.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:uuid/uuid.dart';

String email = 'test@gmail.com';
String address = 'Test Location';
String pinCode = '395005';
String city = 'TESTING';
String countryCode = 'IN';
String state = 'Gujarat';

class StripePayment {
  Future<void> makePayment(
      {required String amount,
      required String authKey,
      RegistrationData? user,
      required String currency,
      required Function(String error) onError,
      required Function(Map value) onSuccess}) async {
    Map<String, dynamic> paymentIntent;
    try {
      paymentIntent = await ApiService.instance.createPaymentIntent(
          amount: amount, currency: currency, authKey: authKey);

      try {
        await Stripe.instance
            .initPaymentSheet(
          paymentSheetParameters: SetupPaymentSheetParameters(
            customFlow: false,
            merchantDisplayName: user?.fullname ?? S.current.unKnown,
            paymentIntentClientSecret: paymentIntent['client_secret'],
            setupIntentClientSecret: paymentIntent['client_secret'],
            customerId: paymentIntent['customer'],
            customerEphemeralKeySecret: paymentIntent['ephemeralKey'],
            style: ThemeMode.dark,
          ),
        )
            .then((value) async {
          await Stripe.instance.presentPaymentSheet().then((value) {
            onSuccess(paymentIntent);
          }).onError((error, stackTrace) {
            onError('Payment Failed');
          }).catchError((e) {
            onError('Payment Failed');
          });
        }).onError((error, stackTrace) {});
      } catch (e) {
        log(e.toString());
      }
    } catch (err) {
      throw Exception(err);
    }
  }
}

class RazorPayPayment {
  void makePayment({
    required String amount,
    required String authKey,
    required String currency,
    RegistrationData? user,
    required Function(PaymentFailureResponse response)
        handlePaymentErrorResponse,
    required Function(PaymentSuccessResponse response)
        handlePaymentSuccessResponse,
    required Function(ExternalWalletResponse response)
        handleExternalWalletSelected,
  }) {
    Razorpay razorpay = Razorpay();
    var options = {
      'key': authKey,
      'amount': calculateAmount(amount),
      'currency': currency,
      'name': S.current.doctorIo,
      'description': 'Add Coin to wallet',
      'retry': {'enabled': true, 'max_count': 1},
      'send_sms_hash': true,
      'prefill': {'contact': user?.identity ?? '', 'email': email},
      'external': {
        'wallets': [
          'paytm',
        ]
      }
    };

    razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, handlePaymentErrorResponse);
    razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, handlePaymentSuccessResponse);
    razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, handleExternalWalletSelected);
    razorpay.open(options);
  }
}

calculateAmount(String amount) {
  final calculateAmount = (int.parse(amount)) * 100;
  return calculateAmount.toString();
}

/// Paiement Paystack.
/// Le plugin « flutter_paystack » (abandonné, incompatible avec Flutter 3.44) est
/// remplacé par la page de paiement officielle Paystack (authorization_url)
/// ouverte dans une WebView (flutter_inappwebview, déjà utilisé par l'application).
class PaystackPayment {
  static const String _callbackUrl = 'https://paystack-callback.local/done';
  static const String _closeUrl = 'https://standard.paystack.co/close';

  void makePayment(
      {required String amount,
      RegistrationData? user,
      required String publicKey,
      required String currency,
      required String authKey,
      required Function(String response) onSuccess}) async {
    final PaystackResponse? initialization;
    try {
      initialization = await _getAccessCodeFrmInitialization(
          authKey: authKey, amount: amount, currency: currency);
    } catch (e) {
      log(e.toString());
      onSuccess(jsonEncode({'status': false}));
      return;
    }
    final String? authorizationUrl = initialization?.data?.authorizationUrl;
    final String? reference = initialization?.data?.reference;
    if (initialization?.status != true ||
        authorizationUrl == null ||
        reference == null) {
      onSuccess(jsonEncode({'status': false}));
      return;
    }

    final bool? completed = await Get.to<bool>(
      () => _PaystackCheckoutPage(
        authorizationUrl: authorizationUrl,
        callbackUrl: _callbackUrl,
        closeUrl: _closeUrl,
      ),
    );
    if (completed != true) {
      onSuccess(jsonEncode({'status': false}));
      return;
    }

    final http.Response verify = await http.get(
      Uri.parse('https://api.paystack.co/transaction/verify/$reference'),
      headers: {'Authorization': 'Bearer $authKey'},
    );
    try {
      final Map<String, dynamic> body = jsonDecode(verify.body);
      if (body['status'] == true && body['data']?['status'] == 'success') {
        onSuccess(verify.body);
        return;
      }
    } catch (e) {
      log(e.toString());
    }
    onSuccess(jsonEncode({'status': false}));
  }

  Future<PaystackResponse?> _getAccessCodeFrmInitialization(
      {required String authKey,
      required String amount,
      required String currency}) async {
    http.Response response = await http.post(
      Uri.parse('https://api.paystack.co/transaction/initialize'),
      headers: {'Authorization': 'Bearer $authKey'},
      body: {
        "email": email,
        // Paystack attend le montant dans la plus petite unité (kobo, pesewas…)
        "amount": calculateAmount(amount),
        if (currency.isNotEmpty) "currency": currency,
        "callback_url": _callbackUrl,
      },
    );
    return PaystackResponse.fromJson(jsonDecode(response.body));
  }
}

class _PaystackCheckoutPage extends StatelessWidget {
  final String authorizationUrl;
  final String callbackUrl;
  final String closeUrl;

  const _PaystackCheckoutPage({
    required this.authorizationUrl,
    required this.callbackUrl,
    required this.closeUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorRes.white,
      appBar: AppBar(
        backgroundColor: ColorRes.white,
        surfaceTintColor: ColorRes.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: ColorRes.ink),
          onPressed: () => Get.back(result: false),
        ),
        title: Text(
          'Paystack',
          style: MyTextStyle.montserratBold(size: 17, color: ColorRes.ink),
        ),
      ),
      body: SafeArea(
        top: false,
        child: InAppWebView(
          initialUrlRequest: URLRequest(url: WebUri(authorizationUrl)),
          initialSettings: InAppWebViewSettings(
            useShouldOverrideUrlLoading: true,
            javaScriptEnabled: true,
          ),
          shouldOverrideUrlLoading: (controller, navigationAction) async {
            final String url = navigationAction.request.url.toString();
            if (url.startsWith(callbackUrl)) {
              Get.back(result: true);
              return NavigationActionPolicy.CANCEL;
            }
            if (url.startsWith(closeUrl)) {
              Get.back(result: false);
              return NavigationActionPolicy.CANCEL;
            }
            return NavigationActionPolicy.ALLOW;
          },
        ),
      ),
    );
  }
}

class PaypalPayment {
  void makePayment({
    RegistrationData? user,
    required String clientId,
    required String authKey,
    required String amount,
    required String currency,
    required Function(Map param) onSuccess,
    required Function(dynamic error) onError,
    required Function(dynamic param) onCancel,
  }) {
    Get.to(
      () => PaypalOrderPayment(
        sandboxMode: true,
        clientId: clientId,
        secretKey: authKey,
        currencyCode: currency,
        amount: amount,
        onSuccess: onSuccess,
        onError: onError,
        onCancel: onCancel,
      ),
    );
  }
}

class FlutterwavePayment {
  void makePayment({
    RegistrationData? user,
    required String amount,
    required String publishKey,
    required String currency,
    required Function(ChargeResponse param) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    final Customer customer = Customer(
        email: email,
        name: user?.fullname ?? S.current.unKnown,
        phoneNumber: user?.identity ?? '');

    final Flutterwave flutterwave = Flutterwave(
      publicKey: publishKey,
      currency: currency,
      redirectUrl: 'https://facebook.com',
      txRef: const Uuid().v1(),
      amount: amount,
      customer: customer,
      paymentOptions: "card, payattitude, barter, bank transfer, ussd",
      customization: Customization(title: "Wallet Payment"),
      isTestMode: true,
    );
    flutterwave.charge(Get.context!).then((value) {
      if (value.success == true) {
        onSuccess(value);
      } else {
        onError(S.current.paymentFailed);
      }
    }).onError((error, stackTrace) {
      onError(S.current.paymentFailed);
    });
  }
}

class PaystackResponse {
  PaystackResponse({
    bool? status,
    String? message,
    Data? data,
  }) {
    _status = status;
    _message = message;
    _data = data;
  }

  PaystackResponse.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  bool? _status;
  String? _message;
  Data? _data;

  PaystackResponse copyWith({
    bool? status,
    String? message,
    Data? data,
  }) =>
      PaystackResponse(
        status: status ?? _status,
        message: message ?? _message,
        data: data ?? _data,
      );

  bool? get status => _status;

  String? get message => _message;

  Data? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['message'] = _message;
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    return map;
  }
}

class Data {
  Data({
    String? authorizationUrl,
    String? accessCode,
    String? reference,
  }) {
    _authorizationUrl = authorizationUrl;
    _accessCode = accessCode;
    _reference = reference;
  }

  Data.fromJson(dynamic json) {
    _authorizationUrl = json['authorization_url'];
    _accessCode = json['access_code'];
    _reference = json['reference'];
  }

  String? _authorizationUrl;
  String? _accessCode;
  String? _reference;

  Data copyWith({
    String? authorizationUrl,
    String? accessCode,
    String? reference,
  }) =>
      Data(
        authorizationUrl: authorizationUrl ?? _authorizationUrl,
        accessCode: accessCode ?? _accessCode,
        reference: reference ?? _reference,
      );

  String? get authorizationUrl => _authorizationUrl;

  String? get accessCode => _accessCode;

  String? get reference => _reference;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['authorization_url'] = _authorizationUrl;
    map['access_code'] = _accessCode;
    map['reference'] = _reference;
    return map;
  }
}
