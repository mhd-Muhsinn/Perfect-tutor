import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_admin/core/constants/colors.dart';
import 'package:perfect_admin/core/utils/resposive_config.dart';
import 'package:perfect_admin/data/cubits/tutor_info_cubit.dart';
import 'package:perfect_admin/features/home/presentation/blocs/bloc/tutor_home_bloc.dart';
import 'package:perfect_admin/features/home/presentation/widgets/request_new_course.dart';

class TutorHomeScreen extends StatefulWidget {
  const TutorHomeScreen({
    Key? key,
  }) : super(key: key);

  @override
  State<TutorHomeScreen> createState() => _TutorHomeScreenState();
}

class _TutorHomeScreenState extends State<TutorHomeScreen> {
  @override
  void initState() {
    context
        .read<HomeBloc>()
        .add(LoadTutorData(context.read<TutorInfoCubit>().state?.uid ?? ''));
    super.initState();
  }

  void _showRequestNewCourseDialog() {
    showDialog(
      context: context,
      builder: (context) => RequestNewCourseDialog(
        onSubmit: (courses, certificates) {
          context.read<HomeBloc>().add(
                RequestNewCourse(
                  tutorUid: context.read<TutorInfoCubit>().state?.uid ?? '',
                  newCourses: courses,
                  newCertificates: certificates,
                ),
              );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDF7),
      body: BlocConsumer<HomeBloc, HomeState>(
        listener: (context, state) {
          if (state is CourseRequestSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: const Color(0xFF66BB6A),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: Color(0xFF2D2D2D), width: 2),
                ),
              ),
            );
          } else if (state is HomeError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error),
                backgroundColor: const Color(0xFFEF5350),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: Color(0xFF2D2D2D), width: 2),
                ),
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is HomeLoading) {
            return const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFFA726)),
                strokeWidth: 3,
              ),
            );
          }

          if (state is HomeLoaded) {
            return _buildDashboard(context, state);
          }

          return const Center(child: Text('Something went wrong'));
        },
      ),
    );
  }

  Widget _buildDashboard(BuildContext context, HomeLoaded state) {
    final rc = ResponsiveConfig(context);
    final tutorData = state.tutorData;

    return RefreshIndicator(
      onRefresh: () async {
        context.read<HomeBloc>().add(
            RefreshDashboard(context.read<TutorInfoCubit>().state?.uid ?? ''));
        await Future.delayed(const Duration(seconds: 1));
      },
      color: const Color(0xFFFFA726),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              margin: EdgeInsets.all(rc.spacingSmall),
              padding: EdgeInsets.all(rc.spacingMedium),
              decoration: BoxDecoration(
                color: const Color(0xFF2D2D2D),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF2D2D2D).withOpacity(0.15),
                    blurRadius: 0,
                    offset: const Offset(8, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Profile Photo
                  Container(
                    width: rc.percentWidth(0.18),
                    height: rc.percentWidth(0.18),
                    decoration: BoxDecoration(
                      color: PColors.primary,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: PColors.white, width: 3),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(17),
                      child: tutorData['photo'] != null &&
                              tutorData['photo'] is Map &&
                              tutorData['photo']['url'] != null
                          ? Image.network(
                              tutorData['photo']['url'],
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  const Icon(Icons.person,
                                      color: Colors.white, size: 40),
                            )
                          : const Icon(Icons.person,
                              color: Colors.white, size: 40),
                    ),
                  ),
                  SizedBox(width: rc.spacingMedium),
                  // Profile Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome back,',
                          style: TextStyle(
                            fontSize: rc.sp(1.6),
                            color: Colors.white70,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: rc.spacingSmall * 0.5),
                        Text(
                          tutorData['name'] ?? 'Tutor',
                          style: TextStyle(
                            fontSize: rc.sp(2.4),
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: -0.5,
                          ),
                        ),
                        SizedBox(height: rc.spacingSmall * 0.5),
                        Text(
                          tutorData['qualification'] ?? '',
                          style: TextStyle(
                            fontSize: rc.sp(1.4),
                            color: const Color(0xFFFFA726),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Summary Cards
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: rc.spacingMedium),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.3,
                crossAxisSpacing: rc.spacingMedium,
                mainAxisSpacing: rc.spacingMedium,
              ),
              delegate: SliverChildListDelegate([
                _buildSummaryCard(
                  icon: Icons.people_rounded,
                  title: 'Total Students',
                  value: state.totalStudents.toString(),
                  color: const Color(0xFF42A5F5),
                  rc: rc,
                ),
                _buildSummaryCard(
                  icon: Icons.pending_actions,
                  title: 'Course Requests',
                  value: state.courseRequests.toString(),
                  color: const Color(0xFFAB47BC),
                  rc: rc,
                ),
                _buildSummaryCard(
                  icon: Icons.library_books,
                  title: 'Active Courses',
                  value: state.courses.length.toString(),
                  color: const Color(0xFF66BB6A),
                  rc: rc,
                ),
              ]),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: rc.spacingMedium)),

          // Request New Course Button
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: rc.spacingMedium),
              child: GestureDetector(
                onTap: _showRequestNewCourseDialog,
                child: Container(
                  padding: EdgeInsets.all(rc.spacingMedium),
                  decoration: BoxDecoration(
                    color: PColors.primary,
                    borderRadius: BorderRadius.circular(20),
                    border:
                        Border.all(color: const Color(0xFF2D2D2D), width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF2D2D2D).withOpacity(0.15),
                        blurRadius: 0,
                        offset: const Offset(6, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: rc.percentWidth(0.12),
                        height: rc.percentWidth(0.12),
                        constraints:
                            const BoxConstraints(minWidth: 45, maxWidth: 55),
                        decoration: BoxDecoration(
                          color: const Color(0xFF2D2D2D),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.add_circle_outline,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      SizedBox(width: rc.spacingMedium),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Request New Course',
                              style: TextStyle(
                                fontSize: rc.sp(2),
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF2D2D2D),
                                letterSpacing: -0.5,
                              ),
                            ),
                            SizedBox(height: rc.spacingSmall * 0.5),
                            Text(
                              'Apply to teach a new subject',
                              style: TextStyle(
                                fontSize: rc.sp(1.4),
                                color: const Color(0xFF2D2D2D).withOpacity(0.7),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_rounded,
                        color: const Color(0xFF2D2D2D),
                        size: rc.sp(2.8),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: rc.spacingLarge)),

          // Courses Section Header
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: rc.spacingMedium),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'My Courses',
                    style: TextStyle(
                      fontSize: rc.sp(2.4),
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF2D2D2D),
                      letterSpacing: -0.5,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      // Navigate to all courses
                    },
                    child: Text(
                      'View All',
                      style: TextStyle(
                        fontSize: rc.sp(1.6),
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFFFFA726),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: rc.spacingMedium)),

          // Courses List
          if (state.courses.isEmpty)
            SliverToBoxAdapter(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(rc.spacingLarge),
                  child: Column(
                    children: [
                      Icon(
                        Icons.school_outlined,
                        size: rc.percentWidth(0.2),
                        color: Colors.grey[400],
                      ),
                      SizedBox(height: rc.spacingMedium),
                      Text(
                        'No courses yet',
                        style: TextStyle(
                          fontSize: rc.sp(2),
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[600],
                        ),
                      ),
                      SizedBox(height: rc.spacingSmall),
                      Text(
                        'Request your first course to get started',
                        style: TextStyle(
                          fontSize: rc.sp(1.6),
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          else
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: rc.spacingMedium),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final course = state.courses[index];
                    return _buildCourseCard(context, course, rc);
                  },
                  childCount: state.courses.length,
                ),
              ),
            ),

          SliverToBoxAdapter(child: SizedBox(height: rc.spacingLarge)),
        ],
      ),
    );
  }

  Widget _buildSummaryCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
    required ResponsiveConfig rc,
  }) {
    return Container(
      height: rc.percentHeight(0.10),
      padding: EdgeInsets.all(rc.spacingSmall),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF2D2D2D), width: 2.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2D2D2D).withOpacity(0.15),
            blurRadius: 0,
            offset: const Offset(4, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.all(rc.spacingSmall),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: color, width: 2),
                ),
                child: Icon(icon, color: color, size: rc.sp(3)),
              ),
              Text(
                title,
                style: TextStyle(
                  fontSize: rc.sp(1.4),
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF2D2D2D).withOpacity(0.6),
                ),
              ),
            ],
          ),
          SizedBox(height: rc.spacingSmall),
          Align(
            child: Text(
              value,
              style: TextStyle(
                fontSize: rc.sp(3),
                fontWeight: FontWeight.w800,
                color: const Color(0xFF2D2D2D),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCourseCard(
    BuildContext context,
    Map<String, dynamic> course,
    ResponsiveConfig rc,
  ) {
    final colors = [
      const Color(0xFFEF5350),
      const Color(0xFF42A5F5),
      const Color(0xFF66BB6A),
      const Color(0xFFFFA726),
      const Color(0xFFAB47BC),
      const Color(0xFF26C6DA),
    ];

    final colorIndex = (course['courseName'] ?? '').hashCode % colors.length;
    final color = colors[colorIndex.abs()];

    return Container(
      margin: EdgeInsets.only(bottom: rc.spacingMedium),
      padding: EdgeInsets.all(rc.spacingMedium),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF2D2D2D), width: 2.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2D2D2D).withOpacity(0.15),
            blurRadius: 0,
            offset: const Offset(6, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          // Course Icon
          Container(
            width: rc.percentWidth(0.18),
            height: rc.percentWidth(0.18),
            constraints: const BoxConstraints(minWidth: 60, maxWidth: 80),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: color, width: 2),
            ),
            child: Icon(
              Icons.menu_book_rounded,
              color: color,
              size: rc.sp(3.5),
            ),
          ),
          SizedBox(width: rc.spacingMedium),
          // Course Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  course['courseName'] ?? 'Course',
                  style: TextStyle(
                    fontSize: rc.sp(2),
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF2D2D2D),
                    letterSpacing: -0.5,
                  ),
                ),
                SizedBox(height: rc.spacingSmall * 0.7),
                Row(
                  children: [
                    Icon(
                      Icons.people_outline,
                      size: rc.sp(1.8),
                      color: const Color(0xFF2D2D2D).withOpacity(0.6),
                    ),
                    SizedBox(width: rc.spacingSmall * 0.7),
                    Text(
                      '${course['studentCount'] ?? 0} students',
                      style: TextStyle(
                        fontSize: rc.sp(1.5),
                        color: const Color(0xFF2D2D2D).withOpacity(0.6),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // View Button
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF2D2D2D),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: const Icon(
                Icons.arrow_forward_rounded,
                color: Colors.white,
              ),
              onPressed: () {
                // Navigate to course details
              },
            ),
          ),
        ],
      ),
    );
  }
}
