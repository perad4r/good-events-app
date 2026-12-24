import 'package:flutter_test/flutter_test.dart';
import 'package:sukientotapp/core/services/ended_call_registry.dart';

void main() {
  final deadline = DateTime.utc(2026, 12, 22, 8, 0, 45);

  Map<String, dynamic> payload([Object? expiresAt]) => <String, dynamic>{
    'type': 'incoming_call',
    'call_id': '01K',
    'expires_at': ?expiresAt,
  };

  group('EndedCallRegistry.isStaleIncoming', () {
    test('is not stale without expires_at', () {
      expect(EndedCallRegistry.isStaleIncoming(payload()), isFalse);
    });

    test('is not stale before or shortly after the ring deadline', () {
      final data = payload(deadline.toIso8601String());
      expect(
        EndedCallRegistry.isStaleIncoming(
          data,
          now: deadline.subtract(const Duration(seconds: 10)),
        ),
        isFalse,
      );
      expect(
        EndedCallRegistry.isStaleIncoming(
          data,
          now: deadline.add(const Duration(seconds: 30)),
        ),
        isFalse,
      );
    });

    test('is stale once the deadline passed beyond the grace period', () {
      final data = payload(deadline.toIso8601String());
      expect(
        EndedCallRegistry.isStaleIncoming(
          data,
          now: deadline.add(const Duration(seconds: 90)),
        ),
        isTrue,
      );
    });

    test('ignores an unparsable expires_at', () {
      expect(EndedCallRegistry.isStaleIncoming(payload('nope')), isFalse);
    });
  });

  group('EndedCallRegistry.ringDuration', () {
    test('defaults to the maximum without expires_at', () {
      expect(
        EndedCallRegistry.ringDuration(payload()),
        EndedCallRegistry.maxRingDuration,
      );
    });

    test('uses the time left until the ring deadline', () {
      final data = payload(deadline.toIso8601String());
      expect(
        EndedCallRegistry.ringDuration(
          data,
          now: deadline.subtract(const Duration(seconds: 40)),
        ),
        const Duration(seconds: 40),
      );
    });

    test('never rings longer than the maximum', () {
      final data = payload(deadline.toIso8601String());
      expect(
        EndedCallRegistry.ringDuration(
          data,
          now: deadline.subtract(const Duration(minutes: 10)),
        ),
        EndedCallRegistry.maxRingDuration,
      );
    });

    test('keeps a minimum so a skewed clock cannot dismiss instantly', () {
      final data = payload(deadline.toIso8601String());
      expect(
        EndedCallRegistry.ringDuration(
          data,
          now: deadline.add(const Duration(seconds: 20)),
        ),
        EndedCallRegistry.minRingDuration,
      );
    });
  });
}
