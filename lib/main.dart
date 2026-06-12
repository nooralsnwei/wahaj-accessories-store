import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'pages/main_navigation.dart';
import 'providers/cart_provider.dart';
import 'providers/favorite_provider.dart';

void main() async {
  // هذا السطر ضروري جداً لربط الفايربيس
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    // إذا ظهر خطأ هنا، تأكدي من إعدادات الفايربيس في منصة Firebase Console
    options: const FirebaseOptions(
      apiKey: "YOUR_API_KEY", // استبدليها بمفتاحك
      appId: "YOUR_APP_ID",
      messagingSenderId: "YOUR_SENDER_ID",
      projectId: "wahaj-accessories-store",
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: MainNavigation(),
      ),
    );
  }
}
