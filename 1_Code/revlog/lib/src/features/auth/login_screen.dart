import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../core/app_session.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/widgets/components.dart';

/// 오프라인 로컬 로그인. 휴대폰 번호로 1계정을 식별하고 세션을 영속화한다.
/// (실제 서버 인증/OTP 연동은 백엔드 연결 시 교체.)
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phoneCtrl = TextEditingController();
  bool _agree = false;

  @override
  void dispose() {
    _phoneCtrl.dispose();
    super.dispose();
  }

  bool get _canSubmit => _phoneCtrl.text.length >= 10 && _agree;

  Future<void> _signIn() async {
    final digits = _phoneCtrl.text;
    await AppSession.instance.signIn('@revlog_${digits.substring(digits.length - 4)}');
    if (mounted) context.go('/onboarding');
  }

  @override
  Widget build(BuildContext context) {
    return RevScaffold(
      backgroundColor: AppColors.white,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(16)),
                child: const Icon(Icons.check_circle_outline_rounded, color: Colors.white, size: 30),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text('REVLOG', style: Theme.of(context).textTheme.displayLarge?.copyWith(color: AppColors.primary, letterSpacing: 1)),
              const SizedBox(height: AppSpacing.sm),
              const Text('공부의 모든 순간이 포트폴리오가 된다.\n휴대폰 번호로 시작하세요.', style: TextStyle(fontSize: 14, color: AppColors.muted, height: 1.5)),
              const SizedBox(height: AppSpacing.xxl),
              Text('휴대폰 번호', style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: AppSpacing.sm),
              TextField(
                controller: _phoneCtrl,
                keyboardType: TextInputType.phone,
                onChanged: (_) => setState(() {}),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(11)],
                decoration: const InputDecoration(prefixText: '+82  ', hintText: '01012345678'),
              ),
              const SizedBox(height: AppSpacing.md),
              GestureDetector(
                onTap: () => setState(() => _agree = !_agree),
                behavior: HitTestBehavior.opaque,
                child: Row(children: [
                  Icon(_agree ? Icons.check_circle_rounded : Icons.circle_outlined, size: 20, color: _agree ? AppColors.primary : AppColors.subtle),
                  const SizedBox(width: 8),
                  const Expanded(child: Text('서비스 이용약관 및 개인정보 처리방침에 동의합니다. (만 14세 이상)', style: TextStyle(fontSize: 12.5, color: AppColors.muted))),
                ]),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: _canSubmit ? _signIn : null,
                child: const Text('인증하고 시작하기'),
              ),
              const SizedBox(height: AppSpacing.sm),
              const Center(child: Text('휴대폰 OTP로 본인 1계정을 보장합니다.', style: TextStyle(fontSize: 12, color: AppColors.subtle))),
              const SizedBox(height: AppSpacing.md),
            ],
          ),
        ),
      ),
    );
  }
}
