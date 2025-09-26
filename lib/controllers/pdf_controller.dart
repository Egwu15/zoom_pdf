import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PdfProvider with ChangeNotifier {
  List<FileSystemEntity> allPdfFiles = [];
  List<String> recentPdfFiles = [];
  bool isLoadingAllFiles = false;
  bool isLoadingRecentFiles = false;

  Future<void> pickPdf(Directory directory) async {
    try {
      isLoadingAllFiles = true;
      notifyListeners();


    } catch (e) {
      debugPrint("Error fetching all PDF files: $e");
    } finally {
      isLoadingAllFiles = false;
      notifyListeners();
    }
  }

  Future<void> loadRecentPdfs() async {
    try {
      isLoadingRecentFiles = true;
      notifyListeners();

      final prefs = await SharedPreferences.getInstance();
      recentPdfFiles = prefs.getStringList('recent_pdfs') ?? [];
    } catch (e) {
      debugPrint("Error loading recent PDFs: $e");
    } finally {
      isLoadingRecentFiles = false;
      notifyListeners();
    }
  }

  // Add a file to recently opened
  Future<void> addRecentPdf(String path) async {
    if (!recentPdfFiles.contains(path)) {
      recentPdfFiles.insert(0, path);
      if (recentPdfFiles.length > 10) {
        recentPdfFiles = recentPdfFiles.sublist(0, 10); // Limit to 10 items
      }
      final prefs = await SharedPreferences.getInstance();
      prefs.setStringList('recent_pdfs', recentPdfFiles);
      notifyListeners();
    }
  }
}
