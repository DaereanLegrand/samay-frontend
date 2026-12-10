import 'dart:typed_data';

import 'package:samay/core/utils/image_processor.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Supabase Storage: group covers and avatars.
///
/// Named `MediaService` to avoid a clash with the existing
/// `SecureStorageService`/`HiveService` in
/// `lib/core/services/storage_service.dart`.
class MediaService {
  final SupabaseClient client;

  MediaService({required this.client});

  GoTrueClient get auth => client.auth;

  /// Uploads a group cover into the `groups` bucket and returns its public
  /// URL.
  ///
  /// The payload is downscaled + JPEG-encoded client-side first: full-resolution
  /// camera photos become 1920px quality-80 JPEGs, slashing upload size. The
  /// stored object is always a JPEG, so the storage path uses the `.jpg`
  /// extension regardless of the source format.
  Future<String> uploadGroupCover(Uint8List bytes) async {
    final processed = await ImageProcessor.compressBytes(bytes);
    final path = 'group_covers/${DateTime.now().millisecondsSinceEpoch}.jpg';
    await client.storage.from('groups').uploadBinary(path, processed);
    return client.storage.from('groups').getPublicUrl(path);
  }

  /// Uploads the current user's avatar into the `avatars` bucket and returns
  /// its public URL.
  ///
  /// Mirrors [uploadGroupCover]: the payload is downscaled + JPEG-encoded
  /// client-side first ([ImageProcessor.compressBytes]), the stored object is
  /// always a JPEG, and the path is namespaced per user so one bucket serves
  /// every avatar (`<userId>/<timestamp>.jpg`). The path is relative to the
  /// bucket — no `avatars/` prefix — because the storage RLS INSERT policy
  /// requires the first path segment to equal `auth.jwt()->>'sub'`.
  Future<String> uploadUserAvatar(String userId, Uint8List bytes) async {
    final processed = await ImageProcessor.compressBytes(bytes);
    final path = '$userId/${DateTime.now().millisecondsSinceEpoch}.jpg';
    await client.storage.from('avatars').uploadBinary(path, processed);
    return client.storage.from('avatars').getPublicUrl(path);
  }
}
