import 'dart:async';

import 'package:razorpay_flutter/razorpay_flutter.dart';

class RazorpayService {
  RazorpayService() {
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _onSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _onFailure);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _onExternalWallet);
  }

  final Razorpay _razorpay = Razorpay();
  Completer<PaymentSuccessResponse>? _payment;

  Future<PaymentSuccessResponse> openCheckout({
    required String keyId,
    required String orderId,
    required int amountInPaise,
    required String email,
    required String contact,
  }) {
    _payment = Completer<PaymentSuccessResponse>();
    _razorpay.open({
      'key': keyId,
      'order_id': orderId,
      'amount': amountInPaise,
      'name': 'ResumeLuca',
      'description': 'Premium subscription',
      'prefill': {'email': email, 'contact': contact},
    });
    return _payment!.future;
  }

  void _onSuccess(PaymentSuccessResponse response) {
    _payment?.complete(response);
  }

  void _onFailure(PaymentFailureResponse response) {
    _payment?.completeError(response.message ?? 'Payment failed.');
  }

  void _onExternalWallet(ExternalWalletResponse response) {}

  void dispose() => _razorpay.clear();
}
