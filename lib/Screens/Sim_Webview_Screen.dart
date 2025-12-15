import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class SimWebViewScreen extends StatefulWidget {
  const SimWebViewScreen({super.key});

  @override
  State<SimWebViewScreen> createState() => _SimWebViewScreenState();
}

class _SimWebViewScreenState extends State<SimWebViewScreen> {
  late final WebViewController controller;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) => setState(() => isLoading = true),
          onPageFinished: (_) => setState(() => isLoading = false),
        ),
      )
      ..loadRequest(Uri.parse("https://cnic.sims.pk/"));
  }

  Future<bool> _onWillPop() async {
    if (await controller.canGoBack()) {
      controller.goBack();
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        extendBodyBehindAppBar: true,

        // Transparent AppBar
        appBar: AppBar(
          backgroundColor: Colors.black.withOpacity(0.15),
          elevation: 0,
          centerTitle: true,

          // ⭐ Back arrow white
          iconTheme: const IconThemeData(color: Colors.white),

          title: const Text(
            "PTA SIM Checker",
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w700,
              fontSize: 21,
              color: Colors.white,
            ),
          ),

          actions: [
            IconButton(
              icon: const Icon(Icons.refresh, color: Colors.white),
              onPressed: () => controller.reload(),
            ),
          ],
        ),


        // Gradient Background
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF00C78C),
                Color(0xFF00784A),
                Color(0xFF004D2D),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),

          child: Stack(
            children: [
              // Glass Card WebView
              // Glass Card WebView
              Positioned.fill(
                top: 110,
                bottom: 90,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  margin: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(26),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.25),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.25),
                        blurRadius: 15,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(26),
                    child: WebViewWidget(controller: controller),
                  ),
                ),
              ),


              // Loading Overlay
              if (isLoading)
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.45),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 3,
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
