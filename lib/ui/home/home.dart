import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zoompdf/ui/home/recent.dart';

import '../../controllers/pdf_controller.dart';
import '../pdf_view/pdf_page.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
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
    return DefaultTabController(
      length: 1,
      child: Scaffold(
        floatingActionButton: FloatingActionButton.extended(
            label: Text("Open new file"),
            onPressed: () async {
              final pickedFile = await FilePicker.platform
                  .pickFiles(allowedExtensions: ['pdf'], type: FileType.custom);

              if (pickedFile != null && pickedFile.files[0].path != null) {
                if (!mounted) return;
                PdfProvider().addRecentPdf(pickedFile.files[0].path!);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PdfViewPage(
                      path: pickedFile.files[0].path!,
                    ),
                  ),
                );
                return;
              }
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("file not picked.")),
                );
              }
            }),
        appBar: AppBar(
          title: Text('RECENT FILES'),
          centerTitle: true,
        ),
        body: Recent(),
      ),
    );
  }
}
