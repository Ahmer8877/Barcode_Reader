import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../data/controller/scanner_controller.dart';
import 'ProductDetailCard.dart';

class ScreenBottomArea extends StatelessWidget {

  ///find the scanner controller variable
  final ScannerController scannerController = Get.find<ScannerController>();

   ScreenBottomArea({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
      width: double.infinity,
      color: Colors.white,
      child: Obx(() {

        ///Agar List empty NAHI hai (yani products scan ho chuke hain)
        if (scannerController.scannedBarcodesList.isNotEmpty) {
          // use ListView.builder (Loop)
          return ListView.builder(
            // Loop time ?
            itemCount: scannerController.scannedBarcodesList.length,
            itemBuilder: (context, index) {

              ///custom card(widget)
              return ProductDetailCard(
                barcode: scannerController.scannedBarcodesList[index],
              );
            },
          );
        }

        // if list empty to show this ui(sized box)
        else {
          return SizedBox(
            width: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.qr_code_scanner_rounded,
                  size: 70,
                  color: Colors.grey.shade400,
                ),
                const SizedBox(height: 16),
                const Text(
                  "Scanning for barcodes...",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Place the barcode inside the frame",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          );
        }
      }
      ),
    );
  }
}
