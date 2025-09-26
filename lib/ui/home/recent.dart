import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zoompdf/controllers/pdf_controller.dart';
import 'package:zoompdf/ui/pdf_view/pdf_page.dart';

class Recent extends StatefulWidget {
  const Recent({super.key});

  @override
  State<Recent> createState() => _RecentState();
}

class _RecentState extends State<Recent> {
  @override
  Widget build(BuildContext context) {
    return Consumer<PdfProvider>(builder: (context, pdfProvider, child) {
      if (pdfProvider.isLoadingRecentFiles) {
        return const Center(child: CircularProgressIndicator());
      }

      if (pdfProvider.recentPdfFiles.isEmpty) {
        return const Center(child: Text("No recently opened PDFs"));
      }

      return ListView.builder(
        itemCount: pdfProvider.recentPdfFiles.length,
        itemBuilder: (context, index) {
          final path = pdfProvider.recentPdfFiles[index];
          return ListTile(
            leading: Icon(Icons.document_scanner_outlined),
            title: Text(path.split('/').last),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PdfViewPage(
                    path: path,
                  ),
                ),
              );
            },
          );
        },
      );
    });
  }
}
