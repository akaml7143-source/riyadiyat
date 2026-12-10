import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  runApp(const RiyadiyatApp());
}

class RiyadiyatApp extends StatelessWidget {
  const RiyadiyatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'riyadiyat',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0B8A73),
        ),
        useMaterial3: true,
      ),
      home: const RiyadiyatHome(),
    );
  }
}

class RiyadiyatHome extends StatefulWidget {
  const RiyadiyatHome({super.key});

  @override
  State<RiyadiyatHome> createState() => _RiyadiyatHomeState();
}

class _RiyadiyatHomeState extends State<RiyadiyatHome> {
  late final WebViewController controller;
  bool loading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFFF2F9F5))
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) {
            if (mounted) setState(() => loading = false);
          },
          onWebResourceError: (e) {
            if (mounted && e.isForMainFrame == true) {
              setState(() {
                loading = false;
                error = 'تعذّر فتح صفحة التعلّم. أعد تشغيل التطبيق.';
              });
            }
          },
        ),
      )
      ..loadFlutterAsset('assets/table.html');
  }

  void retry() {
    setState(() {
      error = null;
      loading = true;
    });
    controller.loadFlutterAsset('assets/table.html');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            if (error == null) WebViewWidget(controller: controller),
            if (loading)
              const Center(
                child: CircularProgressIndicator(
                  color: Color(0xFF0B8A73),
                ),
              ),
            if (error != null)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.error_outline, size: 48),
                      const SizedBox(height: 12),
                      Text(error!, textAlign: TextAlign.center),
                      const SizedBox(height: 16),
                      FilledButton(
                        onPressed: retry,
                        child: const Text('إعادة المحاولة'),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
