// Automatic FlutterFlow imports
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

// Set your widget name, define your parameter, and then add the
// boilerplate code using the green button on the right!

import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

class HtmlViewer extends StatefulWidget {
  const HtmlViewer({
    super.key,
    this.width,
    this.height,
    required this.htmlContent,
  });

  final double? width;
  final double? height;
  final String htmlContent;

  @override
  State<HtmlViewer> createState() => _HtmlViewerState();
}

class _HtmlViewerState extends State<HtmlViewer> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(child: HtmlWidget(widget.htmlContent));
  }
}
