import 'package:ai_barcode_scanner/ai_barcode_scanner.dart';
import 'package:barcodereader/views/widgets/app_bar.dart';
import 'package:barcodereader/views/widgets/bottom50%25%20Area_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:barcodereader/data/controller/scanner_controller.dart';

class BarcodeScannerScreen extends StatelessWidget {

  ///find the scanner controller variable
  final ScannerController scannerController = Get.find<ScannerController>();

  BarcodeScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {

    ///adjust the screen height
    final screenHeight = MediaQuery.of(context).size.height;

    ///main root of app
    return Scaffold(

      ///app bar
      appBar: appBar(context),

      ///body of screen
      body: Column(
        children: [
          /// upper 50% area: Camera Scanner
          SizedBox(
            height: screenHeight * 0.5,
            child: Stack(
              alignment: Alignment.center,
              children: [
                /// 1:mobile scanner
                MobileScanner(
                  controller: scannerController.cameraController,
                  onDetect: scannerController.onDetect,
                ),
                /// 2:custom detect area in container
                Container(
                  width: 250,
                  height: 250,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.greenAccent, width: 3),
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),

                /// 3:flash screen
                Positioned(
                  top: 16,
                  right: 16,
                  child: Obx(() => IconButton(
                    iconSize: 32,
                    color: Colors.white,
                    icon: Icon(
                      scannerController.isTorchOn.value
                          ? Icons.flash_on
                          : Icons.flash_off,
                    ),
                    onPressed: () {
                      scannerController.toggleFlashlight();
                    },
                  )),
                ),
              ],
            ),
          ),

          /// bottom area 50% : List of Cards

          Expanded(
            child: ScreenBottomArea(),
          ),
        ],
      ),
    );
  }
}