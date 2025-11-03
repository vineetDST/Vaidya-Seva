import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

class WebViewContainer extends StatefulWidget {
  final String? Name;
  final String? weburl;

  const WebViewContainer({
    Key? key,
    required this.Name,
    required this.weburl,
  }) : super(key: key);

  @override
  createState() => _WebViewContainerState();
}

class _WebViewContainerState extends State<WebViewContainer> {
  late InAppWebViewController _webViewController;
  bool isLoading = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.Name ?? ""),
        centerTitle: true,
        actions: <Widget>[
          IconButton(
            icon: Image.asset('assets/ysr.png'),
            onPressed: () {},
          ),
        ],
      ),
      body: Stack(
        children: [
          InAppWebView(
            onWebViewCreated: (controller) {
              _webViewController = controller;
            },
            initialUrlRequest: URLRequest(
              url: widget.weburl?.isNotEmpty == true
                  ? WebUri(widget.weburl!)
                  : null,
            ),
            initialOptions: InAppWebViewGroupOptions(
              crossPlatform: InAppWebViewOptions(
                allowFileAccessFromFileURLs: true,
                allowUniversalAccessFromFileURLs: true,
                useOnDownloadStart: true,
                javaScriptCanOpenWindowsAutomatically: true,
                javaScriptEnabled: true,
                verticalScrollBarEnabled: true,
                useShouldOverrideUrlLoading: true,
              ),
            ),
            onLoadStart: (controller, url) {
              setState(() => isLoading = true);
            },
            onLoadStop: (controller, url) async {
              setState(() => isLoading = false);
            },
          ),

          // Loader overlay
          if (isLoading)
            Container(
              color: Colors.black.withOpacity(0.2),
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            ),
        ],
      ),
    );
  }
}
