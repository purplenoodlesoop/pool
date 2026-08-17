import "package:freezed_annotation/freezed_annotation.dart";
import "package:web/web.dart" as web;

part "session.freezed.dart";

/// Who you are, as far as the server is concerned.
///
/// The token is the only credential in the system and is never displayed
/// except through the device-transfer code. The three words are the public
/// half: safe to share, and what somebody types to start a match with you.
@freezed
abstract class Session with _$Session {
  const factory Session({required String token, required String publicId}) =
      _Session;
}

/// Where the credential lives on this device.
///
/// There is no account to sign back into: losing this storage loses the
/// identity, which is why the app offers a transfer code. Reading and writing
/// go through here rather than being scattered across the UI, so there is one
/// place that knows the identity is device-bound.
final class SessionStorage {
  const SessionStorage();

  static const _tokenKey = "pool.token";
  static const _idKey = "pool.publicId";

  Session? load() {
    final storage = web.window.localStorage;
    final token = storage.getItem(_tokenKey);
    final publicId = storage.getItem(_idKey);
    if (token == null || publicId == null) {
      return null;
    }
    return Session(token: token, publicId: publicId);
  }

  void save(Session session) {
    web.window.localStorage
      ..setItem(_tokenKey, session.token)
      ..setItem(_idKey, session.publicId);
  }

  void clear() {
    web.window.localStorage
      ..removeItem(_tokenKey)
      ..removeItem(_idKey);
  }
}
