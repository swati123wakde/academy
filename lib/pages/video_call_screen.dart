import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/video_call.dart';

class VideoCallScreen extends StatefulWidget {
  final String subject;
  final String teacher;

  const VideoCallScreen({
    super.key,
    required this.subject,
    required this.teacher,
  });

  @override
  State<VideoCallScreen> createState() => _VideoCallScreenState();
}

class _VideoCallScreenState extends State<VideoCallScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _pulseAnimation;

  bool _isMuted = false;
  bool _isVideoOff = false;
  bool _isSpeakerOn = true;
  bool _isFrontCamera = true;
  bool _isCallActive = true;
  Duration _callDuration = Duration.zero;
  late List<VideoCallParticipant> _participants;

  @override
  void initState() {
    super.initState();
    _initializeCall();
    _startTimer();
    _initializeAnimations();
  }

  void _initializeCall() {
    _participants = [
      VideoCallParticipant(
        id: '1',
        name: 'You',
        avatar: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&h=200&fit=crop&crop=face',
        isCurrentUser: true,
      ),
      VideoCallParticipant(
        id: '2',
        name: widget.teacher,
        avatar: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=200&h=200&fit=crop&crop=face',
      ),
      VideoCallParticipant(
        id: '3',
        name: 'Sarah Wilson',
        avatar: 'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=200&h=200&fit=crop&crop=face',
      ),
      VideoCallParticipant(
        id: '4',
        name: 'Mike Chen',
        avatar: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200&h=200&fit=crop&crop=face',
      ),
    ];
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

  void _startTimer() {
    // Simulate call timer
    Future.delayed(const Duration(seconds: 1), () {
      if (_isCallActive) {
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

  void _toggleMute() {
    setState(() {
      _isMuted = !_isMuted;
    });
  }

  void _toggleVideo() {
    setState(() {
      _isVideoOff = !_isVideoOff;
    });
  }

  void _toggleSpeaker() {
    setState(() {
      _isSpeakerOn = !_isSpeakerOn;
    });
  }

  void _switchCamera() {
    setState(() {
      _isFrontCamera = !_isFrontCamera;
    });
  }

  void _endCall() {
    setState(() {
      _isCallActive = false;
    });
    _controller.stop();
    Navigator.pop(context);
  }

  void _showParticipants() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Participants (${_participants.length})',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: _participants.length,
                  itemBuilder: (context, index) {
                    final participant = _participants[index];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage(participant.avatar),
                      ),
                      title: Text(
                        participant.name,
                        style: GoogleFonts.poppins(color: Colors.white),
                      ),
                      subtitle: Text(
                        participant.isCurrentUser ? 'You' : 'Connected',
                        style: GoogleFonts.poppins(color: Colors.grey[400]),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            participant.isMuted ? Icons.mic_off : Icons.mic,
                            color: participant.isMuted ? Colors.red : Colors.green,
                            size: 20,
                          ),
                          const SizedBox(width: 10),
                          Icon(
                            participant.isVideoOff ? Icons.videocam_off : Icons.videocam,
                            color: participant.isVideoOff ? Colors.red : Colors.green,
                            size: 20,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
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
                          color: Colors.greenAccent,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.people, color: Colors.white),
                    onPressed: _showParticipants,
                  ),
                ],
              ),
            ),

            // Video Grid
            Expanded(
              child: _buildVideoGrid(),
            ),

            // Call Controls
            Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // Quick Stats
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildCallStat('Participants', _participants.length.toString()),
                      _buildCallStat('Connection', 'Excellent'),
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

                  // End Call Button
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
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoGrid() {
    if (_participants.length == 1) {
      return _buildSingleVideo(_participants.first);
    }

    return GridView.builder(
      padding: const EdgeInsets.all(10),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: _participants.length <= 2 ? 1 : 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.8,
      ),
      itemCount: _participants.length,
      itemBuilder: (context, index) {
        return _buildVideoTile(_participants[index]);
      },
    );
  }

  Widget _buildVideoTile(VideoCallParticipant participant) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.grey[900],
        border: Border.all(
          color: participant.isCurrentUser ? Colors.blueAccent : Colors.transparent,
          width: 2,
        ),
      ),
      child: Stack(
        children: [
          // Video Background (Simulated)
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              image: DecorationImage(
                image: NetworkImage(participant.avatar),
                fit: BoxFit.cover,
                colorFilter: participant.isVideoOff
                    ? ColorFilter.mode(Colors.black.withOpacity(0.7), BlendMode.darken)
                    : null,
              ),
            ),
          ),

          // Video Off Overlay
          if (participant.isVideoOff)
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.black.withOpacity(0.5),
              ),
              child: Center(
                child: Icon(
                  Icons.videocam_off,
                  color: Colors.white,
                  size: 50,
                ),
              ),
            ),

          // Participant Info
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
                  if (participant.isMuted)
                    Icon(Icons.mic_off, color: Colors.red, size: 12),
                  const SizedBox(width: 4),
                  Text(
                    participant.name,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Connection Indicator
          Positioned(
            top: 10,
            right: 10,
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.green,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSingleVideo(VideoCallParticipant participant) {
    return Center(
      child: Container(
        margin: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.grey[900],
        ),
        child: Stack(
          children: [
            // Main Video
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(
                  image: NetworkImage(participant.avatar),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: NetworkImage(participant.avatar),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    participant.name,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Connecting...',
                    style: GoogleFonts.poppins(
                      color: Colors.grey[400],
                    ),
                  ),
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
            color: Colors.greenAccent,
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