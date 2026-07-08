import 'package:barcodereader/utils/routes/page_routes.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import '../../views/screens/scanner_screen.dart';

 class Pages {

   static final routes = [
     GetPage(
       name: PageRoutes.scanner,
       page: () =>  BarcodeScannerScreen(),
     ),
   ];
 }
