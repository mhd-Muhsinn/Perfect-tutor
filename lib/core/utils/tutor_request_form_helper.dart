import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_admin/core/constants/colors.dart';
import 'package:perfect_admin/core/utils/snackbar_helper.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/blocs/trainer/trainer_request_bloc.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/blocs/trainer/trainer_request_event.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/cubits/image_certificate_cubit.dart';

void submitForm(
    BuildContext context,
    TextEditingController name,
    TextEditingController agec,
    TextEditingController email,
    TextEditingController qualification,
    List<Map<String,dynamic>> selectedCourses) {
  final photo = context.read<PhotoCubit>().state;
  final certificates = context.read<CertificateCubit>().state;

  if (photo == null) {
    showCustomSnackbar(
        context: context,
        message: 'Please upload a profile photo',
        backgroundColor: PColors.error);
    return;
  }

  if (selectedCourses.isEmpty) {
    showCustomSnackbar(
        context: context,
        message: 'Please select at least one course',
        backgroundColor: PColors.error);

    return;
  }
  
  final age = int.tryParse(agec.text.trim());
  context.read<TrainerRequestBloc>().add(
        SubmitTrainerRequestEvent(
          uid: '',
          name: name.text.trim(),
          age: age!,
          email: email.text.trim(),
          qualification: qualification.text.trim(),
          photo: photo,
          certificates: certificates,
          selectedCourses: selectedCourses,
        ),
      );
}
