import 'package:appgaba/core/config/general_bindings.dart';
import 'package:appgaba/core/config/routes.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';

// Importe o arquivo gerado pelo FlutterFire
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bueno Pro',
      initialRoute: '/',
      initialBinding: GeneralBindings(),
      getPages: Routes.routes,
    );
  }

}
