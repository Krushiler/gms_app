import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gms_app/generated/l10n.dart';
import 'package:gms_app/presentation/navigation/app_router.gr.dart';
import 'package:gms_app/presentation/screens/auth/bloc/bloc/auth_bloc.dart';
import 'package:gms_app/presentation/theme/app_colors.dart';
import 'package:gms_app/presentation/widgets/gradient_button.dart';
import 'package:gms_app/presentation/widgets/web_download_button.dart';
import 'package:google_fonts/google_fonts.dart';

enum _AuthMode { login, signup, forgot }

class AuthWidget extends StatefulWidget {
  const AuthWidget({super.key});

  @override
  State<AuthWidget> createState() => _AuthWidgetState();
}

class _AuthWidgetState extends State<AuthWidget> {
  final loginController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();

  bool isPasswordVisible = false;
  _AuthMode mode = _AuthMode.login;
  bool resetSent = false;

  @override
  void dispose() {
    loginController.dispose();
    passwordController.dispose();
    nameController.dispose();
    super.dispose();
  }

  String _title(S s) => switch (mode) {
    _AuthMode.login => s.authWelcomeBack,
    _AuthMode.signup => s.authCreateAccount,
    _AuthMode.forgot => s.authResetPassword,
  };

  String _subtitle(S s) => switch (mode) {
    _AuthMode.login => s.authSubtitleLogin,
    _AuthMode.signup => s.authSubtitleSignup,
    _AuthMode.forgot => s.authSubtitleForgot,
  };

  void _showComingSoon() {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(S.of(context).comingSoon)));
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return MultiBlocListener(
      listeners: [
        BlocListener<AuthBloc, AuthState>(
          listenWhen: (previous, current) => previous.isAuthenticated != current.isAuthenticated,
          listener: (context, state) {
            if (state.isAuthenticated) {
              context.router.replaceAll(const [HomeRoute()]);
            }
          },
        ),
        BlocListener<AuthBloc, AuthState>(
          listenWhen: (previous, current) => previous.error != current.error && current.error != null,
          listener: (context, state) {
            if (state.error != null) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.error!)));
            }
          },
        ),
      ],
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) => Scaffold(
          body: DecoratedBox(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: AppColors.loginGradient,
              ),
            ),
            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: MediaQuery.sizeOf(context).height - MediaQuery.paddingOf(context).vertical,
                  ),
                  child: Column(
                    children: [
                      if (mode != _AuthMode.login)
                        Align(
                          alignment: Alignment.centerLeft,
                          child: TextButton.icon(
                            onPressed: () => setState(() {
                              mode = _AuthMode.login;
                              resetSent = false;
                            }),
                            icon: const Icon(Icons.chevron_left_rounded, size: 20),
                            label: Text(s.back, style: GoogleFonts.dmSans(fontWeight: FontWeight.w500, fontSize: 15)),
                            style: TextButton.styleFrom(foregroundColor: AppColors.primary, padding: EdgeInsets.zero),
                          ),
                        )
                      else
                        const SizedBox(height: 48),
                      const SizedBox(height: 24),
                      _Logo(),
                      const SizedBox(height: 18),
                      Text(_title(s), style: Theme.of(context).textTheme.displaySmall, textAlign: TextAlign.center),
                      const SizedBox(height: 8),
                      Text(_subtitle(s), style: Theme.of(context).textTheme.bodyMedium, textAlign: TextAlign.center),
                      const SizedBox(height: 32),
                      if (mode == _AuthMode.signup)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: TextField(
                            controller: nameController,
                            textInputAction: TextInputAction.next,
                            decoration: InputDecoration(hintText: s.authFullName),
                          ),
                        ),
                      if (mode != _AuthMode.forgot || !resetSent) ...[
                        TextField(
                          controller: loginController,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: mode == _AuthMode.forgot ? TextInputAction.done : TextInputAction.next,
                          decoration: InputDecoration(hintText: s.authEmailOrPhone),
                        ),
                        if (mode != _AuthMode.forgot) ...[
                          const SizedBox(height: 14),
                          TextField(
                            controller: passwordController,
                            obscureText: !isPasswordVisible,
                            textInputAction: TextInputAction.done,
                            onSubmitted: (_) => _submit(state),
                            decoration: InputDecoration(
                              hintText: s.authPassword,
                              suffixIcon: IconButton(
                                onPressed: () => setState(() => isPasswordVisible = !isPasswordVisible),
                                icon: Icon(
                                  isPasswordVisible ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                                  color: AppColors.slate400,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),
                        ],
                        if (mode == _AuthMode.login)
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () => setState(() => mode = _AuthMode.forgot),
                              style: TextButton.styleFrom(
                                foregroundColor: AppColors.primary,
                                visualDensity: VisualDensity.compact,
                              ),
                              child: Text(
                                s.authForgotPassword,
                                style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500),
                              ),
                            ),
                          )
                        else
                          const SizedBox(height: 18),
                        GradientButton(
                          label: switch (mode) {
                            _AuthMode.login => s.authSignIn,
                            _AuthMode.signup => s.authCreateAccountButton,
                            _AuthMode.forgot => s.authSendResetLink,
                          },
                          loading: state.isLoading,
                          onPressed: () => _submit(state),
                        ),
                        if (mode == _AuthMode.login) const WebDownloadOutlineButton(),
                      ] else
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 24),
                          child: Column(
                            children: [
                              const Text('📬', style: TextStyle(fontSize: 48)),
                              const SizedBox(height: 16),
                              Text(s.authCheckInbox, style: Theme.of(context).textTheme.headlineSmall),
                              const SizedBox(height: 8),
                              Text(
                                s.authResetLinkSent(loginController.text),
                                style: Theme.of(context).textTheme.bodyMedium,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _submit(AuthState state) {
    if (state.isLoading) return;
    if (mode == _AuthMode.forgot) {
      setState(() => resetSent = true);
      return;
    }
    if (mode == _AuthMode.signup) {
      _showComingSoon();
      return;
    }
    context.read<AuthBloc>().add(AuthEvent.loginRequested(loginController.text, passwordController.text));
  }
}

class _Logo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      height: 72,
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(color: AppColors.primary.withValues(alpha: 0.35), blurRadius: 32, offset: const Offset(0, 12)),
        ],
      ),
      child: const Icon(Icons.location_on_rounded, color: Colors.white, size: 34),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _SocialButton({required this.label, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: AppColors.border, width: 1.5),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: SizedBox(
          height: 50,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 22, color: AppColors.text),
              const SizedBox(width: 8),
              Text(
                label,
                style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.text),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SwitchLine extends StatelessWidget {
  final String prompt;
  final String action;
  final VoidCallback onTap;

  const _SwitchLine({required this.prompt, required this.action, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(prompt, style: GoogleFonts.inter(fontSize: 14, color: AppColors.muted)),
        TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            foregroundColor: AppColors.primary,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            visualDensity: VisualDensity.compact,
          ),
          child: Text(action, style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }
}
