import "package:grpc/grpc_web.dart";
import "package:pool_app/gen/pool/v1/common.pb.dart" as common;
import "package:pool_app/gen/pool/v1/identity.pbgrpc.dart" as identity;
import "package:pool_app/gen/pool/v1/lobby.pbgrpc.dart" as lobby;
import "package:pool_app/gen/pool/v1/play.pbgrpc.dart" as play;

/// The server, as seen from the browser.
///
/// gRPC-Web over a single channel. The server implements the protocol itself,
/// so there is no proxy between this and the Haskell process, and payloads are
/// binary rather than base64.
///
/// Every call carries the client's build id. A service worker can outlive a
/// deploy, and a stale client silently misreading a changed message is worse
/// than one that is told to update.
final class PoolApi {
  PoolApi._({required GrpcWebClientChannel channel, required this.buildId})
    : _identity = identity.IdentityClient(channel),
      _lobby = lobby.LobbyClient(channel),
      _play = play.PlayClient(channel),
      _channel = channel;

  factory PoolApi.connect({required Uri base, required String buildId}) =>
      PoolApi._(channel: GrpcWebClientChannel.xhr(base), buildId: buildId);

  final GrpcWebClientChannel _channel;
  final identity.IdentityClient _identity;
  final lobby.LobbyClient _lobby;
  final play.PlayClient _play;
  final String buildId;

  /// How long a request may take before it is given up on.
  ///
  /// A mobile connection does not usually fail: it stops. The socket stays
  /// open, nothing arrives, and without a deadline the app waits on it until
  /// the operating system loses interest — which can be minutes. Everything
  /// waiting behind that request waits too: a shot stays sending and its
  /// button stays disabled, and a catch-up stays pending with the whole
  /// subscription paused behind it.
  static const _patience = Duration(seconds: 20);

  CallOptions _options([String? token]) => CallOptions(
    timeout: _patience,
    metadata: <String, String>{"x-pool-build": buildId, "x-pool-token": ?token},
  );

  /// The subscription is meant to stay open for as long as the app is, so it
  /// is the one call with no deadline. What stands in for one is silence: the
  /// server speaks every twenty seconds whether or not it has anything to say,
  /// so a stream that has said nothing for far longer than that is not quiet,
  /// it is gone.
  CallOptions _held(String token) => CallOptions(
    metadata: <String, String>{"x-pool-build": buildId, "x-pool-token": token},
  );

  Future<void> close() => _channel.shutdown();

  // Identity.

  Future<identity.MintResponse> mint() =>
      _identity.mint(identity.MintRequest(), options: _options());

  Future<identity.WhoamiResponse> whoami(String token) =>
      _identity.whoami(identity.WhoamiRequest(), options: _options(token));

  /// Display only. Everyone sees it; nobody is found by it.
  Future<identity.SetNicknameResponse> setNickname(
    String token,
    String nickname,
  ) => _identity.setNickname(
    identity.SetNicknameRequest(nickname: nickname),
    options: _options(token),
  );

  // Lobby.

  Future<lobby.ListMatchesResponse> listMatches(
    String token, {
    required bool includeFinished,
  }) => _lobby.listMatches(
    lobby.ListMatchesRequest(includeFinished: includeFinished),
    options: _options(token),
  );

  Future<lobby.ListFriendsResponse> listFriends(String token) =>
      _lobby.listFriends(lobby.ListFriendsRequest(), options: _options(token));

  Future<lobby.AddFriendResponse> addFriend(String token, String publicId) =>
      _lobby.addFriend(
        lobby.AddFriendRequest(publicId: publicId),
        options: _options(token),
      );

  Future<lobby.RemoveFriendResponse> removeFriend(
    String token,
    String publicId,
  ) => _lobby.removeFriend(
    lobby.RemoveFriendRequest(publicId: publicId),
    options: _options(token),
  );

  Future<lobby.CreateMatchResponse> createMatch(
    String token, {
    required String opponent,
    required String idempotencyKey,
  }) => _lobby.createMatch(
    lobby.CreateMatchRequest(
      opponentPublicId: opponent,
      idempotencyKey: idempotencyKey,
    ),
    options: _options(token),
  );

  Future<lobby.DismissMatchResponse> dismissMatch(
    String token,
    String matchId,
  ) => _lobby.dismissMatch(
    lobby.DismissMatchRequest(matchId: matchId),
    options: _options(token),
  );

  Future<lobby.RematchResponse> rematch(
    String token, {
    required String matchId,
    required String idempotencyKey,
  }) => _lobby.rematch(
    lobby.RematchRequest(matchId: matchId, idempotencyKey: idempotencyKey),
    options: _options(token),
  );

  Future<lobby.GetStatsResponse> stats(String token, {String publicId = ""}) =>
      _lobby.getStats(
        lobby.GetStatsRequest(publicId: publicId),
        options: _options(token),
      );

  Future<lobby.GetReplayResponse> replay(String token, String matchId) =>
      _lobby.getReplay(
        lobby.GetReplayRequest(matchId: matchId),
        options: _options(token),
      );

  // Play.

  /// One stream per player, carrying events for every match they are in.
  /// Re-subscribing replays current state, so a dropped connection needs no
  /// recovery beyond calling this again.
  ResponseStream<play.SubscribeResponse> subscribe(String token) =>
      _play.subscribe(play.SubscribeRequest(), options: _held(token));

  Future<play.TakeShotResponse> takeShot(
    String token, {
    required String matchId,
    required common.Shot shot,
    required String idempotencyKey,
  }) => _play.takeShot(
    play.TakeShotRequest(
      matchId: matchId,
      shot: shot,
      idempotencyKey: idempotencyKey,
    ),
    options: _options(token),
  );

  Future<play.PlaceCueBallResponse> placeCueBall(
    String token, {
    required String matchId,
    required common.Vec2 position,
    required String idempotencyKey,
  }) => _play.placeCueBall(
    play.PlaceCueBallRequest(
      matchId: matchId,
      pos: position,
      idempotencyKey: idempotencyKey,
    ),
    options: _options(token),
  );

  Future<play.ResignResponse> resign(String token, String matchId) => _play
      .resign(play.ResignRequest(matchId: matchId), options: _options(token));

  /// Aim telemetry, sent while the player lines a shot up. Lossy by design:
  /// it is never persisted and can never change a verdict, so a dropped
  /// update simply means the opponent sees the next one instead.
  Future<play.SendPresenceResponse> sendPresence(
    String token, {
    required String matchId,
    required double angle,
    required double power,
    required common.Vec2 spin,
    common.Vec2? cueBall,
  }) => _play.sendPresence(
    play.SendPresenceRequest(
      matchId: matchId,
      angle: angle,
      power: power,
      spin: spin,
      cueBall: cueBall,
    ),
    options: _options(token),
  );
}
