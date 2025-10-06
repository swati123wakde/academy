import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/subject.dart';
import '../widgets/video_player_screen.dart';


class SubjectDetailsScreen extends StatelessWidget {
  final Subject subject;

  const SubjectDetailsScreen({super.key, required this.subject});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: CustomScrollView(
        slivers: [
          // App Bar with subject header
          SliverAppBar(
            expandedHeight: 200,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      subject.color.withOpacity(0.3),
                      Colors.black.withOpacity(0.7),
                    ],
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: subject.color.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Icon(
                              subject.icon,
                              color: subject.color,
                              size: 35,
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  subject.name,
                                  style: GoogleFonts.poppins(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  'By ${subject.teacher}',
                                  style: GoogleFonts.poppins(
                                    color: Colors.grey[400],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      LinearProgressIndicator(
                        value: subject.progress,
                        backgroundColor: Colors.grey[800],
                        valueColor: AlwaysStoppedAnimation(subject.color),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        '${(subject.progress * 100).toInt()}% Complete',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.grey[400],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            pinned: true,
            actions: [
              IconButton(
                icon: const Icon(Icons.share, color: Colors.white),
                onPressed: () {},
              ),
            ],
          ),

          // Subject description
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                subject.description,
                style: GoogleFonts.poppins(
                  color: Colors.grey[400],
                  fontSize: 14,
                ),
              ),
            ),
          ),

          // Videos header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Course Videos',
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    '${subject.videos.length} Chapters',
                    style: GoogleFonts.poppins(
                      color: Colors.grey[400],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Videos list
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                final video = subject.videos[index];
                return _buildVideoItem(context, video, index + 1);
              },
              childCount: subject.videos.length,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoItem(BuildContext context, VideoLecture video, int number) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: video.isCompleted ? Colors.green.withOpacity(0.3) : Colors.grey[800]!,
          width: video.isCompleted ? 2 : 1,
        ),
      ),
      child: ListTile(
        leading: Stack(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                image: DecorationImage(
                  image: NetworkImage(video.thumbnailUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            if (video.isCompleted)
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check,
                    size: 12,
                    color: Colors.white,
                  ),
                ),
              ),
          ],
        ),
        title: Text(
          'Chapter $number: ${video.title}',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              video.description,
              style: GoogleFonts.poppins(
                color: Colors.grey[400],
                fontSize: 12,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(
                  Icons.play_circle_filled,
                  color: subject.color,
                  size: 16,
                ),
                const SizedBox(width: 4),
                Text(
                  video.duration,
                  style: GoogleFonts.poppins(
                    color: Colors.grey[400],
                    fontSize: 12,
                  ),
                ),
                const Spacer(),
                if (video.isLocked)
                  Icon(
                    Icons.lock,
                    color: Colors.grey[600],
                    size: 16,
                  )
                else
                  Icon(
                    Icons.lock_open,
                    color: subject.color,
                    size: 16,
                  ),
              ],
            ),
          ],
        ),
        trailing: video.isLocked
            ? IconButton(
          icon: Icon(Icons.lock, color: Colors.grey[600]),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Complete previous chapters to unlock'),
                backgroundColor: Colors.orange,
              ),
            );
          },
        )
            : IconButton(
          icon: Icon(
            Icons.play_circle_fill,
            color: subject.color,
            size: 30,
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => VideoPlayerScreen(
                  video: video,
                  subject: subject,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}