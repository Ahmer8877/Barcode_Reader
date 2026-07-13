import 'package:ai_barcode_scanner/ai_barcode_scanner.dart';
import 'package:get/get.dart';

class ScannerController extends GetxController {
  /// 1. list for products
  final scannedBarcodesList = <String>[].obs;

  ///torch on or off
  final isTorchOn = false.obs;

  ///mobile scanner controller
  final MobileScannerController cameraController = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
    facing: CameraFacing.back,
  );

  ///toggleFlashlight function
  void toggleFlashlight() {
    cameraController.toggleTorch();
    isTorchOn.value = !isTorchOn.value;
  }

  ///on detect function for scanner
  void onDetect(BarcodeCapture capture) {
    try {
      final barcode = capture.barcodes.firstWhereOrNull(
            (e) => e.rawValue != null,
      );

      if (barcode != null) {
        String newCode = barcode.rawValue!;

        // 2. Logic: Check karein ke yeh product pehle se list mein mojood toh nahi hai
        // Agar nahi hai, toh isay list ke shuru (index 0) mein add kar dein
        if (!scannedBarcodesList.contains(newCode)) {
          scannedBarcodesList.insert(0, newCode);
        }
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }
}