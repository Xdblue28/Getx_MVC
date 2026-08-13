import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:mvcgetx/core/network/initialBindings/initial_binding.dart';
import 'package:mvcgetx/modules/routes/app_route.dart';
import 'package:mvcgetx/modules/routes/name_route.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('auth_Box');
  final cartBox = await Hive.openBox('cart_Box');
  await cartBox.clear();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: NameRoute.initial,
      getPages: AppRoute.pages,
      initialBinding: InitialBinding(),
    );
  }
}

