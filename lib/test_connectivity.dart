import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

class TestConnectivity extends StatefulWidget {
  @override
  State<TestConnectivity> createState() => _TestConnectivityState();
}

class _TestConnectivityState extends State<TestConnectivity> {
  final Connectivity _connectivity = Connectivity();
  late Stream<List<ConnectivityResult>> _connectivityStream;

  @override
  void initState() {
    super.initState();
    _connectivityStream = _connectivity.onConnectivityChanged;

    // Initial check
    _connectivity.checkConnectivity().then((result) {
      print('🔍 Initial: $result');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<List<ConnectivityResult>>(
        stream: _connectivityStream,
        builder: (context, snapshot) {
          print('📡 Stream: ${snapshot.data}');

          if (snapshot.hasData) {
            final result = snapshot.data!;
            final isOnline = result.contains(ConnectivityResult.wifi) ||
                result.contains(ConnectivityResult.mobile);

            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Status: $result'),
                  Text('isOnline: $isOnline'),
                ],
              ),
            );
          }

          return const Center(child: Text('Loading...'));
        },
      ),
    );
  }
}