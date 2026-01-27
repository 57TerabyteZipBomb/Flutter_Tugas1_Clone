import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PaymentPage extends StatelessWidget {
  final String snapToken;

  const PaymentPage({super.key, required this.snapToken});

  @override
  Widget build(BuildContext context) {
    final isDemo = snapToken.startsWith('demo-token');
    
    late final WebViewController controller;
    
    if (!isDemo) {
      controller = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..loadRequest(
          Uri.parse("https://app.sandbox.midtrans.com/snap/v2/vtweb/$snapToken"),
        );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Pembayaran Midtrans", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: isDemo
          ? _buildDemoPaymentPage(context)
          : WebViewWidget(controller: controller),
    );
  }

  Widget _buildDemoPaymentPage(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.info,
                size: 80,
                color: Colors.orange,
              ),
              const SizedBox(height: 20),
              const Text(
                "Mode Demo",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Backend server tidak tersedia",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.blue),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "ℹ️ Untuk menggunakan payment gateway sebenarnya:",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "1. Pastikan backend server berjalan\n"
                      "2. Jalankan: php -S 0.0.0.0:8000\n"
                      "3. Di folder: backend-midtrans/",
                      style: TextStyle(fontSize: 11),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "Demo Token:",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      snapToken,
                      style: const TextStyle(
                        fontSize: 10,
                        fontFamily: 'monospace',
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text("Kembali"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
