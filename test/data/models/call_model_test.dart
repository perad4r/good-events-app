import 'package:flutter_test/flutter_test.dart';
import 'package:sukientotapp/data/models/common/call_model.dart';

void main() {
  group('CallModel', () {
    test('parses typed audio call and nullable fields', () {
      final model = CallModel.fromJson({
        'id': '01K1ABCDEF1234567890ABCDEF',
        'thread_id': 123,
        'type': 'audio',
        'status': 'ringing',
        'initiator': {'id': 7, 'name': 'Caller', 'avatar': null},
        'invited_users': [
          {'id': 12, 'name': 'Invitee', 'avatar': null, 'status': 'pending'},
        ],
        'participants': [
          {'id': 7, 'name': 'Caller', 'joined_at': '2026-08-02T16:30:00+07:00'},
        ],
        'started_at': '2026-08-02T16:30:00+07:00',
        'ended_at': null,
        'expires_at': '2026-08-02T20:30:00+07:00',
      });

      expect(model.id, '01K1ABCDEF1234567890ABCDEF');
      expect(model.threadId, 123);
      expect(model.type, CallType.audio);
      expect(model.status, CallStatus.ringing);
      expect(model.initiator?.avatar, isNull);
      expect(model.invitedUsers.single.status, CallInviteStatus.pending);
      expect(model.endedAt, isNull);
    });

    test('unknown enum values do not crash parsing', () {
      final model = CallModel.fromJson({
        'id': '01K',
        'thread_id': '123',
        'type': 'screen_share',
        'status': 'paused',
      });

      expect(model.threadId, 123);
      expect(model.type, CallType.unknown);
      expect(model.status, CallStatus.unknown);
    });
  });

  group('CallEndReason', () {
    test('parses every backend value', () {
      expect(CallEndReason.parse('caller_cancelled'),
          CallEndReason.callerCancelled);
      expect(CallEndReason.parse('caller_disconnected'),
          CallEndReason.callerDisconnected);
      expect(CallEndReason.parse('timeout'), CallEndReason.timeout);
      expect(CallEndReason.parse('declined'), CallEndReason.declined);
      expect(CallEndReason.parse('completed'), CallEndReason.completed);
      expect(CallEndReason.parse('answered_elsewhere'),
          CallEndReason.answeredElsewhere);
    });

    test('null or empty means not ended, unknown values are tolerated', () {
      expect(CallEndReason.parse(null), isNull);
      expect(CallEndReason.parse(''), isNull);
      expect(CallEndReason.parse('something_new'), CallEndReason.unknown);
    });

    test('only unanswered endings count as missed for the invitee', () {
      expect(CallEndReason.callerCancelled.isMissedForInvitee, isTrue);
      expect(CallEndReason.callerDisconnected.isMissedForInvitee, isTrue);
      expect(CallEndReason.timeout.isMissedForInvitee, isTrue);
      expect(CallEndReason.declined.isMissedForInvitee, isFalse);
      expect(CallEndReason.completed.isMissedForInvitee, isFalse);
      expect(CallEndReason.unknown.isMissedForInvitee, isFalse);
    });

    test('CallModel reads end_reason and ring deadline', () {
      final model = CallModel.fromJson({
        'id': '01K',
        'thread_id': 1,
        'type': 'audio',
        'status': 'ended',
        'end_reason': 'caller_disconnected',
        'expires_at': '2026-12-22T15:00:45+07:00',
      });
      expect(model.endReason, CallEndReason.callerDisconnected);
      expect(model.expiresAt, isNotNull);
    });

    test('CallModel has no end_reason while the call is live', () {
      final model = CallModel.fromJson({
        'id': '01K',
        'thread_id': 1,
        'type': 'audio',
        'status': 'ringing',
        'end_reason': null,
      });
      expect(model.endReason, isNull);
    });
  });

  test('CallSession preserves backend Agora UID and credentials', () {
    final session = CallSession.fromJson({
      'call': {
        'id': '01K',
        'thread_id': 123,
        'type': 'audio',
        'status': 'active',
      },
      'credentials': {
        'app_id': 'app-id',
        'channel': 'call_01K',
        'uid': 7,
        'token': 'token',
        'expires_in': 3600,
        'expires_at': '2026-08-02T17:30:00+07:00',
      },
    });

    expect(session.credentials.uid, 7);
    expect(session.credentials.channel, 'call_01K');
  });
}
