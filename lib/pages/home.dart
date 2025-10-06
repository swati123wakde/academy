import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/subject.dart';
import 'profile_screen.dart';
import 'subject_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Subject> subjects = [
    Subject(
      id: 'math',
      name: 'Mathematics',
      icon: Icons.calculate,
      color: Colors.blueAccent,
      progress: 0.75,
      teacher: 'Dr. Smith',
      description: 'Advanced Mathematics covering Algebra, Calculus, and Geometry',
      videos: [
        VideoLecture(
          id: 'math_1',
          title: 'Algebra Basics - Part 1',
          description: 'Introduction to algebraic expressions and equations',
          duration: '15:30',
          videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
          thumbnailUrl: 'https://images.unsplash.com/photo-1635070041078-e363dbe005cb?w=300',
          isCompleted: true,
          isLocked: false,
          chapterNumber: 1,
        ),
        VideoLecture(
          id: 'math_2',
          title: 'Algebra Basics - Part 2',
          description: 'Solving linear equations and inequalities',
          duration: '18:45',
          videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
          thumbnailUrl: 'https://images.unsplash.com/photo-1635070041078-e363dbe005cb?w=300',
          isCompleted: true,
          isLocked: false,
          chapterNumber: 2,
        ),
        VideoLecture(
          id: 'math_3',
          title: 'Calculus Introduction',
          description: 'Understanding limits and derivatives',
          duration: '22:10',
          videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
          thumbnailUrl: 'https://images.unsplash.com/photo-1509228468518-180dd4864904?w=300',
          isCompleted: false,
          isLocked: false,
          chapterNumber: 3,
        ),
        VideoLecture(
          id: 'math_4',
          title: 'Differential Equations',
          description: 'Solving first order differential equations',
          duration: '25:20',
          videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4',
          thumbnailUrl: 'https://images.unsplash.com/photo-1509228468518-180dd4864904?w=300',
          isCompleted: false,
          isLocked: true,
          chapterNumber: 4,
        ),
      ],
    ),
    Subject(
      id: 'physics',
      name: 'Physics',
      icon: Icons.science,
      color: Colors.greenAccent,
      progress: 0.60,
      teacher: 'Prof. Johnson',
      description: 'Fundamental principles of Physics and their applications',
      videos: [
        VideoLecture(
          id: 'physics_1',
          title: 'Mechanics Basics',
          description: 'Introduction to motion and forces',
          duration: '20:15',
          videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4',
          thumbnailUrl: 'https://images.unsplash.com/photo-1636466497217-26a8c3af2c5a?w=300',
          isCompleted: true,
          isLocked: false,
          chapterNumber: 1,
        ),
        VideoLecture(
          id: 'physics_2',
          title: 'Newton\'s Laws',
          description: 'Understanding Newton\'s three laws of motion',
          duration: '25:30',
          videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4',
          thumbnailUrl: 'https://images.unsplash.com/photo-1636466497217-26a8c3af2c5a?w=300',
          isCompleted: false,
          isLocked: false,
          chapterNumber: 2,
        ),
        VideoLecture(
          id: 'physics_3',
          title: 'Thermodynamics',
          description: 'Laws of thermodynamics and heat transfer',
          duration: '28:45',
          videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerMeltdowns.mp4',
          thumbnailUrl: 'https://images.unsplash.com/photo-1636466497217-26a8c3af2c5a?w=300',
          isCompleted: false,
          isLocked: true,
          chapterNumber: 3,
        ),
      ],
    ),
    Subject(
      id: 'chemistry',
      name: 'Chemistry',
      icon: Icons.eco,
      color: Colors.orangeAccent,
      progress: 0.45,
      teacher: 'Dr. Williams',
      description: 'Chemical reactions, compounds, and laboratory techniques',
      videos: [
        VideoLecture(
          id: 'chemistry_1',
          title: 'Atomic Structure',
          description: 'Understanding atoms and atomic models',
          duration: '17:20',
          videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/Sintel.mp4',
          thumbnailUrl: 'https://images.unsplash.com/photo-1559757148-5c350d0d3c56?w=300',
          isCompleted: true,
          isLocked: false,
          chapterNumber: 1,
        ),
        VideoLecture(
          id: 'chemistry_2',
          title: 'Chemical Bonding',
          description: 'Ionic and covalent bonds explained',
          duration: '21:30',
          videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/SubaruOutbackOnStreetAndDirt.mp4',
          thumbnailUrl: 'https://images.unsplash.com/photo-1559757148-5c350d0d3c56?w=300',
          isCompleted: false,
          isLocked: false,
          chapterNumber: 2,
        ),
      ],
    ),
    Subject(
      id: 'biology',
      name: 'Biology',
      icon: Icons.psychology,
      color: Colors.purpleAccent,
      progress: 0.30,
      teacher: 'Prof. Brown',
      description: 'Study of living organisms and life processes',
      videos: [
        VideoLecture(
          id: 'biology_1',
          title: 'Cell Biology',
          description: 'Introduction to cell structure and function',
          duration: '19:45',
          videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/TearsOfSteel.mp4',
          thumbnailUrl: 'https://images.unsplash.com/photo-1530026186672-2cd00ffc50fe?w=300',
          isCompleted: false,
          isLocked: false,
          chapterNumber: 1,
        ),
      ],
    ),
    Subject(
      id: 'cs',
      name: 'Computer Science',
      icon: Icons.computer,
      color: Colors.redAccent,
      progress: 0.90,
      teacher: 'Dr. Davis',
      description: 'Programming, algorithms, and computer systems',
      videos: [
        VideoLecture(
          id: 'cs_1',
          title: 'Programming Fundamentals',
          description: 'Introduction to programming concepts',
          duration: '30:10',
          videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/VolkswagenGTIReview.mp4',
          thumbnailUrl: 'https://images.unsplash.com/photo-1542831371-29b0f74f9713?w=300',
          isCompleted: true,
          isLocked: false,
          chapterNumber: 1,
        ),
        VideoLecture(
          id: 'cs_2',
          title: 'Data Structures',
          description: 'Arrays, linked lists, and basic data structures',
          duration: '28:35',
          videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/WeAreGoingOnBullrun.mp4',
          thumbnailUrl: 'https://images.unsplash.com/photo-1542831371-29b0f74f9713?w=300',
          isCompleted: true,
          isLocked: false,
          chapterNumber: 2,
        ),
        VideoLecture(
          id: 'cs_3',
          title: 'Algorithms',
          description: 'Sorting and searching algorithms',
          duration: '35:20',
          videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/WhatCarCanYouGetForAGrand.mp4',
          thumbnailUrl: 'https://images.unsplash.com/photo-1542831371-29b0f74f9713?w=300',
          isCompleted: true,
          isLocked: false,
          chapterNumber: 3,
        ),
      ],
    ),
    Subject(
      id: 'english',
      name: 'English',
      icon: Icons.language,
      color: Colors.tealAccent,
      progress: 0.55,
      teacher: 'Prof. Miller',
      description: 'Language skills, literature, and communication',
      videos: [
        VideoLecture(
          id: 'english_1',
          title: 'Grammar Basics',
          description: 'Parts of speech and sentence structure',
          duration: '24:15',
          videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
          thumbnailUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=300',
          isCompleted: true,
          isLocked: false,
          chapterNumber: 1,
        ),
        VideoLecture(
          id: 'english_2',
          title: 'Creative Writing',
          description: 'Developing writing skills and style',
          duration: '26:40',
          videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
          thumbnailUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=300',
          isCompleted: false,
          isLocked: false,
          chapterNumber: 2,
        ),
      ],
    ),
  ];

  void _onSubjectTap(Subject subject) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SubjectDetailsScreen(subject: subject),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(
          'ELITE ACADEMY',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStudentProfile(),
            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'My Subjects',
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'View All',
                    style: GoogleFonts.poppins(
                      color: Colors.blueAccent,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.9,
              ),
              itemCount: subjects.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () => _onSubjectTap(subjects[index]),
                  child: _buildSubjectCard(subjects[index]),
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildStudentProfile() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.blueAccent.withOpacity(0.3),
            Colors.purpleAccent.withOpacity(0.3),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
              image: const DecorationImage(
                image: NetworkImage(
                  'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&h=400&fit=crop&crop=face',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'John Doe',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Grade 12 | Science Stream',
                  style: GoogleFonts.poppins(
                    color: Colors.grey[400],
                  ),
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: 0.65,
                  backgroundColor: Colors.grey[800],
                  valueColor: const AlwaysStoppedAnimation(Colors.blueAccent),
                  borderRadius: BorderRadius.circular(10),
                ),
                const SizedBox(height: 5),
                Text(
                  '65% Overall Progress',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[400],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectCard(Subject subject) {
    return Card(
      color: Colors.grey[900],
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: subject.color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  subject.icon,
                  color: subject.color,
                  size: 30,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                subject.name,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                subject.teacher,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Colors.grey[400],
                ),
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
                  fontSize: 10,
                  color: Colors.grey[400],
                ),
              ),
              const SizedBox(height: 5),
              Text(
                '${subject.videos.length} Videos',
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  color: subject.color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[900],
        border: Border(top: BorderSide(color: Colors.grey[800]!)),
      ),
      child: BottomNavigationBar(
        backgroundColor: Colors.transparent,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey[400],
        currentIndex: 0,
        onTap: (index) {
          if (index == 3) { // Profile index
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ProfileScreen()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_library),
            label: 'Courses',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment),
            label: 'Assignments',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}