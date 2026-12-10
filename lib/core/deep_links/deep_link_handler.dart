import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Raw deep-link stream (String URIs) feeding [DeepLinkListener].
///
/// This is the single platform→feature seam for incoming links: `main.dart`
/// overrides it with `AppLinks().uriLinkStream`, and feature code attaches its
/// own routing by handling the raw URI inside [DeepLinkListener._handle]. In
/// this build no link shapes ship (multi-device partida invites were removed),
/// so the listener is inert; re-adding a feature means adding a branch here —
/// the wiring below stays.
final deepLinkStreamProvider = Provider<Stream<String>?>((ref) => null);

/// Routes an incoming link to whatever feature owns it.
///
/// Multi-device partida join links (`samay://join/<CODE>`, `/j/<CODE>`) and the
/// event/profile invite shapes belonged to removed features, so this build
/// accepts no link shape and every URI is ignored (never navigates, never
/// crashes). The listener still mounts so re-adding a handler is a single
/// branch — the stream is already wired in `main.dart`.
class DeepLinkListener extends ConsumerStatefulWidget {
  const DeepLinkListener({super.key});

  @override
  ConsumerState<DeepLinkListener> createState() => _DeepLinkListenerState();
}

class _DeepLinkListenerState extends ConsumerState<DeepLinkListener> {
  StreamSubscription<String>? _subscription;

  @override
  void initState() {
    super.initState();
    _resubscribe(ref.read(deepLinkStreamProvider));
  }

  void _resubscribe(Stream<String>? stream) {
    final previous = _subscription;
    _subscription = stream?.listen(_handle);
    if (previous != null) unawaited(previous.cancel());
  }

  void _handle(String raw) {
    // No link shapes ship in this build. Re-add a feature by switching on the
    // parsed URI here and navigating through `routerProvider`.
  }

  @override
  void dispose() {
    final subscription = _subscription;
    _subscription = null;
    if (subscription != null) unawaited(subscription.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
