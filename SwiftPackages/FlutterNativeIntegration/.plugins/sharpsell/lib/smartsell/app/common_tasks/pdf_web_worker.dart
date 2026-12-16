import 'package:sharpsell/smartsell/app/common_tasks/action_intent.dart';
import 'package:universal_html/html.dart';


class PdfWebWorker {
  static Worker pdfBuilderServiceWorker = Worker('pdf_builder_worker.js');

  static void listen() {
    PdfWebWorker.pdfBuilderServiceWorker.onMessage.listen((event) {
      if (event.data != null) {
        ActionIntent.downloadPdfForWeb(blob: event.data["blob"] as Blob, fileName: event.data["name"] as String,pdfHeight:(event.data['pdfHeight'] ?? 0) as double,pdfWidth:(event.data['pdfWidth'] ?? 0) as double, isOpenOnly: event.data['isOpenOnly'] as bool);
      }
    });
  }

  static void cancel() {
    PdfWebWorker.pdfBuilderServiceWorker.terminate();
  }
}
