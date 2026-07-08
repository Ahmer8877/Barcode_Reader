import 'package:ai_barcode_scanner/ai_barcode_scanner.dart';
import 'package:barcodereader/data/controller/scanner_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widgets/ProductDetailCard.dart';

class BarcodeScannerScreen extends StatelessWidget {

  ///scanner controller inject with binding
  final ScannerController scannerController = Get.find<ScannerController>();

  BarcodeScannerScreen({super.key});

   @override
  Widget build(BuildContext context) {

     ///main root of screen
    return Scaffold(
      ///app bar
      appBar: AppBar(
        title: const Text('Scan Product'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      ///main body of screen
      body:
      Obx(() => Stack(
        children: [
          // Background: Live Camera Scanner
          AiBarcodeScanner(
            onDetect: scannerController.onDetect,
            controller: scannerController.cameraController
          ),

          // Foreground: Agar product mil jaye toh Card show karein
          if (scannerController.isProductFound.value)
            Positioned(
              bottom: 20,
              left: 20,
              right: 20,
              // Niche diya gaya separate widget yahan call kiya hai
              child: ProductDetailCard(
                barcode: scannerController.scannedBarcode.value,
                onClose: () {
                  // Close button dabane par card hide ho jayega
                  scannerController.reset();
                },
              ),
            )
          else
          // Agar scan nahi hua toh simple instructions show karein
            const Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: Center(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Text(
                      "Scanning for barcodes...",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),
              ),
            ),
        ],
      )
          ),
    );
  }
}