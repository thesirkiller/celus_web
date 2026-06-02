// Automatic FlutterFlow imports
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import '/custom_code/widgets/index.dart';
import '/flutter_flow/custom_functions.dart';

import 'dart:convert';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_quill/flutter_quill.dart';

class QuillEditorWidget extends StatefulWidget {
  const QuillEditorWidget({
    super.key,
    this.width,
    this.height,
    this.initialText,
    this.onContentChanged,
    required this.readOnly,
  });

  final double? width;
  final double? height;
  final String? initialText;
  final Future Function(dynamic value)? onContentChanged;
  final bool readOnly;

  @override
  State<QuillEditorWidget> createState() => _QuillEditorWidgetState();
}

class _QuillEditorWidgetState extends State<QuillEditorWidget> {
  late QuillController _controller;
  final FocusNode _editorFocusNode = FocusNode();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    final doc = (widget.initialText != null && widget.initialText!.isNotEmpty)
        ? _tryDecodeDelta(widget.initialText!)
        : Document();

    _controller = QuillController(
      document: doc,
      selection: const TextSelection.collapsed(offset: 0),
    );

    _controller.readOnly = widget.readOnly;

    _controller.addListener(() {
      final jsonContent = jsonEncode(_controller.document.toDelta().toJson());
      widget.onContentChanged?.call(jsonContent);
    });
  }

  @override
  void didUpdateWidget(covariant QuillEditorWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.readOnly != widget.readOnly) {
      _controller.readOnly = widget.readOnly;
      if (widget.readOnly) _editorFocusNode.unfocus();
    }

    if (oldWidget.initialText != widget.initialText &&
        widget.initialText != null) {
      final newDoc = _tryDecodeDelta(widget.initialText!);
      _controller.document = newDoc;
      _controller.updateSelection(
        const TextSelection.collapsed(offset: 0),
        ChangeSource.local,
      );
    }
  }

  Document _tryDecodeDelta(String jsonString) {
    try {
      final decoded = jsonDecode(jsonString);
      return Document.fromJson(decoded);
    } catch (_) {
      return Document()..insert(0, jsonString);
    }
  }

  Future<void> _insertImageByUrl() async {
    final url = await showDialog<String>(
      context: context,
      builder: (context) {
        final controller = TextEditingController();
        return AlertDialog(
          title: const Text('Imagem por URL'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(hintText: 'https://...'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, controller.text),
              child: const Text('Inserir'),
            ),
          ],
        );
      },
    );

    if (url == null || url.isEmpty) return;

    _controller.document.insert(
      _controller.selection.baseOffset,
      BlockEmbed.image(url),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _editorFocusNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: widget.width,
      child: Localizations(
        locale: const Locale('en'),
        delegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          FlutterQuillLocalizations.delegate,
        ],
        child: Column(
          children: [
            Visibility(
              visible: !widget.readOnly,
              child: QuillSimpleToolbar(
                controller: _controller,
                config: QuillSimpleToolbarConfig(
                  customButtons: [
                    QuillToolbarCustomButtonOptions(
                      icon: const Icon(Icons.image),
                      onPressed: _insertImageByUrl,
                    ),
                  ],
                  showClipboardPaste: false,
                  showColorButton: false,
                  showBackgroundColorButton: false,
                  showSearchButton: false,
                  showLink: false,
                  showClearFormat: false,
                  showRedo: false,
                  showFontFamily: false,
                  showLineHeightButton: false,
                  showHeaderStyle: false,
                  showAlignmentButtons: true,
                ),
              ),
            ),
            Expanded(
              child: QuillEditor(
                controller: _controller,
                focusNode: _editorFocusNode,
                scrollController: _scrollController,
                config: QuillEditorConfig(
                  padding: const EdgeInsets.all(16),
                  autoFocus: !widget.readOnly,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
