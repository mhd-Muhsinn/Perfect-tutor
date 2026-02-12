import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_admin/core/constants/colors.dart';
import 'package:perfect_admin/core/utils/form_validator.dart';
import 'package:perfect_admin/core/utils/snackbar_helper.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/blocs/auth/auth_bloc.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/blocs/trainer/trainer_request_bloc.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/blocs/trainer/trainer_request_event.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/blocs/trainer/trainer_request_state.dart';
import 'package:perfect_admin/data/cubits/tutor_info_cubit.dart';

class LogInPage extends StatefulWidget {
  const LogInPage({super.key});

  @override
  State<LogInPage> createState() => _LogInPageState();
}

class _LogInPageState extends State<LogInPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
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
        backgroundColor: PColors.primary, 
        body: Stack(
          children: [
            // Background decorative circles
            Positioned(
              top: -50,
              right: -50,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: PColors.white.withOpacity(0.1),
                ),
              ),
            ),
            Positioned(
              bottom: -100,
              left: -80,
              child: Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: PColors.white.withOpacity(0.1),
                ),
              ),
            ),
            
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),
                      
                      // "HELLO SIGN IN" Text
                      Text(
                        "HELLO SIGN IN",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: PColors.white,
                          letterSpacing: 1.2,
                        ),
                      ),
                      
                      const SizedBox(height: 40),
                      
                      // White curved card
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: PColors.white,
                          borderRadius: BorderRadius.circular(40),
                          boxShadow: [
                            BoxShadow(
                              color: PColors.textPrimary.withOpacity(0.1),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(32.0),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                // // Email Field
                                // TextFormField(
                                //   controller: emailController,
                                //   keyboardType: TextInputType.emailAddress,
                                //   style: TextStyle(
                                //     fontSize: 14,
                                //     color: Colors.grey[700],
                                //   ),
                                //   decoration: InputDecoration(
                                //     hintText: "JohnDoe@gmail.com",
                                //     hintStyle: TextStyle(
                                //       color: Colors.grey[400],
                                //       fontSize: 14,
                                //     ),
                                //     prefixIcon: Icon(
                                //       Icons.email_outlined,
                                //       color: Colors.grey[400],
                                //       size: 20,
                                //     ),
                                //     suffixIcon: Icon(
                                //       Icons.check,
                                //       color: const Color(0xFF00BCD4),
                                //       size: 20,
                                //     ),
                                //     border: InputBorder.none,
                                //     enabledBorder: UnderlineInputBorder(
                                //       borderSide: BorderSide(
                                //         color: Colors.grey[300]!,
                                //         width: 1,
                                //       ),
                                //     ),
                                //     focusedBorder: UnderlineInputBorder(
                                //       borderSide: BorderSide(
                                //         color: const Color(0xFF00BCD4),
                                //         width: 2,
                                //       ),
                                //     ),
                                //     contentPadding: const EdgeInsets.symmetric(
                                //       vertical: 12,
                                //     ),
                                //   ),
                                //   validator: (value) {
                                //     return InputValidators.validateEmail(value);
                                //   },
                                // ),
                                
                                const SizedBox(height: 24),
                                
                                // Password Field
                                // TextFormField(
                                //   controller: passwordController,
                                //   obscureText: _obscurePassword,
                                //   style: TextStyle(
                                //     fontSize: 14,
                                //     color: Colors.grey[700],
                                //   ),
                                //   decoration: InputDecoration(
                                //     hintText: "Password",
                                //     hintStyle: TextStyle(
                                //       color: Colors.grey[400],
                                //       fontSize: 14,
                                //     ),
                                //     prefixIcon: Icon(
                                //       Icons.lock_outline,
                                //       color: Colors.grey[400],
                                //       size: 20,
                                //     ),
                                //     suffixIcon: IconButton(
                                //       icon: Icon(
                                //         _obscurePassword 
                                //             ? Icons.visibility_outlined 
                                //             : Icons.visibility_off_outlined,
                                //         color: Colors.grey[400],
                                //         size: 20,
                                //       ),
                                //       onPressed: () {
                                //         setState(() {
                                //           _obscurePassword = !_obscurePassword;
                                //         });
                                //       },
                                //     ),
                                //     border: InputBorder.none,
                                //     enabledBorder: UnderlineInputBorder(
                                //       borderSide: BorderSide(
                                //         color: Colors.grey[300]!,
                                //         width: 1,
                                //       ),
                                //     ),
                                //     focusedBorder: UnderlineInputBorder(
                                //       borderSide: BorderSide(
                                //         color: const Color(0xFF00BCD4),
                                //         width: 2,
                                //       ),
                                //     ),
                                //     contentPadding: const EdgeInsets.symmetric(
                                //       vertical: 12,
                                //     ),
                                //   ),
                                //   validator: (value) {
                                //     return InputValidators.validatePassword(value);
                                //   },
                                // ),
                                
                                const SizedBox(height: 8),
                                
                                // Forgot Password
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: TextButton(
                                    onPressed: () {
                                      _showForgotPasswordDialog(context, authbloc);
                                    },
                                    style: TextButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      minimumSize: Size.zero,
                                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    ),
                                    child: Text(
                                      "Forgot password?",
                                      style: TextStyle(
                                        color: PColors.primary,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ),
                                
                                const SizedBox(height: 32),
                                
                                // Sign In Button
                                BlocBuilder<AuthBloc, AuthState>(
                                  builder: (context, state) {
                                    final isLoading = state is AuthLoading;
                                    
                                    return Container(
                                      height: 50,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                             PColors.containerBackground,                                           
                                           PColors.primary
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(25),
                                        boxShadow: [
                                          BoxShadow(
                                            color: const Color(0xFF00BCD4).withOpacity(0.3),
                                            blurRadius: 15,
                                            offset: const Offset(0, 8),
                                          ),
                                        ],
                                      ),
                                      child: Material(
                                        color: Colors.transparent,
                                        child: InkWell(
                                          borderRadius: BorderRadius.circular(25),
                                          onTap: isLoading ? null : () {
                                            if (_formKey.currentState!.validate()) {
                                              final email = emailController.text.trim();
                                              final password = passwordController.text.trim();
                                              authbloc.add(SignInEvent(
                                                email: email, 
                                                password: password
                                              ));
                                            }
                                          },
                                          child: Center(
                                            child: isLoading
                                                ? SizedBox(
                                                    height: 24,
                                                    width: 24,
                                                    child: CircularProgressIndicator(
                                                      strokeWidth: 2.5,
                                                      valueColor: AlwaysStoppedAnimation<Color>(
                                                        Colors.white
                                                      ),
                                                    ),
                                                  )
                                                : Text(
                                                    "SIGN IN",
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 16,
                                                      fontWeight: FontWeight.bold,
                                                      letterSpacing: 1.2,
                                                    ),
                                                  ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                                
                                const SizedBox(height: 24),
                                
                                // Don't have account / Sign up
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Don't have account? ",
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 14,
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      style: TextButton.styleFrom(
                                        padding: EdgeInsets.zero,
                                        minimumSize: Size.zero,
                                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                      ),
                                      child: Text(
                                        "Sign up",
                                        style: TextStyle(
                                          color: const Color(0xFF00BCD4),
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showForgotPasswordDialog(BuildContext context, AuthBloc authbloc) {
    final dialogFormKey = GlobalKey<FormState>();
    final dialogEmailController = TextEditingController();

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext dialogContext) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          elevation: 0,
          backgroundColor: Colors.transparent,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(28.0),
              child: Form(
                key: dialogFormKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Icon
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: PColors.primary.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.lock_reset,
                        size: 48,
                        color: PColors.primary,
                      ),
                    ),
                    const SizedBox(height: 24),
                    
                    // Title
                    Text(
                      "Forgot Password?",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[800],
                      ),
                    ),
                    const SizedBox(height: 12),
                    
                    // Description
                    Text(
                      "Enter your email and we'll send you a reset link.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 24),
                    
                    // Email Field
                    TextFormField(
                      controller: dialogEmailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        hintText: "Enter your email",
                        hintStyle: TextStyle(color: Colors.grey[400]),
                        prefixIcon: Icon(
                          Icons.email_outlined, 
                          color: const Color(0xFF00BCD4)
                        ),
                        filled: true,
                        fillColor: Colors.grey[50],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey[200]!),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: const Color(0xFF00BCD4),
                            width: 2,
                          ),
                        ),
                      ),
                      validator: (value) {
                        return InputValidators.validateEmail(value);
                      },
                    ),
                    const SizedBox(height: 28),
                    
                    // Buttons
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Navigator.pop(dialogContext),
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(color: Colors.grey[300]!),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),
                            child: Text(
                              "Cancel",
                              style: TextStyle(
                                color: Colors.grey[700],
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              if (dialogFormKey.currentState!.validate()) {
                                authbloc.add(ForgotPasswordEvent(
                                  email: dialogEmailController.text.trim(),
                                ));
                                Navigator.pop(dialogContext);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      "Password reset link sent to your email"
                                    ),
                                    backgroundColor: Colors.green,
                                    behavior: SnackBarBehavior.floating,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF00BCD4),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),
                            child: Text(
                              "Reset",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}