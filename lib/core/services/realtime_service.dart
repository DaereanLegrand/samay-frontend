import 'package:samay/core/errors/app_error.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Supabase Realtime: channel lifecycle and Postgres-change subscriptions.
///
/// Full lifecycle handling (reconnect/backoff) lives in
/// [RealtimeStatusNotifier] (lib/core/providers/realtime_provider.dart).
class RealtimeService {
  final SupabaseClient client;

  RealtimeService({required this.client});

  GoTrueClient get auth => client.auth;

  /// Subscribes to Postgres changes on [table] (schema `public`) over the
  /// channel [channelName], forwarding each `newRecord` to [callback].
  ///
  /// [onStatus] receives the channel subscription lifecycle: `subscribed`
  /// when the join is acknowledged, `channelError`/`timedOut` when the
  /// subscription fails (RLS denial, server decline, join timeout), `closed`
  /// when the socket closed. This is the seam the realtime provider
  /// uses to drive connection state + reconnect backoff.
  ///
  /// [filter] narrows which rows are delivered (postgres_changes column
  /// filter — e.g. the inbox's `sender_id <> me`). RLS still gates what the
  /// caller may receive.
  ///
  /// Returns the channel — the caller owns the unsubscribe handle.
  RealtimeChannel subscribeToChannel(
    String channelName,
    PostgresChangeEvent event,
    String table,
    void Function(Map<String, dynamic>) callback, {
    void Function(RealtimeSubscribeStatus status, Object? error)? onStatus,
    PostgresChangeFilter? filter,
  }) {
    final channel = client.channel(channelName);
    channel.onPostgresChanges(
      event: event,
      schema: 'public',
      table: table,
      filter: filter,
      callback: (payload) => callback(payload.newRecord),
    );
    if (onStatus != null) {
      channel.subscribe(onStatus);
    } else {
      channel.subscribe();
    }
    return channel;
  }

  /// Returns the live channel so callers can unsubscribe on dispose
  /// (the notification center keeps its screen-level subscription dispose-safe).
  Future<RealtimeChannel> subscribeToNotifications(
    void Function(Map<String, dynamic>) onInsert,
  ) async {
    final user = auth.currentUser;
    if (user == null) throw const UnauthorizedError();
    return subscribeToChannel(
      'notifications:${user.id}',
      PostgresChangeEvent.insert,
      'notifications',
      onInsert,
    );
  }

  /// Group memberships involving the current user — any insert/update/delete.
  ///
  /// postgres_changes cannot OR two columns, so the whole `group_members`
  /// stream is subscribed and [onChange] fires only when the row belongs to
  /// the current user (member rows carry `user_id`). The consumer invalidates
  /// the invites/my-groups providers — the remote-side fix for group
  /// invitations only appearing after an app restart. Requires
  /// the table in `supabase_realtime` + REPLICA IDENTITY FULL for full-row
  /// DELETE payloads.
  Future<RealtimeChannel> subscribeToGroupMemberships(
    void Function(Map<String, dynamic>) onChange,
  ) async {
    final user = auth.currentUser;
    if (user == null) throw const UnauthorizedError();
    return subscribeToChannel(
      'group-members:${user.id}',
      PostgresChangeEvent.all,
      'group_members',
      (row) {
        if (row['user_id'] == user.id) {
          onChange(row);
        }
      },
    );
  }

  /// Friendships involving the current user — any insert/update/delete.
  ///
  /// postgres_changes cannot OR two columns, so the whole `friendships`
  /// stream is subscribed and [onChange] fires only when the row touches
  /// the current user (requester OR addressee). The consumer invalidates
  /// the friends/requests providers — the remote-side fix for the stale
  /// friends list.
  Future<RealtimeChannel> subscribeToFriendships(
    void Function(Map<String, dynamic>) onChange,
  ) async {
    final user = auth.currentUser;
    if (user == null) throw const UnauthorizedError();
    return subscribeToChannel(
      'friendships:${user.id}',
      PostgresChangeEvent.all,
      'friendships',
      (row) {
        if (row['requester_id'] == user.id ||
            row['addressee_id'] == user.id) {
          onChange(row);
        }
      },
    );
  }
}
