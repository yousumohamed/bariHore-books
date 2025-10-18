import 'package:flutter/material.dart';
import 'package:bari_hore_app/main.dart'; // We need this to access the supabase client

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // This method is called exactly once when the screen is first built.
    // We'll use it to check the user's login status.
    _redirect();
  }

  Future<void> _redirect() async {
    // This delay is just for show, so the user can see the splash screen.
    // In a real app, you might be loading data here.
    await Future.delayed(const Duration(seconds: 2));

    // Check if the user is logged in using Supabase
    final session = supabase.auth.currentSession;

    // The 'mounted' check is important. It ensures that we don't try to
    // navigate away if the user has already closed the splash screen.
    if (!mounted) return;

    if (session != null) {
      // If there is a session, navigate to the Home Screen
      // For now, we'll just navigate to a placeholder screen
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const PlaceholderScreen(title: 'Home')),
      );
    } else {
      // If there is no session, navigate to the Sign In Screen
      // For now, we'll navigate to a placeholder screen
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const PlaceholderScreen(title: 'Sign In')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // This is the UI of our splash screen
    return const Scaffold(
      backgroundColor: Color(0xFF424242), // A dark grey color like the mockup
      body: Center(
        // For now, we use a Text widget for the logo.
        // We will replace this with the actual logo image later.
        child: Text(
          'Bari Hore',
          style: TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

// A temporary placeholder widget to navigate to.
// We will replace this with our actual Sign In and Home screens later.
class PlaceholderScreen extends StatelessWidget {
  final String title;
  const PlaceholderScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text('$title Screen')),
    );
  }
}