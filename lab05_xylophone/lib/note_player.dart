import 'dart:async';

import 'package:audioplayers/audioplayers.dart';

class NotePlayer {
  final Map<int, Future<AudioPool>> _pools = {};

  NotePlayer() {
    for (var index = 0; index < 7; index++) {
      // Handle preloading errors here. play() can retry the affected note.
      unawaited(_poolFor(index).then<void>((_) {}, onError: (Object _) {}));
    }
  }

  Future<AudioPool> _poolFor(int index) {
    return _pools.putIfAbsent(index, () async {
      try {
        return await AudioPool.create(
          source: AssetSource('note${index + 1}.wav'),
          minPlayers: 1,
          maxPlayers: 2,
        );
      } catch (_) {
        _pools.remove(index);
        rethrow;
      }
    });
  }

  Future<void> play(int index) async {
    final pool = await _poolFor(index);
    await pool.start();
  }

  Future<void> dispose() async {
    final pools = _pools.values.toList();
    for (final pending in pools) {
      try {
        final pool = await pending;
        await pool.dispose();
      } catch (_) {
        // A failed preload has no pool to release.
      }
    }
  }
}
