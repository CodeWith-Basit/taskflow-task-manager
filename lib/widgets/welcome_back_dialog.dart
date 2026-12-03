import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:taskflow/theme/app_colors.dart';

class WelcomeBackDialog {
  /// Shows the Welcome dialog and returns the selected tab index
  /// (`0` for Dashboard/Home, `3` for Profile). Auto-navigates to `0` after 5s.
  static Future<int> show(
    BuildContext context, {
    bool isNewUser = false,
    String? userName,
    String? userEmail,
  }) async {
    final result = await showDialog<int>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => _WelcomeBackDialogContent(
        isNewUser: isNewUser,
        userName: userName,
        userEmail: userEmail,
        onSelectTab: (tabIndex) {
          if (Navigator.of(dialogContext).canPop()) {
            Navigator.of(dialogContext).pop(tabIndex);
          }
        },
      ),
    );
    return result ?? 0;
  }
}

class _WelcomeBackDialogContent extends StatefulWidget {
  final bool isNewUser;
  final String? userName;
  final String? userEmail;
  final ValueChanged<int> onSelectTab;

  const _WelcomeBackDialogContent({
    required this.isNewUser,
    this.userName,
    this.userEmail,
    required this.onSelectTab,
  });

  @override
  State<_WelcomeBackDialogContent> createState() =>
      _WelcomeBackDialogContentState();
}

class _WelcomeBackDialogContentState extends State<_WelcomeBackDialogContent> {
  int _secondsLeft = 5;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsLeft <= 1) {
        timer.cancel();
        widget.onSelectTab(0);
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _getFullName() {
    final passed = widget.userName?.trim();
    if (passed != null && passed.isNotEmpty) return passed;
    final name = FirebaseAuth.instance.currentUser?.displayName?.trim();
    if (name == null || name.isEmpty) return 'TaskFlow User';
    return name;
  }

  String _getFirstName() {
    final name = _getFullName();
    return name.split(' ').first;
  }

  String _getEmail() {
    final passed = widget.userEmail?.trim();
    if (passed != null && passed.isNotEmpty) return passed;
    return FirebaseAuth.instance.currentUser?.email ?? 'user@example.com';
  }

  @override
  Widget build(BuildContext context) {
    final firstName = _getFirstName();
    final fullName = _getFullName();
    final email = _getEmail();

    return Dialog(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 22),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 24, 22, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Green Check Circle inside Soft Lavender Halo
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF6F4FE),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFFECE7FC),
                      width: 1.5,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: const BoxDecoration(
                      color: Color(0xFF10B981),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_rounded,
                      color: Colors.white,
                      size: 26,
                    ),
                  ),
                ),
                const Positioned(
                  right: -2,
                  top: -2,
                  child: Icon(
                    Icons.auto_awesome,
                    size: 18,
                    color: AppColors.primaryDark,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Signed In Pill
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFF6F4FE),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFE7E2FA)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      color: Color(0xFF10B981),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    widget.isNewUser ? 'Account Created' : 'Signed In',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryDark,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Welcome Title
            Text(
              widget.isNewUser
                  ? 'Welcome, $firstName!'
                  : 'Welcome back, $firstName!',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),

            // Subtitle
            Text(
              widget.isNewUser
                  ? 'Your personal workspace is created and ready. Start capturing your first tasks!'
                  : 'Your tasks, focus streaks, and calendar are synced and ready.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 13.5,
                height: 1.45,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 18),

            // User Account & Synced Workspace Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFFAF9FE),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFEDEAF7)),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          color: Color(0xFFEDE9FE),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.person_outline_rounded,
                          color: AppColors.primaryDark,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              fullName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.inter(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              email,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.cloud_done_rounded,
                        color: Color(0xFF10B981),
                        size: 22,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Divider(height: 1, color: Color(0xFFEDEAF7)),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Synced workspace',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      Text(
                        'Cloud active • Ready',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Go to Dashboard Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  _timer?.cancel();
                  widget.onSelectTab(0);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryDark,
                  foregroundColor: Colors.white,
                  elevation: 3,
                  shadowColor: AppColors.primary.withValues(alpha: 0.35),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Go to Dashboard',
                      style: GoogleFonts.inter(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward_rounded, size: 18),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),

            // View Profile Button
            SizedBox(
              width: double.infinity,
              height: 46,
              child: TextButton(
                onPressed: () {
                  _timer?.cancel();
                  widget.onSelectTab(3);
                },
                style: TextButton.styleFrom(
                  backgroundColor: const Color(0xFFF3F4F8),
                  foregroundColor: AppColors.textPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  'View Profile',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // 5-second auto-navigation countdown
            Text(
              'Opening Dashboard in ${_secondsLeft}s...',
              style: GoogleFonts.inter(
                fontSize: 11.5,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
