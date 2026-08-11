import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/services/network_service.dart';
import 'screens/auth/onboarding_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // TODO: Initialize Firebase and AdMob here
  
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NetworkService()),
      ],
      child: const SnapFitApp(),
    ),
  );
}

class SnapFitApp extends StatelessWidget {
  const SnapFitApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SnapFit',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF10B981), // Emerald Green
        scaffoldBackgroundColor: const Color(0xFF0F172A), // Slate 900
        fontFamily: 'Inter',
        useMaterial3: true,
      ),
      builder: (context, child) {
        // Enforce mandatory internet connection across the entire app
        return Consumer<NetworkService>(
          builder: (context, network, _) {
            return Stack(
              children: [
                if (child != null) child,
                if (!network.hasConnection)
                  Container(
                    color: Colors.black.withOpacity(0.9),
                    child: const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.wifi_off_rounded, color: Colors.white, size: 64),
                          SizedBox(height: 16),
                          Text(
                            'İnternet Bağlantısı Bekleniyor',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              decoration: TextDecoration.none,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'SnapFit bulut tabanlı bir uygulamadır.\nLütfen bağlantınızı kontrol edin.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 14,
                              decoration: TextDecoration.none,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            );
          },
        );
      },
      home: const OnboardingScreen(),
    );
  }
}

