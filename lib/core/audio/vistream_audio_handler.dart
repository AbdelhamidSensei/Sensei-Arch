// ═══════════════════════════════════════════════════════════════════
// FILE:     vistream_audio_handler.dart
// LAYER:    core / audio
// PURPOSE:  Bridge between media_kit's Player and Android's MediaSession
//           so the lockscreen / notification shade shows playback controls.
//
// HOW IT WORKS:
//   audio_service runs a foreground MediaSessionService on Android. It
//   needs a BaseAudioHandler that:
//     - receives control callbacks (play/pause/seek/stop) from the OS
//       (notification buttons, BT headset, Assistant, lockscreen)
//     - publishes playback state + metadata back to the OS so it can
//       render the now-playing UI.
//
//   We don't own the Player directly here — the watch screen does. The
//   handler stores a reference and forwards events both ways.
// ═══════════════════════════════════════════════════════════════════

import 'package:audio_service/audio_service.dart';
import 'package:media_kit/media_kit.dart';

class VistreamAudioHandler extends BaseAudioHandler {
  Player? _player;
  final List<dynamic> _subs = [];

  /// Attach to a freshly created Player. Replaces any previous binding.
  void bind(Player player, MediaItem item) {
    _detach();
    _player = player;
    mediaItem.add(item);

    _subs
      ..add(player.stream.playing.listen(_onPlaying))
      ..add(player.stream.position.listen(_onPosition))
      ..add(player.stream.duration.listen(_onDuration))
      ..add(player.stream.completed.listen(_onCompleted))
      ..add(player.stream.buffering.listen(_onBuffering));
  }

  void _detach() {
    for (final s in _subs) {
      (s as dynamic).cancel();
    }
    _subs.clear();
    _player = null;
  }

  void _onPlaying(bool playing) {
    _push(playing: playing);
  }

  void _onPosition(Duration position) {
    _push(position: position);
  }

  void _onDuration(Duration duration) {
    final cur = mediaItem.value;
    if (cur != null) {
      mediaItem.add(cur.copyWith(duration: duration));
    }
  }

  void _onCompleted(bool done) {
    if (done) _push(playing: false, position: _player?.state.duration);
  }

  void _onBuffering(bool buffering) {
    _push(buffering: buffering);
  }

  void _push({bool? playing, Duration? position, bool? buffering}) {
    final p = _player;
    if (p == null) return;
    final isPlaying = playing ?? p.state.playing;
    final isBuffering = buffering ?? p.state.buffering;
    playbackState.add(PlaybackState(
      controls: [
        MediaControl.rewind,
        if (isPlaying) MediaControl.pause else MediaControl.play,
        MediaControl.fastForward,
        MediaControl.stop,
      ],
      systemActions: const {
        MediaAction.seek,
        MediaAction.seekForward,
        MediaAction.seekBackward,
      },
      androidCompactActionIndices: const [0, 1, 2],
      processingState: isBuffering
          ? AudioProcessingState.buffering
          : AudioProcessingState.ready,
      playing: isPlaying,
      updatePosition: position ?? p.state.position,
      bufferedPosition: p.state.buffer,
      speed: p.state.rate,
    ));
  }

  @override
  Future<void> play() async => _player?.play();

  @override
  Future<void> pause() async => _player?.pause();

  @override
  Future<void> seek(Duration position) async => _player?.seek(position);

  @override
  Future<void> stop() async {
    await _player?.pause();
    await super.stop();
  }

  @override
  Future<void> fastForward() async {
    final p = _player;
    if (p == null) return;
    final target = p.state.position + const Duration(seconds: 10);
    final dur = p.state.duration;
    await p.seek(target > dur ? dur : target);
  }

  @override
  Future<void> rewind() async {
    final p = _player;
    if (p == null) return;
    final target = p.state.position - const Duration(seconds: 10);
    await p.seek(target < Duration.zero ? Duration.zero : target);
  }
}
