import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fruithub/core/utils/app_colors.dart';
import 'package:fruithub/core/utils/app_images.dart';
import 'package:fruithub/core/utils/app_text_styles.dart';
import 'package:fruithub/core/widgets/custom_button.dart';
import 'package:fruithub/features/Home/presentation/views/HomeView.dart';
import 'package:fruithub/features/auth/presentation/cubits/signin_cubit/signin_cubit.dart';
import 'package:fruithub/features/auth/presentation/views/signup_view.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

Widget signInViewBodyBlocConsumer() {
  return const _SignInViewBodyBlocConsumer();
}

class _SignInViewBodyBlocConsumer extends StatefulWidget {
  const _SignInViewBodyBlocConsumer();

  @override
  State<_SignInViewBodyBlocConsumer> createState() =>
      _SignInViewBodyBlocConsumerState();
}

class _SignInViewBodyBlocConsumerState
    extends State<_SignInViewBodyBlocConsumer> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void signInWithEmailAndPassword(BuildContext context) {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text(
              '\u0645\u0646 \u0641\u0636\u0644\u0643 \u0627\u0643\u062a\u0628 \u0627\u0644\u0628\u0631\u064a\u062f \u0648\u0643\u0644\u0645\u0629 \u0627\u0644\u0645\u0631\u0648\u0631',
            ),
          ),
        );
      return;
    }

    context.read<SigninCubit>().signin(email, password);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SigninCubit, SigninState>(
    listener: (context, state) {
      if (state is SigninSuccess) {
        Navigator.pushReplacementNamed(context, HomeView.routeName);
      } else if (state is SigninFailure) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(state.message)));
      }
    },
    builder: (context, state) {
      return ModalProgressHUD(
        inAsyncCall: state is SigninLoading ? true : false,
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight:
                    MediaQuery.of(context).size.height -
                    MediaQuery.of(context).padding.top,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 20),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(
                          Icons.arrow_forward_ios,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                    Center(
                      child: SvgPicture.asset(Assets.resourceImageLogo, height: 80),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'تسجيل الدخول',
                      style: TextStyles.bold28.copyWith(
                        color: AppColors.primaryColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'مرحبًا بعودتك! قم بتسجيل الدخول للمتابعة',
                      style: TextStyles.regular16.copyWith(
                        color: const Color(0xFF4E5456),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    TextFormField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        hintText: 'البريد الإلكتروني',
                        hintStyle: TextStyles.regular16.copyWith(
                          color: const Color(0xFF949D9E),
                        ),
                        prefixIcon: const Icon(Icons.email_outlined),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: 'كلمة المرور',
                        hintStyle: TextStyles.regular16.copyWith(
                          color: const Color(0xFF949D9E),
                        ),
                        prefixIcon: const Icon(Icons.lock_outline),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          'نسيت كلمة المرور؟',
                          style: TextStyles.semiBold16.copyWith(
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    CustomButton(
                      onPressed: () => signInWithEmailAndPassword(context),
                      text: 'تسجيل الدخول',
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Expanded(child: Divider()),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Text(
                            'أو',
                            style: TextStyles.regular16.copyWith(
                              color: const Color(0xFF949D9E),
                            ),
                          ),
                        ),
                        const Expanded(child: Divider()),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: () {
                            context.read<SigninCubit>().signInWithGoogle();
                          },
                          icon: SvgPicture.asset(Assets.resourceImageGoogleIcon),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: SvgPicture.asset(Assets.resourceImageApplIcon),
                        ),
                        const SizedBox(width: 16),
                        IconButton(
                          onPressed: () {
                            context.read<SigninCubit>().signInWithFacebook();
                          },
                          icon: SvgPicture.asset(Assets.resourceImageFacebookIcon),
                        ),
                        const SizedBox(width: 16),
                        IconButton(
                          tooltip: 'GitHub',
                          onPressed: () {
                            context.read<SigninCubit>().signInWithGithub();
                          },
                          icon: SvgPicture.asset(
                            Assets.resourceImageGithubIcon,
                            width: 28,
                            height: 28,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'ليس لديك حساب؟',
                          style: TextStyles.regular16.copyWith(
                            color: const Color(0xFF4E5456),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, SignupView.routeName);
                          },
                          child: Text(
                            'إنشاء حساب',
                            style: TextStyles.semiBold16.copyWith(
                              color: AppColors.primaryColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
    );
  }
}
