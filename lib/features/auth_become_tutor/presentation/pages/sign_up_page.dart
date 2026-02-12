import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_admin/core/constants/colors.dart';
import 'package:perfect_admin/core/utils/form_validator.dart';
import 'package:perfect_admin/core/utils/resposive_config.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/blocs/auth/auth_bloc.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/blocs/trainer/trainer_request_bloc.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/blocs/trainer/trainer_request_event.dart';
import 'package:perfect_admin/data/models/trainer_model.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/widgets/bar.dart';
import 'package:perfect_admin/widgets/buttons/custom_button.dart';
import 'package:perfect_admin/widgets/custom_text_form_field.dart';

import '../../../../core/utils/snackbar_helper.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final responsive = ResponsiveConfig(context);
    final authBloc = BlocProvider.of<AuthBloc>(context);
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is Authenticated) {
          context.read<TrainerRequestBloc>().add(LoadCoursesEvent());
          Navigator.pushNamedAndRemoveUntil(
            context,
            '/request',
            (route) => false,
          );
        }
        if (state is AuthenticatedErrors) {
          showCustomSnackbar(
              context: context,
              message: state.message,
              backgroundColor: PColors.error);
        }
      },
      child: Scaffold(
        extendBodyBehindAppBar: true,
        backgroundColor: PColors.backgrndPrimary,
        appBar: AppBar(backgroundColor: Colors.transparent),
        body: SingleChildScrollView(
          child: Column(
            children: [
              SignInUpBar(
                inOrUP: 'SIGN UP',
                description: 'REGISTER TO START LEARNING \nFrom PERFECT',
              ),
              SizedBox(height: responsive.spacingMedium),
              Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: responsive.spacingMedium),
                child: _buildSignUpForm(authBloc, responsive),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSignUpForm(AuthBloc authBloc, ResponsiveConfig responsive) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          SizedBox(height: responsive.spacingLarge),
          _buildNameField(),
          SizedBox(height: responsive.spacingSmall),
          _buildEmailField(),
          SizedBox(height: responsive.spacingSmall),
          _buildPasswordField(),
          SizedBox(height: responsive.spacingSmall),
          _buildConfirmPasswordField(),
          SizedBox(height: responsive.spacingLarge),
          _buildSignUpButton(authBloc),
          SizedBox(height: responsive.spacingSmall),
          _buildOrDivider(),
          SizedBox(height: responsive.spacingSmall),
          _buildLoginText(context),
          SizedBox(height: responsive.spacingSmall),
        ],
      ),
    );
  }

  Widget _buildEmailField() {
    return CustomTextFormField(
      controller: emailController,
      hintText: "Enter Your email",
      prefixIcon: Icons.email,
      validator: (value) {
        return InputValidators.validateEmail(value);
      },
    );
  }

  Widget _buildPasswordField() {
    return CustomTextFormField(
      obscureText: true,
      controller: passwordController,
      hintText: 'Password',
      prefixIcon: Icons.lock,
      validator: (value) {
        return InputValidators.validatePassword(value);
      },
    );
  }

  Widget _buildNameField() {
    return CustomTextFormField(
      controller: nameController,
      hintText: 'Name',
      prefixIcon: Icons.person,
      validator: (value) {
        return InputValidators.validateName(value);
      },
    );
  }

  Widget _buildConfirmPasswordField() {
    return CustomTextFormField(
      obscureText: true,
      controller: confirmPasswordController,
      hintText: 'Confirm Password',
      prefixIcon: Icons.lock_outline,
      validator: (value) {
        if (value != passwordController.text) {
          return 'Passwords do not match';
        }
        return null;
      },
    );
  }

  Widget _buildSignUpButton(AuthBloc authBloc) {
    return CustomButton(
      text: 'Sign Up',
      onPressed: () {
        if (_formKey.currentState!.validate()) {
          final user = TrainerModel(
              email: emailController.text.trim(),
              password: passwordController.text,
              name: nameController.text,
              uid: '');
          context.read<TrainerRequestBloc>().add(LoadCoursesEvent());
          authBloc.add(SignUpEvent(user: user));
        }
      },
    );
  }

  Widget _buildOrDivider() {
    return Text(
      'OR',
      style: TextStyle(
        color: PColors.primary,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildLoginText(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("Already have an account? "),
        TextButton(
          onPressed: () => Navigator.pushNamed(context, '/login'),
          child: Text("Sign In", style: TextStyle(color: PColors.primary)),
        ),
      ],
    );
  }
}
