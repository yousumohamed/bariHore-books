import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
// Import the new splash screen file
import 'package:bari_hore_app/features/auth/screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url:
        'https://ewtdxpiptrfwvbthbpym.supabase.co', // Make sure you have your keys here
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImV3dGR4cGlwdHJmd3ZidGhicHltIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTkyMzE3OTcsImV4cCI6MjA3NDgwNzc5N30.ARWv5m7BOsk0xAPufld6AujtNgHBIcJfgTqAaCRvHIQ', // Make sure you have your keys here
  );

  runApp(const MyApp());
}

final supabase = Supabase.instance.client;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bari Hore',
      theme: ThemeData(primarySwatch: Colors.blue),
      // Set the splash screen as the starting point of the app
      home: const SplashScreen(),
    );
  }
}
