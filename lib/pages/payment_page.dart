import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PaymentPage extends StatelessWidget {
  final String snapToken;

  const PaymentPage({super.key, required this.snapToken});

  @override
  Widget build(BuildContext context) {
    final controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(
        Uri.parse("https://app.sandbox.midtrans.com/snap/v2/vtweb/$snapToken"),
      );

    return Scaffold(
      appBar: AppBar(title: const Text("Pembayaran Midtrans")),
      body: WebViewWidget(controller: controller),
    );
  }
}
