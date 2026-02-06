import 'package:flutter/material.dart';
import 'package:handz_ds/handz_ds.dart';

import '../controllers/login_controller.dart';

class LoginView extends StatefulWidget {
  final String title;
  final String subtitle;

  const LoginView({super.key, required this.title, required this.subtitle});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final LoginController _controller = LoginController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dsTheme = context.dsTheme;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: dsTheme.background,
        body: ListenableBuilder(
          listenable: _controller,
          builder: (context, _) {
            return SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: DSSpacing.xLarge),
                child: Form(
                  key: _controller.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const DSSpacingBox.xHuge(),
                      DSText.headline1(widget.title, fontWeight: FontWeight.w900),
                      const DSSpacingBox.tertiary(),
                      DSText.body1(widget.subtitle, color: dsTheme.onSurface.withValues(alpha: 0.6)),
                      const DSSpacingBox.huge(),
                      DSTextField(
                        label: 'Email',
                        hintText: 'your@email.com',
                        controller: _controller.emailController,
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: const Icon(Icons.email_outlined),
                        validator: _controller.validateEmail,
                        isEnabled: !_controller.isLoading,
                      ),
                      const DSSpacingBox.secondary(),
                      DSTextField(
                        label: 'Password',
                        hintText: '••••••••',
                        isObscure: true,
                        controller: _controller.passwordController,
                        prefixIcon: const Icon(Icons.lock_outline),
                        validator: _controller.validatePassword,
                        isEnabled: !_controller.isLoading,
                      ),
                      const DSSpacingBox.primary(),
                      Align(
                        alignment: Alignment.centerRight,
                        child: InkWell(
                          onTap: () {},
                          child: DSText.body2(
                            'Forgot Password?',
                            color: dsTheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const DSSpacingBox.xLarge(),
                      DSButton(
                        label: _controller.isLoading ? 'Signing In...' : 'Sign In',
                        isLoading: _controller.isLoading,
                        icon: Icons.login,
                        onPressed: () => _controller.login(context),
                      ),
                      const DSSpacingBox.secondary(),
                      DSButton(
                        label: 'Create Account',
                        variant: DSButtonVariant.secondary,
                        isDisabled: _controller.isLoading,
                        onPressed: () {},
                      ),
                      const DSSpacingBox.huge(),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
