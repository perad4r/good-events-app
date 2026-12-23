import 'package:get_storage/get_storage.dart';
import 'package:sukientotapp/core/services/localstorage_service.dart';

/// Remembers calls the backend has already closed.
///
/// Push delivery is not ordered: a `call_ended` message can arrive before the
/// `incoming_call` it belongs to (and a phone that was offline can receive a
/// stale `incoming_call` long after the call finished). Without a record of
/// ended calls the late ring would show an incoming-call screen nobody can
/// answer. The record is persisted so it also works from the background FCM
/// isolate, which has no access to the main isolate's in-memory state.
class EndedCallRegistry {
  EndedCallRegistry._();

  static const Duration retention = Duration(minutes: 10);

  /// Android CallKit auto-dismisses an unanswered ring after this long.
  static const Duration maxRingDuration = Duration(seconds: 60);

  /// Never ring for less than this, so a skewed device clock cannot turn a
  /// valid call into an instant dismissal.
  static const Duration minRingDuration = Duration(seconds: 15);

  /// An `incoming_call` is only discarded as stale when its ring deadline
  /// passed by more than this. The backend already stops sending expired
  /// pushes, so this only needs to catch pushes delayed by an offline phone;
  /// the margin keeps a mildly wrong device clock from dropping real calls.
  static const Duration staleGrace = Duration(seconds: 60);

  static final Map<String, int> _memory = <String, int>{};

  static Future<void> markEnded(String callId) async {
    if (callId.isEmpty) return;
    final now = DateTime.now().millisecondsSinceEpoch;
    _memory[callId] = now;
    try {
      await GetStorage.init();
      final stored = _readStored();
      stored[callId] = now;
      _prune(stored, now);
      StorageService.writeMapData(
        key: LocalStorageKeys.endedCallIds,
        value: stored,
      );
    } catch (_) {
      // The in-memory record still protects the current isolate.
    }
  }

  static Future<bool> isEnded(String callId) async {
    if (callId.isEmpty) return false;
    final now = DateTime.now().millisecondsSinceEpoch;
    if (_isFresh(_memory[callId], now)) return true;
    try {
      await GetStorage.init();
      final endedAt = _readStored()[callId];
      if (_isFresh(endedAt, now)) {
        _memory[callId] = endedAt!;
        return true;
      }
    } catch (_) {
      return false;
    }
    return false;
  }

  /// True when an `incoming_call` payload's ring deadline is long gone.
  static bool isStaleIncoming(Map<String, dynamic> data, {DateTime? now}) {
    final expiresAt = _parseExpiry(data);
    if (expiresAt == null) return false;
    return (now ?? DateTime.now()).isAfter(expiresAt.add(staleGrace));
  }

  /// How long the native incoming-call UI should keep ringing.
  static Duration ringDuration(Map<String, dynamic> data, {DateTime? now}) {
    final expiresAt = _parseExpiry(data);
    if (expiresAt == null) return maxRingDuration;
    final remaining = expiresAt.difference(now ?? DateTime.now());
    if (remaining > maxRingDuration) return maxRingDuration;
    if (remaining < minRingDuration) return minRingDuration;
    return remaining;
  }

  static DateTime? _parseExpiry(Map<String, dynamic> data) {
    final raw = data['expires_at']?.toString();
    if (raw == null || raw.isEmpty) return null;
    return DateTime.tryParse(raw);
  }

  static bool _isFresh(int? endedAtMillis, int nowMillis) =>
      endedAtMillis != null &&
      nowMillis - endedAtMillis <= retention.inMilliseconds;

  static Map<String, int> _readStored() {
    final raw = StorageService.readMapData(key: LocalStorageKeys.endedCallIds);
    if (raw is! Map) return <String, int>{};
    final result = <String, int>{};
    raw.forEach((key, value) {
      final millis = value is int ? value : int.tryParse(value.toString());
      if (millis != null) result[key.toString()] = millis;
    });
    return result;
  }

  static void _prune(Map<String, int> entries, int nowMillis) {
    entries.removeWhere((_, endedAt) => !_isFresh(endedAt, nowMillis));
  }
}
