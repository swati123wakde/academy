import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:permission_handler/permission_handler.dart';
import 'agora_config.dart';

class AgoraService {
  static final AgoraService _instance = AgoraService._internal();
  factory AgoraService() => _instance;
  AgoraService._internal();

  RtcEngine? _engine;
  bool _isInitialized = false;
  bool _isJoined = false;
  int? _localUserId;
  String? _currentChannel;
  final List<int> _remoteUsers = [];

  Function(List<int> remoteUsers)? onRemoteUsersUpdated;
  Function(int uid)? onUserJoined;
  Function(int uid, UserOfflineReasonType reason)? onUserLeft;
  Function()? onJoinChannelSuccess;
  Function(String message)? onError;

  Future<void> initialize() async {
    if (_isInitialized) return;

    // Request permissions
    await [Permission.camera, Permission.microphone].request();

    // Create RtcEngine instance
    _engine = createAgoraRtcEngine();
    await _engine!.initialize(RtcEngineContext(
      appId: AgoraConfig.appId,
    ));

    // Enable video
    await _engine!.enableVideo();

    // Set up event handlers
    _setupEventHandlers();

    _isInitialized = true;
  }

  void _setupEventHandlers() {
    _engine!.registerEventHandler(
      RtcEngineEventHandler(
        onJoinChannelSuccess: (RtcConnection connection, int elapsed) {
          _isJoined = true;
          _localUserId = connection.localUid;
          print("Local user ${connection.localUid} joined successfully");
          onJoinChannelSuccess?.call();
        },
        onUserJoined: (RtcConnection connection, int remoteUid, int elapsed) {
          if (!_remoteUsers.contains(remoteUid)) {
            _remoteUsers.add(remoteUid);
            onRemoteUsersUpdated?.call(_remoteUsers);
            onUserJoined?.call(remoteUid);
            print("Remote user $remoteUid joined");
          }
        },
        onUserOffline: (RtcConnection connection, int remoteUid, UserOfflineReasonType reason) {
          _remoteUsers.remove(remoteUid);
          onRemoteUsersUpdated?.call(_remoteUsers);
          onUserLeft?.call(remoteUid, reason);
          print("Remote user $remoteUid left");
        },
        onLeaveChannel: (RtcConnection connection, RtcStats stats) {
          _isJoined = false;
          _localUserId = null;
          _remoteUsers.clear();
          _currentChannel = null;
          print("Left channel");
        },
        onError: (ErrorCodeType err, String msg) {
          print("Agora Error: $err, $msg");
          onError?.call("Error $err: $msg");
        },
        onConnectionStateChanged: (RtcConnection connection, ConnectionStateType state, ConnectionChangedReasonType reason) {
          print("Connection state changed: $state, reason: $reason");
        },
      ),
    );
  }

  Future<void> joinChannel(String channelName, {int uid = 0}) async {
    if (!_isInitialized) {
      await initialize();
    }

    if (_isJoined && _currentChannel == channelName) return;

    // Leave previous channel if joined
    if (_isJoined) {
      await leaveChannel();
    }

    // Set channel profile
    await _engine!.setChannelProfile(ChannelProfileType.channelProfileCommunication);

    // Enable video
    await _engine!.enableVideo();

    // Configure video encoder configuration
    await _engine!.setVideoEncoderConfiguration(const VideoEncoderConfiguration(
      dimensions: VideoDimensions(width: 640, height: 480),
      frameRate: 15,
      bitrate: 0,
    ));

    try {
      // Join channel
      await _engine!.joinChannel(
        token: AgoraConfig.token.isEmpty ? "" : AgoraConfig.token.toString(),
        channelId: channelName,
        uid: uid,
        options: const ChannelMediaOptions(
          channelProfile: ChannelProfileType.channelProfileCommunication,
          clientRoleType: ClientRoleType.clientRoleBroadcaster,
        ),
      );
      _currentChannel = channelName;
    } catch (e) {
      print("Error joining channel: $e");
      rethrow;
    }
  }

  Future<void> leaveChannel() async {
    if (!_isJoined) return;

    try {
      await _engine!.leaveChannel();
    } catch (e) {
      print("Error leaving channel: $e");
    }
  }

  Future<void> toggleMuteAudio(bool mute) async {
    await _engine!.muteLocalAudioStream(mute);
  }

  Future<void> toggleMuteVideo(bool mute) async {
    await _engine!.muteLocalVideoStream(mute);
  }

  Future<void> switchCamera() async {
    await _engine!.switchCamera();
  }

  Future<void> enableSpeakerphone(bool enable) async {
    await _engine!.setEnableSpeakerphone(enable);
  }
  //
  // Widget localView() {
  //   if (!_isInitialized || _localUserId == null) {
  //     return Container(
  //       color: Colors.grey[900],
  //       child: Center(
  //         child: Column(
  //           mainAxisAlignment: MainAxisAlignment.center,
  //           children: [
  //             CircularProgressIndicator(color: Colors.blueAccent),
  //             SizedBox(height: 10),
  //             Text(
  //               "Initializing camera...",
  //               style: TextStyle(color: Colors.white),
  //             ),
  //           ],
  //         ),
  //       ),
  //     );
  //   }
  //
  //   return AgoraVideoView(
  //     controller: VideoViewController(
  //       rtcEngine: _engine!,
  //       canvas: VideoCanvas(uid: 0), // Local view uses uid 0
  //     ),
  //   );
  // }
  //
  // Widget remoteView(int uid) {
  //   if (!_isInitialized || _currentChannel == null) {
  //     return Container(
  //       color: Colors.grey[800],
  //       child: Center(
  //         child: Column(
  //           mainAxisAlignment: MainAxisAlignment.center,
  //           children: [
  //             CircularProgressIndicator(color: Colors.greenAccent),
  //             SizedBox(height: 10),
  //             Text(
  //               "Connecting...",
  //               style: TextStyle(color: Colors.white),
  //             ),
  //           ],
  //         ),
  //       ),
  //     );
  //   }
  //
  //   // For remote views, we need to use the actual UID and connection
  //   return AgoraVideoView(
  //     controller: VideoViewController.remote(
  //       rtcEngine: _engine!,
  //       canvas: VideoCanvas(uid: uid),
  //       connection: RtcConnection(channelId: _currentChannel!),
  //     ),
  //   );
  // }

  List<int> get remoteUsers => List.from(_remoteUsers);
  int? get localUserId => _localUserId;
  bool get isJoined => _isJoined;
  bool get isInitialized => _isInitialized;
  String? get currentChannel => _currentChannel;

  Future<void> dispose() async {
    await leaveChannel();
    await _engine?.release();
    _isInitialized = false;
  }
}