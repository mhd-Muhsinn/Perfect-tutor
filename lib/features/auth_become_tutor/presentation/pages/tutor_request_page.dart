import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:perfect_admin/core/constants/colors.dart';
import 'package:perfect_admin/core/constants/sizes.dart';
import 'package:perfect_admin/core/utils/form_validator.dart';
import 'package:perfect_admin/core/utils/resposive_config.dart';
import 'package:perfect_admin/core/utils/snackbar_helper.dart';
import 'package:perfect_admin/core/utils/tutor_request_form_helper.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/blocs/trainer/trainer_request_bloc.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/blocs/trainer/trainer_request_event.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/blocs/trainer/trainer_request_state.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/cubits/image_certificate_cubit.dart';
import 'package:perfect_admin/data/cubits/tutor_info_cubit.dart';
import 'package:perfect_admin/features/auth_become_tutor/data/repositories/firebase_services.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/widgets/bar.dart';
import 'package:perfect_admin/widgets/buttons/custom_button.dart';
import 'package:perfect_admin/widgets/custom_text_form_field.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/widgets/waiting_for_approval_widget.dart';

class TrainerRequestScreen extends StatelessWidget {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _ageController = TextEditingController();
  final _qualificationController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final List<Map<String, dynamic>> selectedCourses = [];

  TrainerRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = ResponsiveConfig(context);
    return Scaffold(
      backgroundColor: PColors.backgrndPrimary,
      body: BlocConsumer<TrainerRequestBloc, TrainerRequestState>(
        listener: (context, state) {
          if (state is ApprovedTrainer) {
            Navigator.pushNamedAndRemoveUntil(
                context, '/home', (route) => false);
          }

          if (state is TrainerRequestSuccess) {
            showCustomSnackbar(
                context: context,
                message: 'Request Submited wait for Approval...',
                backgroundColor: PColors.succes);
          }
          if (state is TrainerRequestFailure) {
            showCustomSnackbar(
                context: context,
                message: state.message,
                backgroundColor: PColors.error);
          }
        },
        builder: (context, state) {
          if (state is TrainerRequestSuccess || state is NotApprovedTrainer) {
            return WaitingForApprovalWidget();
          }
          if (state is TrainerRequestSubmitted) {
            return Center(
              child: Text(state.message),
            );
          }
          if (state is TrainerRequestCoursesLoaded) {
            return SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SignInUpBar(
                      inOrUP: "Become a Tutor",
                      description: "Submit your details and wait for approval",
                    ),
                    SizedBox(height: size.spacingSmall),
                    Align(
                      alignment: Alignment.center,
                      child: _buildPhotoUploadSection(context),
                    ),
                    SizedBox(height: size.spacingSmall),
                    _buildPersonalDetailsSection(context, size),
                    SizedBox(height: size.spacingSmall),
                    _buildCertificatesSection(context),
                    SizedBox(height: size.spacingSmall),
                    _buildCoursesSection(state.courses, context),
                    SizedBox(height: size.spacingSmall),
                    Center(
                      child: CustomButton(
                          text: "Submit Request",
                          onPressed: () {
                            if (Validator.checkFormValid(_formKey)) {
                              submitForm(
                                  context,
                                  _nameController,
                                  _ageController,
                                  _emailController,
                                  _qualificationController,
                                  selectedCourses);
                            }
                          }),
                    ),
                    SizedBox(height: size.spacingMedium),
                  ],
                ),
              ),
            );
          }

          if (state is TrainerRequestLoading) {
            return Center(
                child: CircularProgressIndicator(color: PColors.primary));
          }
          return Center(
              child: CircularProgressIndicator(color: PColors.primary));
        },
      ),
    );
  }

  Widget _buildPhotoUploadSection(BuildContext context) {
    return BlocBuilder<PhotoCubit, File?>(
      builder: (context, photo) {
        return Column(
          children: [
            Text("Add your Photo",
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () async {
                final result =
                    await FilePicker.platform.pickFiles(type: FileType.image);
                if (result != null) {
                  context
                      .read<PhotoCubit>()
                      .updatePhoto(File(result.files.first.path!));
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: PColors.grey, width: 2),
                ),
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: PColors.grey[200],
                  backgroundImage: photo != null ? FileImage(photo) : null,
                  child: photo == null
                      ? const Icon(Icons.add_a_photo,
                          size: 40, color: Colors.grey)
                      : null,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildPersonalDetailsSection(
      BuildContext context, ResponsiveConfig size) {
    return Padding(
      padding: EdgeInsets.only(
          left: PSizes.defaultSpace, right: PSizes.defaultSpace),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          CustomTextFormField(
              controller: _nameController,
              hintText: "Full Name",
              prefixIcon: Icons.person,
              validator: (value) => InputValidators.validateName(value)),
          SizedBox(height: size.spacingSmall),
          CustomTextFormField(
            controller: _ageController,
            hintText: "Age",
            prefixIcon: Icons.cake,
            keyboardType: TextInputType.number,
            validator: (value) {
              return InputValidators.validateAge(value);
            },
          ),
          SizedBox(height: size.spacingSmall),
          CustomTextFormField(
            controller: _emailController,
            hintText: "Email Address",
            prefixIcon: Icons.email,
            keyboardType: TextInputType.emailAddress,
            validator: (value) {
              return InputValidators.validateEmail(value);
            },
          ),
          SizedBox(height: size.spacingSmall),
          CustomTextFormField(
            controller: _qualificationController,
            hintText: "Qualification",
            prefixIcon: Icons.school,
            validator: (value) =>
                InputValidators.validateRequired(value,fieldName: "Qualification")
          ),
        ],
      ),
    );
  }

  Widget _buildCertificatesSection(BuildContext context) {
    return BlocBuilder<CertificateCubit, List<File>>(
      builder: (context, certificates) {
        return Padding(
          padding: EdgeInsets.only(
              left: PSizes.defaultSpace, right: PSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Certificates",
                  style: Theme.of(context).textTheme.titleMedium),
              SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  GestureDetector(
                    onTap: () async {
                      final result = await FilePicker.platform
                          .pickFiles(type: FileType.image, allowMultiple: true);
                      if (result != null) {
                        final files =
                            result.paths.map((path) => File(path!)).toList();
                        context.read<CertificateCubit>().addCertificates(files);
                      }
                    },
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        border: Border.all(color: PColors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.add, size: 30),
                          Text("Add", style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                  ),
                  ...certificates.map((file) => Stack(
                        children: [
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Image.file(file, fit: BoxFit.cover),
                          ),
                          Positioned(
                            right: 0,
                            top: 0,
                            child: IconButton(
                              icon: const Icon(Icons.close, size: 16),
                              onPressed: () {
                                context
                                    .read<CertificateCubit>()
                                    .removeCertificate(file);
                              },
                            ),
                          )
                        ],
                      )),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

 Widget _buildCoursesSection(
    List<Map<String, dynamic>> courses, BuildContext context) {
  return Padding(
    padding: EdgeInsets.only(
        left: PSizes.defaultSpace, right: PSizes.defaultSpace),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Select Courses You Can Teach",
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),

        Container(
          decoration: BoxDecoration(
            color: PColors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                  color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
            ],
          ),
          child: ExpansionTile(
            title: Text("Select Courses",
                style: TextStyle(color: PColors.textPrimary)),
            iconColor: PColors.primary,
            collapsedIconColor: PColors.primary,
            children: courses
                .map((course) => Container(
                      color: PColors.white,
                      child: CheckboxListTile(
                        contentPadding:
                            const EdgeInsets.symmetric(horizontal: 16),
                        title: Text(course["name"]!),
                        value: selectedCourses
                            .any((c) => c["id"] == course["id"]), // ✅ check by id
                        onChanged: (val) {
                          if (val == true) {
                            selectedCourses.add(course);
                          } else {
                            selectedCourses.removeWhere(
                                (c) => c["id"] == course["id"]);
                          }
                          (context as Element).markNeedsBuild();
                        },
                      ),
                    ))
                .toList(),
          ),
        ),
      ],
    ),
  );
}

}
