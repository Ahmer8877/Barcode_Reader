import 'package:ai_barcode_scanner/ai_barcode_scanner.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../views/widgets/ProductDetailCard.dart';

class ScannerController extends GetxController {
  final scannedBarcode = ''.obs;
  // Product milne par UI ko update karne ke liye

  final isProductFound = false.obs;  final isScanning = false.obs;

  // 1. Camera Controller yahan banayein aur GetX se control karein
  final MobileScannerController cameraController = MobileScannerController(
    detectionSpeed: DetectionSpeed.normal, // 'noDuplicates' ki bajaye 'normal' karein
    facing: CameraFacing.back,
  );

  Future<void> onDetect(BarcodeCapture capture) async {
    if (isScanning.value) return;

    try {
      final barcode = capture.barcodes.firstWhereOrNull(
            (e) => e.rawValue != null,
      );

      if (barcode != null) {
        isScanning.value = true;
        scannedBarcode.value = barcode.rawValue!;

        // 2. Scan hone ke foran baad camera pause kar dein
        cameraController.stop();

        Get.bottomSheet(
          enableDrag: false,
          ProductDetailCard(
            barcode: scannedBarcode.value,
            onClose: () {
              Get.back();
            },
          ),
          isScrollControlled: true,
          backgroundColor: Colors.white,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
        ).then((value) {
          // 3. Sheet band hone par reset aur camera ko dobara chalu (start) karein
          reset();
        });
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  void reset() {
    scannedBarcode.value = '';
    isScanning.value = false;
    // Camera ko resume karein taake naya scan ho sake
    cameraController.start();
  }
}