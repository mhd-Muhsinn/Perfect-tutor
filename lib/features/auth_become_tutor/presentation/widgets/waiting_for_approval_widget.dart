import 'package:animated_icon/animated_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_admin/core/constants/colors.dart';
import 'package:perfect_admin/core/utils/resposive_config.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/blocs/trainer/trainer_request_bloc.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/blocs/trainer/trainer_request_event.dart';
import 'package:perfect_admin/features/profile/presentation/widgets/profile_icon.dart';

class WaitingForApprovalWidget extends StatelessWidget {
  const WaitingForApprovalWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final responsive = ResponsiveConfig(context);
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: PColors.backgrndPrimary,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Pending Approval",
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
          
        ),
        automaticallyImplyLeading: false,
        backgroundColor: PColors.backgrndPrimary,
        elevation: 0,
        actions: [ProfileIcon()],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: responsive.percentWidth(0.05), // 5% of screen width
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                  height:
                      responsive.percentHeight(0.05)), // 5% of screen height

              Container(
                width: responsive.percentWidth(0.5), // 50% of screen width
                height: responsive.percentWidth(0.5),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: PColors.primary.withOpacity(0.1),
                ),
                child: Center(
                  child: Transform.scale(
                    scale: 8.0,
                    child: AnimateIcon(
                      onTap: () {},
                      iconType: IconType.continueAnimation,
                      color: PColors.primary,
                      animateIcon: AnimateIcons.clock,
                    ),
                  ),
                ),
              ),
              SizedBox(height: responsive.spacingLarge),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: responsive.percentWidth(0.02),
                    height: responsive.percentWidth(0.02),
                    decoration: BoxDecoration(
                      color: PColors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: responsive.spacingMedium),
                  Text(
                    'Profile Under Review',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: responsive.spacingMedium),
                  Container(
                    width: responsive.percentWidth(0.02),
                    height: responsive.percentWidth(0.02),
                    decoration: BoxDecoration(
                      color: PColors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
              SizedBox(height: responsive.spacingLarge),
              Card(
                elevation: 2,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: EdgeInsets.all(responsive.spacingMedium),
                  child: Column(
                    children: [
                      Text(
                        "We've received your trainer application",
                        style: theme.textTheme.bodyLarge,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: responsive.spacingSmall),
                      Text(
                        "Our team is reviewing your profile.You'll redirect to home screen once approved.",
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.textTheme.bodyMedium?.color
                              ?.withOpacity(0.7),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: responsive.spacingLarge),
              _buildStatusTimeline(responsive, theme),
              SizedBox(height: responsive.spacingMedium),
              OutlinedButton(
                onPressed: () {
                  context.read<TrainerRequestBloc>().add(checkApprovedTrainerEvent());
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: PColors.primary),
                  padding: EdgeInsets.symmetric(
                    horizontal: responsive.percentWidth(0.08),
                    vertical: responsive.spacingMedium,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'Check Status',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: PColors.primary,
                  ),
                ),
              ),
              SizedBox(height: responsive.spacingMedium),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusTimeline(ResponsiveConfig responsive, ThemeData theme) {
    return Column(
      children: [
        _buildTimelineItem(
          responsive,
          theme,
          icon: Icons.check_circle,
          text: "Application Submitted",
          isCompleted: true,
        ),
        _buildTimelineConnector(responsive),
        _buildTimelineItem(
          responsive,
          theme,
          icon: Icons.access_time,
          text: "Under Review",
          isActive: true,
        ),
        _buildTimelineConnector(responsive),
        _buildTimelineItem(
          responsive,
          theme,
          icon: Icons.pending_actions,
          text: "Approval Decision",
        ),
      ],
    );
  }

  Widget _buildTimelineItem(
    ResponsiveConfig responsive,
    ThemeData theme, {
    required IconData icon,
    required String text,
    bool isCompleted = false,
    bool isActive = false,
  }) {
    return Row(
      children: [
        Container(
          width: responsive.percentWidth(0.1),
          height: responsive.percentWidth(0.1),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isCompleted
                ? PColors.primary
                : isActive
                    ? PColors.primary.withOpacity(0.5)
                    : theme.disabledColor,
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: responsive.percentWidth(0.06),
          ),
        ),
        SizedBox(width: responsive.spacingMedium),
        Text(
          text,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            color: isActive
                ? theme.colorScheme.onBackground
                : theme.colorScheme.onBackground.withOpacity(0.6),
          ),
        ),
      ],
    );
  }

  Widget _buildTimelineConnector(ResponsiveConfig responsive) {
    return Padding(
      padding: EdgeInsets.only(
        left: responsive.percentWidth(0.05),
        top: 2,
        bottom: 2,
      ),
      child: Container(
        width: 2,
        height: responsive.percentHeight(0.02),
        color: PColors.primary.withOpacity(0.3),
      ),
    );
  }
}
