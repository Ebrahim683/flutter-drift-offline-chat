import 'package:flutter/material.dart';
import 'package:flutter_drift_db/core/services/storage/provider/provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  void goNext() async {
    await Future.delayed(const Duration(milliseconds: 2000), () {
      if (mounted) {
        final localStorage = ref.read(localStorageProvider);
        final activeUserName = localStorage.getActiveUserName();

        if (activeUserName != null) {
          final token = localStorage.getToken(activeUserName);
          if (token != null) {
            // Already logged in - navigate to Chat List directly!
            context.pushReplacementNamed('/chat-list');
            return;
          }
        }

        // Not logged in - navigate to register
        context.pushReplacement('/register');
      }
    });
  }

  @override
  void initState() {
    super.initState();
    goNext();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Drift Flutter')),
      body: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [Center(child: CircularProgressIndicator())],
      ),
    );
  }
}
