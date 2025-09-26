import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/pdf_controller.dart';

class AllFiles extends StatelessWidget {
  const AllFiles({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PdfProvider>(
      builder: (context, pdfProvider, child) {
        if (pdfProvider.isLoadingAllFiles) {
          return const Center(child: CircularProgressIndicator());
        }

        if (pdfProvider.allPdfFiles.isEmpty) {
          return const Center(child: Text("No PDF files found"));
        }

        return ListView.builder(
          itemCount: pdfProvider.allPdfFiles.length,
          itemBuilder: (context, index) {
            final file = pdfProvider.allPdfFiles[index];
            return ListTile(
              title: Text(file.path.split('/').last),
              onTap: () {
                pdfProvider.addRecentPdf(file.path);
                // Handle file opening logic
              },
            );
          },
        );
      },
    );
  }
}
