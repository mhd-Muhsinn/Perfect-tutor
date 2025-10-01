import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_admin/core/constants/sizes.dart';
import 'package:perfect_admin/core/utils/form_validator.dart';
import 'package:perfect_admin/core/utils/resposive_config.dart';
import 'package:perfect_admin/core/utils/snackbar_helper.dart';
import 'package:perfect_admin/data/blocs/auth/auth_bloc.dart';
import 'package:perfect_admin/core/constants/colors.dart';
import 'package:perfect_admin/data/blocs/trainer/trainer_request_bloc.dart';
import 'package:perfect_admin/data/blocs/trainer/trainer_request_event.dart';
import 'package:perfect_admin/data/blocs/trainer/trainer_request_state.dart';
import 'package:perfect_admin/data/cubits/tutor_info_cubit.dart';
import 'package:perfect_admin/widgets/buttons/custom_button.dart';
import 'package:perfect_admin/widgets/custom_text_form_field.dart';
import 'package:perfect_admin/widgets/logos/app_logo.dart';

class LogInPage extends StatelessWidget {
  LogInPage({super.key});

  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = ResponsiveConfig(context);
    final authbloc = BlocProvider.of<AuthBloc>(context);
    return BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is Authenticated) {
            context.read<TutorInfoCubit>().setUser(state.info!);

            final sstate = context.read<TrainerRequestBloc>().state;

            if (sstate is ApprovedTrainer) {
              Navigator.pushNamedAndRemoveUntil(
                  context, '/home', (route) => false);
            } else {
              context
                  .read<TrainerRequestBloc>()
                  .add(TrainerRequestSubmittedCheck());

              Navigator.pushNamedAndRemoveUntil(
                  context, '/request', (route) => false);
            }
          }
          if (state is AuthenticatedErrors) {
            showCustomSnackbar(context: context, message: state.message);
          }
        },
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
          ),
          backgroundColor: PColors.backgrndPrimary,
          body: Form(
            key: _formKey,
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: PSizes.defaultSpace),
              child: Column(
                children: [
                  SizedBox(
                    height: size.spacingLarge,
                  ),
                  AppLogo(
                    width: 200,
                    height: 200,
                  ),
                  SizedBox(height: size.spacingLarge),
                  Align(alignment: Alignment.centerLeft, child: _LoginText()),
                  SizedBox(height: size.spacingMedium),
                  _emailField(),
                  SizedBox(height: size.spacingSmall),
                  _passwordField(),
                  SizedBox(height: size.spacingLarge),
                  _signInButton(context, authbloc),
                  SizedBox(height: size.spacingSmall),
                  _buildRegisterRow(context)
                ],
              ),
            ),
          ),
        ));
  }

  Widget _emailField() {
    return CustomTextFormField(
      controller: emailController,
      hintText: "Email",
      prefixIcon: Icons.email,
      validator: (value) {
       return InputValidators.validateEmail(value);
      },
    );
  }

  Widget _passwordField() {
    return CustomTextFormField(
      controller: passwordController,
      hintText: "Password",
      prefixIcon: Icons.lock,
      obscureText: true,
      validator: (value) {
       return InputValidators.validatePassword(value);
      },
    );
  }

  Widget _signInButton(BuildContext context, AuthBloc authbloc) {
    return CustomButton(
      text: "Sign In",
      onPressed: () {
        if (_formKey.currentState!.validate()) {
          final email = emailController.text.trim();
          final password = passwordController.text.trim();
          authbloc.add(SignInEvent(email: email, password: password));
        }
      },
    );
  }
}

Widget _LoginText() {
  return Container(
    child: Text("Login into your account!!",
        style: TextStyle(
            fontSize: PSizes.fontSizeMd, fontWeight: FontWeight.bold)),
  );
}

Widget _buildRegisterRow(BuildContext context) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      const Text("Not a Trainer?"),
      TextButton(
        onPressed: () => Navigator.pop(context),
        child:
            Text("Become a Trainer", style: TextStyle(color: PColors.primary)),
      ),
    ],
  );
}
