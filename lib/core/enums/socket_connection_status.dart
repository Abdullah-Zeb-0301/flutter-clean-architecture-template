/// Represents the current state of the WebSocket connection
enum SocketConnectionStatus {
  /// Initial state, not yet connected
  disconnected,

  /// Attempting to establish connection
  connecting,

  /// Successfully connected and authenticated
  connected,

  /// Connection lost, attempting to reconnect
  reconnecting,

  /// All reconnection attempts failed
  failed;

  bool get isConnected => this == SocketConnectionStatus.connected;
  bool get isDisconnected => this == SocketConnectionStatus.disconnected;
  bool get isConnecting => this == SocketConnectionStatus.connecting;
  bool get isReconnecting => this == SocketConnectionStatus.reconnecting;
  bool get isFailed => this == SocketConnectionStatus.failed;
  bool get canSendMessages => this == SocketConnectionStatus.connected;
}
