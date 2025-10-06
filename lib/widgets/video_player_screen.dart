import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/subject.dart';

class VideoPlayerScreen extends StatefulWidget {
  final VideoLecture video;
  final Subject subject;

  const VideoPlayerScreen({
    super.key,
    required this.video,
    required this.subject,
  });

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late VideoPlayerController _videoPlayerController;
  late ChewieController _chewieController;
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  Future<void> _initializeVideo() async {
    try {
      setState(() {
        _isLoading = true;
        _hasError = false;
      });

      _videoPlayerController = VideoPlayerController.network(widget.video.videoUrl);

      await _videoPlayerController.initialize();

      _chewieController = ChewieController(
        videoPlayerController: _videoPlayerController,
        autoPlay: true,
        looping: false,
        aspectRatio: _videoPlayerController.value.aspectRatio,
        placeholder: Container(
          color: Colors.black,
          child: Center(
            child: CircularProgressIndicator(
              color: widget.subject.color,
            ),
          ),
        ),
        materialProgressColors: ChewieProgressColors(
          playedColor: widget.subject.color,
          handleColor: widget.subject.color,
          backgroundColor: Colors.grey,
          bufferedColor: Colors.grey.withOpacity(0.5),
        ),
        errorBuilder: (context, errorMessage) {
          return Container(
            color: Colors.black,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    color: Colors.red,
                    size: 50,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Error loading video',
                    style: TextStyle(color: Colors.white),
                  ),
                  SizedBox(height: 10),
                  Text(
                    errorMessage,
                    style: TextStyle(color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _initializeVideo,
                    child: Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        },
      );

      setState(() {
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _hasError = true;
      });
    }
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    _chewieController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text(
          'Chapter ${widget.video.chapterNumber}: ${widget.video.title}',
          style: GoogleFonts.poppins(fontSize: 14),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: () {
              _showDownloadOption();
            },
          ),
          IconButton(
            icon: const Icon(Icons.bookmark_border),
            onPressed: () {
              _bookmarkVideo();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Video Player Section
          Expanded(
            flex: 3,
            child: _isLoading
                ? Container(
              color: Colors.black,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(
                      color: widget.subject.color,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Loading video...',
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
            )
                : _hasError
                ? Container(
              color: Colors.black,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      color: Colors.red,
                      size: 50,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Failed to load video',
                      style: TextStyle(color: Colors.white),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _initializeVideo,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: widget.subject.color,
                      ),
                      child: Text('Retry'),
                    ),
                  ],
                ),
              ),
            )
                : Chewie(controller: _chewieController),
          ),

          // Video Details Section
          Expanded(
            flex: 2,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Chapter ${widget.video.chapterNumber}: ${widget.video.title}',
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Video Metadata
                  Row(
                    children: [
                      Icon(Icons.timer, color: Colors.grey[400], size: 16),
                      const SizedBox(width: 5),
                      Text(
                        widget.video.duration,
                        style: GoogleFonts.poppins(
                          color: Colors.grey[400],
                        ),
                      ),
                      const SizedBox(width: 20),
                      Icon(Icons.play_circle, color: Colors.grey[400], size: 16),
                      const SizedBox(width: 5),
                      Text(
                        'Chapter ${widget.video.chapterNumber}',
                        style: GoogleFonts.poppins(
                          color: Colors.grey[400],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),

                  // Video Description
                  Text(
                    widget.video.description,
                    style: GoogleFonts.poppins(
                      color: Colors.grey[300],
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Progress Status
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          widget.video.isCompleted ? Icons.check_circle : Icons.play_circle,
                          color: widget.video.isCompleted ? Colors.green : widget.subject.color,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          widget.video.isCompleted ? 'Completed' : 'In Progress',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            _markAsCompleted();
                          },
                          icon: Icon(widget.video.isCompleted ? Icons.check_circle : Icons.check),
                          label: Text(widget.video.isCompleted ? 'Completed' : 'Mark Complete'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: widget.video.isCompleted ? Colors.green : widget.subject.color,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            _showDownloadOption();
                          },
                          icon: const Icon(Icons.download),
                          label: const Text('Download'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: widget.subject.color,
                            side: BorderSide(color: widget.subject.color),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _markAsCompleted() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Chapter marked as completed!'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _showDownloadOption() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: Text(
          'Download Video',
          style: TextStyle(color: Colors.white),
        ),
        content: Text(
          'This feature will allow you to download the video for offline viewing.',
          style: TextStyle(color: Colors.grey[400]),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: TextStyle(color: Colors.grey[400])),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Download started...'),
                  backgroundColor: widget.subject.color,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: widget.subject.color,
            ),
            child: Text('Download'),
          ),
        ],
      ),
    );
  }

  void _bookmarkVideo() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Video bookmarked!'),
        backgroundColor: widget.subject.color,
      ),
    );
  }
}