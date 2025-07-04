import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class QueueWebViewScreen extends StatelessWidget {
  final String url;

  const QueueWebViewScreen({
    super.key,
    required this.url,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.close),
        ),
      ),
      body: WebView(
        initialUrl: url,
        javascriptMode: JavascriptMode.unrestricted,
      ),
    );
  }
}
