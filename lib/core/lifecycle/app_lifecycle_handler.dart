import 'package:flutter/material.dart';
import 'package:flutter_drift_db/core/services/socket/provider.dart';
import 'package:flutter_drift_db/core/services/sync_service/provider/sync_service_provider.dart';
import 'package:flutter_drift_db/features/chat/screens/provider/provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppLifecycleHandler extends ConsumerStatefulWidget {
  final Widget child;

  const AppLifecycleHandler({super.key, required this.child});

  @override
  ConsumerState<AppLifecycleHandler> createState() =>
      _AppLifecycleHandlerState();
}

class _AppLifecycleHandlerState extends ConsumerState<AppLifecycleHandler>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    // Register socket connection callback exactly once during initialization
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(socketServiceProvider).onConnect(() {
        ref.read(syncServiceProvider).syncPendingMessages();
      });
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final socket = ref.read(chatProvider.notifier).socket;

    switch (state) {
      case AppLifecycleState.resumed:
        socket.handleAppResumed();
        ref.read(syncServiceProvider).syncPendingMessages();
        break;
      case AppLifecycleState.paused:
        socket.handleAppPaused();
        break;
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
