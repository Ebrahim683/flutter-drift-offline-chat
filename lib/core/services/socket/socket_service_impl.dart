import 'dart:async';

import 'package:flutter_drift_db/core/services/socket/socket_service.dart';
import 'package:flutter_drift_db/core/services/storage/local_storage_service.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

class SocketServiceImpl implements SocketService {
  final LocalStorageService localStorageService;
  io.Socket? _socket;

  Timer? _reconnectTimer;
  bool _shouldReconnect = true;
  String? _currentUserName;
  static const _reconnectDelay = Duration(seconds: 5);

  final StreamController<bool> _connectionStatusContriller =
      StreamController<bool>.broadcast();

  Function? _onConnectCallback;
  Function? _onReConnectCallback;

  SocketServiceImpl({required this.localStorageService}) {
    print('🛠️ SocketServiceImpl initialized');
  }

  Future<void> _initSocket(String name) async {
    final activeUserName = localStorageService.getActiveUserName() ?? name;
    print('🚀 Attempting to connect to socket for user: $activeUserName');

    try {
      final token = localStorageService.getToken(activeUserName);
      print('🔑 Retrieved token for $activeUserName: $token');
      if (token == null) {
        print(
          '⚠️ Warning: No token found in local storage for active user $activeUserName',
        );
      }

      if (_socket != null) {
        print('♻️ Disposing old socket instance');
        _socket?.dispose();
      }
      _clearSocket();

      _socket = io.io(
        'http://10.0.2.2:3000',
        io.OptionBuilder()
            .setTransports(['websocket'])
            .setAuth({'Authorization': 'Bearer $token'})
            .disableAutoConnect()
            .enableReconnection()
            .setReconnectionAttempts(3)
            .setReconnectionDelay(2000)
            .build(),
      );

      _socket?.onConnect((_) {
        print('✅ Socket connected! ID: ${_socket?.id}');
        _reconnectTimer?.cancel();
        _onConnectCallback?.call();
        _connectionStatusContriller.add(true);
      });

      _socket?.onReconnect((data) {
        _onReConnectCallback?.call();
        _connectionStatusContriller.add(true);
      });
      _socket?.onDisconnect((data) {
        print('⚠️ Socket disconnected: $data');
        _connectionStatusContriller.add(false);
        if (_shouldReconnect) _scheduleReconnect();
      });

      _socket?.onConnectError((data) {
        print('❌ Socket connection error: $data');
        _connectionStatusContriller.add(false);
        if (_shouldReconnect) _scheduleReconnect();
      });

      // _socket?.on('message_received', (data) {
      //   _onMessageReceivedCallback?.call(data);
      // });

      // _socket?.on('chat_list', (data) {
      //   _onChatListCallback?.call(data);
      // });

      _socket?.connect();
    } catch (e) {
      print('💥 Socket setup error: $e');
      if (_shouldReconnect) _scheduleReconnect();
    }
  }

  void _scheduleReconnect() {
    if (!_shouldReconnect || _currentUserName == null) return;
    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(_reconnectDelay, () async {
      if (!isConnected && _shouldReconnect) {
        await _initSocket(_currentUserName!);
      }
    });
  }

  void _clearSocket() {
    _socket?.clearListeners();
    _socket?.disconnect();
    _socket?.dispose();
    _socket = null;
  }

  @override
  Future<void> connect(String name) async {
    _shouldReconnect = true;
    _currentUserName = name;
    await _initSocket(name);
  }

  @override
  void onConnect(Function callBack) {
    _onConnectCallback = callBack;
    if (isConnected) {
      callBack();
    }
  }

  @override
  void onReConnected(Function callBack) {
    _onReConnectCallback = callBack;
  }

  @override
  void disconnect() {
    _clearSocket();
  }

  @override
  void joinRoom(String roomId) async {
    print('📤 Joining room: $roomId');
    _socket?.emit('join_room', {'roomId': roomId});
  }

  @override
  void sendMessage(Map<String, dynamic> data) async {
    print('📤 Sending message: $data');
    _socket?.emit('send_message', data);
  }

  @override
  void onMessageReceived(Function(dynamic data) callBack) {
    _socket?.on('message_received', (data) => callBack(data));
  }

  @override
  void requestForChatList() {
    _socket?.emit('get_chat_list', {});
  }

  @override
  void onChatList(Function(dynamic data) callBack) {
    print('sdfsdfsd');
    _socket?.on('chat_list', (data) {
      print(data);
      callBack(data);
    });
  }

  @override
  void handleAppResumed() {
    if (!isConnected && _shouldReconnect && _currentUserName != null) {
      print('📱 App resumed — reconnecting...');
      _initSocket(_currentUserName!);
    }
  }

  @override
  void handleAppPaused() {
    _reconnectTimer?.cancel();
    print('📱 App paused — reconnect timer cancelled');
  }

  @override
  bool get isConnected => _socket?.connected ?? false;

  @override
  Stream<bool> get connectionStatusStream => _connectionStatusContriller.stream;
}
