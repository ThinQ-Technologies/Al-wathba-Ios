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

  final String _itemId;

  HorsePdfProvider(this._itemId) {
    pdfViewerController = PdfViewerController();
    _pdfUrl =
        'https://aws.radiusstables.com/Horse/hrpdf_horseprofile.php?ID=$_itemId';
  }

  void onDocumentLoaded(PdfDocumentLoadedDetails details) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_totalPages != details.document.pages.count) {
        _totalPages = details.document.pages.count;
        notifyListeners();
      }
    });
  }

  void onPageChanged(PdfPageChangedDetails details) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_currentPage != details.newPageNumber) {
        _currentPage = details.newPageNumber;
        notifyListeners();
      }
    });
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

  void reloadPdf() {
    // Add current timestamp to securely bypass rendering cache
    _pdfUrl =
        'https://aws.radiusstables.com/Horse/hrpdf_horseprofile.php?ID=$_itemId&t=${DateTime.now().millisecondsSinceEpoch}';
    notifyListeners();
  }

  Future<void> downloadPdf(BuildContext context) async {
    final uri = Uri.parse(_pdfUrl);

    // We bypass `canLaunchUrl` as it strictly requires `LSApplicationQueriesSchemes` on iOS
    // and `<queries>` on Android 11+ inside native manifest files.
    // Instead, we directly attempt to launch the built-in browser engine.
    final launched = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );

    if (!launched) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open download link')),
        );
      }
    }
  }

  @override
  void dispose() {
    pdfViewerController.dispose();
    super.dispose();
  }
}
