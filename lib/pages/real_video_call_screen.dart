import 'package:flutter/material.dart';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:google_fonts/google_fonts.dart';

import '../support/agora_config.dart';
import '../support/agora_service.dart';

class RealVideoCallScreen extends StatefulWidget {
  final String subject;
  final String teacher;
  final String subjectId;

  const RealVideoCallScreen({
    super.key,
    required this.subject,
    required this.teacher,
    required this.subjectId,
  });

  @override
  State<RealVideoCallScreen> createState() => _RealVideoCallScreenState();
}

class _RealVideoCallScreenState extends State<RealVideoCallScreen>  with SingleTickerProviderStateMixin {
  final AgoraService _agoraService = AgoraService();
  final List<int> _remoteUsers = [];
  late AnimationController _controller;
  late Animation<double> _pulseAnimation;
  bool _isMuted = false;
  bool _isVideoOff = false;
  bool _isSpeakerOn = true;
  bool _isConnected = false;
  Duration _callDuration = Duration.zero;
  String _connectionStatus = "Connecting...";
  bool _isInitializing = true;

  @override
  void initState() {
    super.initState();
    _initializeAgora();
    _startTimer();
    _initializeAnimations();
  }
  void _initializeAnimations() {
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(_controller);
  }

  void _initializeAgora() async {
    // Set up event listeners
    _agoraService.onRemoteUsersUpdated = (List<int> remoteUsers) {
      if (mounted) {
        setState(() {
          _remoteUsers.clear();
          _remoteUsers.addAll(remoteUsers);
          _isConnected = _agoraService.isJoined;
          _connectionStatus = _isConnected ? "Connected" : "Disconnected";
          _isInitializing = false;
        });
      }
    };

    _agoraService.onUserJoined = (int uid) {
      print("User $uid joined the call");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("User $uid joined the call"),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    };

    _agoraService.onUserLeft = (int uid, UserOfflineReasonType reason) {
      print("User $uid left the call");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("User $uid left the call"),
            backgroundColor: Colors.orange,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    };

    _agoraService.onJoinChannelSuccess = () {
      if (mounted) {
        setState(() {
          _isConnected = true;
          _connectionStatus = "Connected";
          _isInitializing = false;
        });
      }
    };

    _agoraService.onError = (String message) {
      print("Agora error: $message");
      if (mounted) {
        setState(() {
          _connectionStatus = "Error: $message";
          _isInitializing = false;
        });
        _showErrorDialog(message);
      }
    };

    // Join the channel
    try {
      await _agoraService.joinChannel(AgoraConfig.getClassChannel(widget.subjectId));
    } catch (e) {
      print("Error joining channel: $e");
      if (mounted) {
        setState(() {
          _connectionStatus = "Connection Failed";
          _isInitializing = false;
        });
        _showErrorDialog("Failed to connect to video call: $e");
      }
    }
  }

  void _startTimer() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && _isConnected) {
        setState(() {
          _callDuration += const Duration(seconds: 1);
        });
        _startTimer();
      }
    });
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "${twoDigits(duration.inHours)}:$twoDigitMinutes:$twoDigitSeconds";
  }

  void _toggleMute() async {
    setState(() {
      _isMuted = !_isMuted;
    });
    await _agoraService.toggleMuteAudio(_isMuted);
  }

  void _toggleVideo() async {
    setState(() {
      _isVideoOff = !_isVideoOff;
    });
    await _agoraService.toggleMuteVideo(_isVideoOff);
  }

  void _toggleSpeaker() async {
    setState(() {
      _isSpeakerOn = !_isSpeakerOn;
    });
    await _agoraService.enableSpeakerphone(_isSpeakerOn);
  }

  void _switchCamera() async {
    await _agoraService.switchCamera();
  }

  void _endCall() async {
    await _agoraService.leaveChannel();
    if (mounted) {
      Navigator.pop(context);
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: Text(
          'Connection Error',
          style: const TextStyle(color: Colors.white),
        ),
        content: Text(
          message,
          style:  TextStyle(color: Colors.grey[400]),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child:  Text('Cancel', style: TextStyle(color: Colors.grey[400])),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _initializeAgora(); // Retry connection
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoView(int uid, {bool isLocal = false}) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: isLocal ? Colors.blueAccent : Colors.greenAccent,
          width: 2,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(13),
        child: Stack(
          children: [
            // Agora Video View
            _agoraService.isInitialized && _agoraService.isJoined
                ? (isLocal ? _agoraService.localView() : _agoraService.remoteView(uid))
                : Container(

              color: Colors.grey[900],
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(color: Colors.blueAccent),
                    const SizedBox(height: 10),
                    Text(
                      isLocal ? "Initializing camera..." : "Connecting to user...",
                      style: GoogleFonts.poppins(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),

            // User Info Overlay
            Positioned(
              bottom: 10,
              left: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    if (isLocal && _isMuted)
                      const Icon(Icons.mic_off, color: Colors.red, size: 12),
                    if (!isLocal)
                      const Icon(Icons.person, color: Colors.green, size: 12),
                    const SizedBox(width: 4),
                    Text(
                      isLocal ? "You" : "User $uid",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Video Off Overlay
            if (isLocal && _isVideoOff)
              Container(
                color: Colors.black.withOpacity(0.7),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.videocam_off, color: Colors.white, size: 50),
                      Text(
                        "Camera Off",
                        style: GoogleFonts.poppins(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoGrid() {
    if (_isInitializing) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Colors.blueAccent),
            const SizedBox(height: 20),
            Text(
              "Initializing video call...",
              style: GoogleFonts.poppins(color: Colors.white),
            ),
            const SizedBox(height: 10),
            Text(
              _connectionStatus,
              style: GoogleFonts.poppins(color: Colors.grey[400]),
            ),
          ],
        ),
      );
    }

    if (!_isConnected) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, color: Colors.orangeAccent, size: 50),
            const SizedBox(height: 20),
            Text(
              "Connection Failed",
              style: GoogleFonts.poppins(color: Colors.white, fontSize: 18),
            ),
            const SizedBox(height: 10),
            Text(
              _connectionStatus,
              style: GoogleFonts.poppins(color: Colors.grey[400]),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _initializeAgora,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
              child: const Text("Retry Connection"),
            ),
          ],
        ),
      );
    }

    final allUsers = [_agoraService.localUserId ?? 0, ..._remoteUsers];

    if (allUsers.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Colors.blueAccent),
            const SizedBox(height: 20),
            Text(
              "Waiting for participants...",
              style: GoogleFonts.poppins(color: Colors.white),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(10),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: allUsers.length <= 2 ? 1 : 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.8,
      ),
      itemCount: allUsers.length,
      itemBuilder: (context, index) {
        final uid = allUsers[index];
        final isLocal = uid == _agoraService.localUserId;
        return _buildVideoView(uid, isLocal: isLocal);
      },
    );
  }

  @override
  void dispose() {
    _agoraService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Call Header
            Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: _endCall,
                  ),
                  Column(
                    children: [
                      Text(
                        widget.subject,
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        _formatDuration(_callDuration),
                        style: GoogleFonts.poppins(
                          color: _isConnected ? Colors.greenAccent : Colors.orangeAccent,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        _connectionStatus,
                        style: GoogleFonts.poppins(
                          color: _isConnected ? Colors.greenAccent : Colors.orangeAccent,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: Icon(
                      _isConnected ? Icons.check_circle : Icons.error,
                      color: _isConnected ? Colors.greenAccent : Colors.orangeAccent,
                    ),
                    onPressed: () {},
                  ),
                ],
              ),
            ),

            // Video Grid
            Expanded(child: _buildVideoGrid()),

            // Call Controls
            Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // Stats
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildCallStat('Participants', '${_remoteUsers.length + 1}'),
                      _buildCallStat('Status', _isConnected ? 'Live' : 'Connecting'),
                      _buildCallStat('Quality', 'HD'),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Control Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildControlButton(
                        icon: _isMuted ? Icons.mic_off : Icons.mic,
                        label: _isMuted ? 'Unmute' : 'Mute',
                        color: _isMuted ? Colors.redAccent : Colors.white,
                        onPressed: _toggleMute,
                      ),
                      _buildControlButton(
                        icon: _isVideoOff ? Icons.videocam_off : Icons.videocam,
                        label: _isVideoOff ? 'Video On' : 'Video Off',
                        color: _isVideoOff ? Colors.redAccent : Colors.white,
                        onPressed: _toggleVideo,
                      ),
                      _buildControlButton(
                        icon: _isSpeakerOn ? Icons.volume_up : Icons.volume_off,
                        label: _isSpeakerOn ? 'Speaker' : 'Phone',
                        color: Colors.white,
                        onPressed: _toggleSpeaker,
                      ),
                      _buildControlButton(
                        icon: Icons.switch_camera,
                        label: 'Flip',
                        color: Colors.white,
                        onPressed: _switchCamera,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  AnimatedBuilder(
                    animation: _pulseAnimation,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _pulseAnimation.value,
                        child: Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.redAccent,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.redAccent.withOpacity(0.5),
                                blurRadius: 10,
                                spreadRadius: 3,
                              ),
                            ],
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.call_end, color: Colors.white, size: 30),
                            onPressed: _endCall,
                          ),
                        ),
                      );
                    },
                  ),
                  // End Call Button
                  // Container(
                  //   width: 70,
                  //   height: 70,
                  //   decoration: BoxDecoration(
                  //     shape: BoxShape.circle,
                  //     color: Colors.redAccent,
                  //     boxShadow: [
                  //       BoxShadow(
                  //         color: Colors.redAccent.withOpacity(0.5),
                  //         blurRadius: 10,
                  //         spreadRadius: 3,
                  //       ),
                  //     ],
                  //   ),
                  //   child: IconButton(
                  //     icon: const Icon(Icons.call_end, color: Colors.white, size: 30),
                  //     onPressed: _endCall,
                  //   ),
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.grey[900],
            border: Border.all(color: Colors.grey[700]!),
          ),
          child: IconButton(
            icon: Icon(icon, color: color, size: 24),
            onPressed: onPressed,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: GoogleFonts.poppins(
            color: Colors.grey[400],
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildCallStat(String title, String value) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.poppins(
            color: _isConnected ? Colors.greenAccent : Colors.orangeAccent,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          title,
          style: GoogleFonts.poppins(
            color: Colors.grey[400],
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}