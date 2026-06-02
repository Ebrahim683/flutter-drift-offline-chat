abstract class SocketService {
  Future<void> connect(String name);
  void onConnect(Function callBack);
  void onReConnected(Function callBack);
  void joinRoom(String roomId);
  void sendMessage(Map<String, dynamic> data);
  void onMessageReceived(Function(dynamic data) callBack);
  void requestForChatList();
  void onChatList(Function(dynamic data) callBack);
  void disconnect();
  void handleAppResumed();
  void handleAppPaused();
  bool get isConnected;
  Stream<bool> get connectionStatusStream;
}
