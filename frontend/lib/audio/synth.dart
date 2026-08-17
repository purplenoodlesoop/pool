import "dart:js_interop";
import "dart:math" as math;
import "dart:typed_data" show Float32List;

import "package:pool_app/gen/pool/v1/common.pb.dart" as pb;
import "package:web/web.dart" as web;

/// Procedural sound.
///
/// Every collision the simulator reports carries the energy it dissipated, so
/// the click is synthesised from the shot itself rather than picked from a
/// handful of recorded samples. A soft roll into a ball and a full-blooded
/// break are then genuinely different sounds instead of the same file at two
/// volumes, and the build ships no audio assets at all.
///
/// The audio context is a real resource with a lifetime, so it is held — but
/// it is held once, as a final field. Browsers refuse to start audio outside a
/// gesture, which is why construction is deferred to the first tap rather than
/// hidden behind a mutable field that is null until it isn't.
final class Synth {
  const Synth._(this._context);

  /// Call from a user gesture; anywhere else the context starts suspended and
  /// stays that way.
  factory Synth.start() {
    final context = web.AudioContext();
    if (context.state == "suspended") {
      context.resume().toDart.ignore();
    }
    return Synth._(context);
  }

  final web.AudioContext _context;

  void play(pb.Event event) {
    switch (event.kind) {
      case pb.EventKind.EVENT_KIND_BALL_BALL:
        _click(energy: event.energy, baseHz: 2200, decay: 0.055);
      case pb.EventKind.EVENT_KIND_BALL_CUSHION:
        // A cushion is damped rubber under cloth: lower, softer, longer.
        _click(energy: event.energy, baseHz: 320, decay: 0.10, noise: 0.7);
      case pb.EventKind.EVENT_KIND_POCKETED:
      case pb.EventKind.EVENT_KIND_SCRATCH:
        _drop();
      case pb.EventKind.EVENT_KIND_OFF_TABLE:
      case pb.EventKind.EVENT_KIND_REST:
      case pb.EventKind.EVENT_KIND_UNSPECIFIED:
        break;
    }
  }

  /// The strike of the cue, which the simulator does not report: the cue is
  /// not a body in the model, it is an initial condition.
  void cueStrike(double power) =>
      _click(energy: 0.02 + power * 0.6, baseHz: 900, decay: 0.07, noise: 0.5);

  /// A short pitched transient with a noise edge.
  ///
  /// Energy sets loudness and, more importantly, pitch: harder contacts ring
  /// higher, which is what makes a break sound like a break.
  void _click({
    required double energy,
    required double baseHz,
    required double decay,
    double noise = 0.35,
  }) {
    final double strength = math.min(1, math.sqrt(math.max(energy, 0) * 12));
    if (strength < 0.02) {
      return;
    }
    final now = _context.currentTime;
    final gainPeak = 0.04 + strength * 0.28;

    final osc = _context.createOscillator()
      ..type = "triangle"
      ..frequency.value = baseHz * (0.75 + strength * 0.6);

    final envelope = _context.createGain()
      ..gain.setValueAtTime(gainPeak, now)
      ..gain.exponentialRampToValueAtTime(0.0005, now + decay);

    osc.connect(envelope);
    envelope.connect(_context.destination);
    osc
      ..start(now)
      ..stop(now + decay);

    if (noise > 0) {
      _transient(level: gainPeak * noise, decay: decay * 0.35);
    }
  }

  /// The percussive edge of a contact: a few milliseconds of filtered noise.
  void _transient({required double level, required double decay}) {
    final now = _context.currentTime;
    final int frames = math.max(1, (_context.sampleRate * decay).round());
    final samples = Float32List(frames);
    final random = math.Random();
    for (var i = 0; i < frames; i++) {
      final fade = 1 - i / frames;
      samples[i] = (random.nextDouble() * 2 - 1) * fade * fade;
    }
    final buffer = _context.createBuffer(1, frames, _context.sampleRate)
      ..copyToChannel(samples.toJS, 0);

    final source = _context.createBufferSource()..buffer = buffer;

    final filter = _context.createBiquadFilter()
      ..type = "highpass"
      ..frequency.value = 1400;

    final gain = _context.createGain();
    gain.gain.value = level;

    source.connect(filter);
    filter.connect(gain);
    gain.connect(_context.destination);
    source.start(now);
  }

  /// A ball falling into a pocket: a low thud with a rattle after it.
  void _drop() {
    final now = _context.currentTime;
    final osc = _context.createOscillator()
      ..type = "sine"
      ..frequency.setValueAtTime(180, now)
      ..frequency.exponentialRampToValueAtTime(60, now + 0.22);

    final envelope = _context.createGain()
      ..gain.setValueAtTime(0.30, now)
      ..gain.exponentialRampToValueAtTime(0.0005, now + 0.28);

    osc.connect(envelope);
    envelope.connect(_context.destination);
    osc
      ..start(now)
      ..stop(now + 0.28);

    _transient(level: 0.10, decay: 0.09);
  }
}
