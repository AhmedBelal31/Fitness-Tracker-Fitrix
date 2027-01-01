class CancelSignal {
  bool _isCancelled = false;
  final List<void Function(String reason)> _listeners = [];

  bool get isCancelled => _isCancelled;

  void addListener(void Function(String reason) listener) {
    if (_isCancelled) {
      listener('Cancelled');
      return;
    }
    _listeners.add(listener);
  }

  void cancel([String reason = 'Cancelled']) {
    if (_isCancelled) return;
    _isCancelled = true;
    final snapshot = List<void Function(String reason)>.from(_listeners);
    _listeners.clear();
    for (final listener in snapshot) {
      listener(reason);
    }
  }
}
