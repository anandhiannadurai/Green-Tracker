import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/add_crop_screen.dart';
import 'screens/view_crops_screen.dart';
import 'screens/crop_suggestion_screen.dart';
import 'screens/guidance_module_screen.dart';
import 'screens/market_price_screen.dart';
import 'screens/fertilizer_tips_screen.dart';
import 'screens/feedback_screen.dart';
import 'screens/contact_us_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FarmTrackerApp());
}

class FarmTrackerApp extends StatelessWidget {
  const FarmTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Farm Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.white,
      ),
      // First screen → Login
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/home': (context) => const HomeScreen(),
        '/add_crop': (context) => const AddCropScreen(),
        '/view_crops': (context) => const ViewCropsScreen(),
        '/suggest_crop': (context) => const CropSuggestionScreen(),
        '/market_price': (context) => const MarketPriceScreen(),
        '/fertilizer_tips': (context) => const FertilizerTipsScreen(),
        '/feedback': (context) => const FeedbackScreen(),
        '/contact_us': (context) => const ContactUsScreen(),
      },
      // Special case for Guidance (needs cropName argument)
      onGenerateRoute: (settings) {
        if (settings.name == '/guidance') {
          final args = settings.arguments as Map<String, dynamic>? ?? {};
          final cropName = args['cropName'] ?? 'Unknown';
          return MaterialPageRoute(
            builder: (context) => GuidanceModuleScreen(cropName: cropName),
          );
        }
        return null;
      },
    );
  }
}
