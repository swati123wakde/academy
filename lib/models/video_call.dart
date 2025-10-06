class VideoCallParticipant {
  final String id;
  final String name;
  final String avatar;
  final bool isMuted;
  final bool isVideoOff;
  final bool isCurrentUser;

  VideoCallParticipant({
    required this.id,
    required this.name,
    required this.avatar,
    this.isMuted = false,
    this.isVideoOff = false,
    this.isCurrentUser = false,
  });

  VideoCallParticipant copyWith({
    bool? isMuted,
    bool? isVideoOff,
  }) {
    return VideoCallParticipant(
      id: id,
      name: name,
      avatar: avatar,
      isMuted: isMuted ?? this.isMuted,
      isVideoOff: isVideoOff ?? this.isVideoOff,
      isCurrentUser: isCurrentUser,
    );
  }
}

class VideoCall {
  final String id;
  final String subject;
  final String teacher;
  final DateTime scheduledTime;
  final List<VideoCallParticipant> participants;

  VideoCall({
    required this.id,
    required this.subject,
    required this.teacher,
    required this.scheduledTime,
    required this.participants,
  });
}