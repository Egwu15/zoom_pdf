import 'package:alh_pdf_view/alh_pdf_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:provider/provider.dart';

import '../../controllers/pdf_controller.dart';

class PdfViewPage extends StatefulWidget {
  const PdfViewPage({super.key, required this.path});
  final String path;
  @override
  State<PdfViewPage> createState() => _PdfViewPageState();
}

class _PdfViewPageState extends State<PdfViewPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      fetchData();
    });
  }

  Future<void> fetchData() async {
    final pdfProvider = context.read<PdfProvider>();
    pdfProvider.loadRecentPdfs();
  }

  @override
  Widget build(BuildContext context) {
    return AlhPdfView(
      filePath: widget.path,
      maxZoom: 30,
      defaultZoomFactor: 1.0,
    );
  }
}
