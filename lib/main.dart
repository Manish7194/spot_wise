import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart'; // Import Supabase
import 'Screens/splash_screen.dart';
import 'Screens/auth_screen.dart';
import 'Screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url:
        'https://ryzmnucfftfvpdtufaqf.supabase.co', // Replace with actual Supabase project URL
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InJ5em1udWNmZnRmdnBkdHVmYXFmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDIyMTM2MTgsImV4cCI6MjA1Nzc4OTYxOH0.QYXm5WMm76H8SXudHP26tLgeaCR8IOpwQcsDh5bcl34', // Replace with your Supabase anon key
  );
  runApp(const ParkWiseApp());
}

class ParkWiseApp extends StatelessWidget {
  const ParkWiseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Parkwise',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
      routes: {
        '/auth': (context) => const AuthWrapper(),
        '/home': (context) => const HomeScreen(),
        '/auth_screen': (context) => const AuthScreen(),
      },
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AuthState>(
      stream: Supabase.instance.client.auth.onAuthStateChange,
      builder: (context, snapshot) {
        final session = Supabase.instance.client.auth.currentSession;
        if (session != null) {
          return const HomeScreen(); // User is logged in
        } else {
          return const AuthScreen(); // User is not logged in
        }
      },
    );
  }
}
