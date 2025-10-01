import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_admin/core/constants/colors.dart';
import 'package:perfect_admin/core/utils/resposive_config.dart';
import 'package:perfect_admin/data/cubits/tutor_info_cubit.dart';

class TrainerDashboardScreen extends StatelessWidget {
  const TrainerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Size = ResponsiveConfig(context);
    return Scaffold(
      backgroundColor:  PColors.backgrndPrimary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: ListView(
            children: [
              SizedBox(height: Size.percentHeight(0.02)),
              _buildHeader(context,Size),
              SizedBox(height: Size.percentHeight(0.03)),
              _buildMeetingSection(Size),
              SizedBox(height: Size.percentHeight(0.03)),
              _buildActionButtons(Size),
               SizedBox(height: Size.percentHeight(0.03)),
              _buildStudentCount(),
               SizedBox(height: Size.percentHeight(0.03)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context,ResponsiveConfig size) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hi ${context.watch<TutorInfoCubit>().state!.name}',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
          ],
        ),
        CircleAvatar(
          backgroundImage:
              NetworkImage(context.watch<TutorInfoCubit>().state!.photoUrl),
          radius: 24,
        ),
      ],
    );
  }

  Widget _buildMeetingSection(ResponsiveConfig size) {
    return Column(
      children: [
        Row(
          children: [
            Icon(Icons.calendar_today, size: 16, color: PColors.iconPrimary),
            Text("UPCOMING MEETS", style: TextStyle(color: PColors.textPrimary)),
            
          ],
        ),
        SizedBox(height: size.percentHeight(0.02)),
        _meetingCard(size),
        SizedBox(height: size.percentHeight(0.02)),
        _meetingCard(size),
        SizedBox(height: size.percentHeight(0.02)),
        Align(
          alignment: Alignment.centerRight,
          child: Text("VIEW ALL >", style: TextStyle(color: PColors.iconPrimary)),
        ),
      ],
    );
  }

  Widget _meetingCard(ResponsiveConfig size) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blueAccent,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const Icon(Icons.video_call, color: Colors.white, size: 36),
          SizedBox(width: size.percentHeight(0.02)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children:  [
                Text("Time ; : 12:00 PM",
                    style: TextStyle(color: Colors.white, fontSize: 14)),
                Text("Type : 1 on 1",
                    style: TextStyle(color: Colors.white, fontSize: 14)),
                SizedBox(height: size.percentHeight(0.02)),
                Text("@JOIN THE MEET",
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildActionButtons(ResponsiveConfig size) {
    return Column(
      children: [
        _coloredButton(
            "Request for New Course Trainer", Colors.orange.shade200),
         SizedBox(height: size.percentHeight(0.03)),
        _coloredButton("STUDENTS COUNT", Colors.pink.shade100),
      ],
    );
  }

  Widget _coloredButton(String text, Color color,) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildStudentCount() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _studentBox("Spoken English", "120",),
        _studentBox("Flutter", "120"),
      ],
    );
  }

  Widget _studentBox(String title, String count,) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: Colors.pink.shade100,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(title,
                style:
                    const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
            const SizedBox(height: 10),
            Text(count,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
