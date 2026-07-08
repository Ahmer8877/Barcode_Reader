import 'package:barcodereader/utils/routes/page_routes.dart';
import 'package:barcodereader/utils/routes/pages.dart';
import 'package:barcodereader/utils/services/scanner_binding/s_binding.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const Scanner());
}

class Scanner extends StatelessWidget {
  const Scanner({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: ScannerBinding(),
      initialRoute: PageRoutes.scanner,
      getPages: Pages.routes,
    );
  }
}
