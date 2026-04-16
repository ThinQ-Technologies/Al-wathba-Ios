import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:url_launcher/url_launcher.dart';

class HorsePdfProvider extends ChangeNotifier {
  late final PdfViewerController pdfViewerController;

  final GlobalKey<SfPdfViewerState> pdfViewerKey =
      GlobalKey<SfPdfViewerState>();

  late String _pdfUrl;
  String get pdfUrl => _pdfUrl;

  int _currentPage = 1;
  int get currentPage => _currentPage;

  int _totalPages = 1;
  int get totalPages => _totalPages;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  bool _hasLoadedOnce = false; // 🔥 prevent flicker

  final String _itemId;

  HorsePdfProvider(this._itemId) {
    pdfViewerController = PdfViewerController();
    _pdfUrl =
        'https://aws.radiusstables.com/Horse/hrpdf_horseprofile.php?ID=$_itemId';
  }

  /// ✅ DOCUMENT LOADED
  void onDocumentLoaded(PdfDocumentLoadedDetails details) {
    if (_hasLoadedOnce) return;

    _hasLoadedOnce = true;
    _isLoading = false;
    _totalPages = details.document.pages.count;

    notifyListeners();
  }

  /// ❌ FAILED
  void onDocumentLoadFailed(PdfDocumentLoadFailedDetails details) {
    if (_hasLoadedOnce) return;

    _isLoading = false;
    notifyListeners();
  }

  /// ✅ PAGE CHANGE (no loading impact)
  void onPageChanged(PdfPageChangedDetails details) {
    if (_currentPage != details.newPageNumber) {
      _currentPage = details.newPageNumber;
      notifyListeners();
    }
  }

  void zoomIn() {
    if (pdfViewerController.zoomLevel < 3.0) {
      pdfViewerController.zoomLevel += 0.2;
    }
  }

  void zoomOut() {
    if (pdfViewerController.zoomLevel > 1.0) {
      pdfViewerController.zoomLevel -= 0.2;
    }
  }

  /// 🔥 RELOAD FIXED
  void reloadPdf() {
    _isLoading = true;
    _hasLoadedOnce = false;

    notifyListeners();

    _pdfUrl =
        'https://aws.radiusstables.com/Horse/hrpdf_horseprofile.php?ID=$_itemId&t=${DateTime.now().millisecondsSinceEpoch}';
  }

  Future<void> downloadPdf(BuildContext context) async {
    final uri = Uri.parse(_pdfUrl);

    final launched = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );

    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open download link')),
      );
    }
  }

  @override
  void dispose() {
    pdfViewerController.dispose();
    super.dispose();
  }
}
