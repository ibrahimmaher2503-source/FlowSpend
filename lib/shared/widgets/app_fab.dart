import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_shadows.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';

class AppFab extends StatefulWidget {
  const AppFab({super.key});

  @override
  State<AppFab> createState() => _AppFabState();
}

class _AppFabState extends State<AppFab> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _expandAnimation;
  bool _isOpen = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      value: _isOpen ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 250),
      vsync: this,
    );
    _expandAnimation = CurvedAnimation(
      curve: Curves.easeOutBack,
      reverseCurve: Curves.easeIn,
      parent: _controller,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      _isOpen = !_isOpen;
      if (_isOpen) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200, // accommodate expanded state
      width: 200,
      child: Stack(
        alignment: Alignment.bottomCenter,
        clipBehavior: Clip.none,
        children: [
          // Expanded Items
          ..._buildExpandedItems(),

          // Main FAB
          GestureDetector(
            onTap: _toggle,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 56,
              height: 56,
              margin: const EdgeInsets.only(bottom: 16), // Docked margin
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.primaryLight],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: _isOpen ? [] : AppShadows.purpleGlow,
              ),
              child: RotationTransition(
                turns: Tween<double>(begin: 0.0, end: 0.125)
                    .animate(_controller), // 45 degrees
                child: const Icon(
                  Icons.add_rounded,
                  color: AppColors.textPrimary,
                  size: 32,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildExpandedItems() {
    return [
      _buildSubButton(
        label: AppStrings.expense,
        icon: Icons.money_off_rounded,
        angle: -3.14159 / 2 * 1.5, // 10:30 position
        index: 0,
        color: AppColors.danger,
      ),
      _buildSubButton(
        label: AppStrings.scanReceipt,
        icon: Icons.document_scanner_rounded,
        angle: -3.14159 / 2, // 12:00 position
        index: 1,
        color: AppColors.primaryLight,
      ),
      _buildSubButton(
        label: AppStrings.income,
        icon: Icons.attach_money_rounded,
        angle: -3.14159 / 2 * 0.5, // 1:30 position
        index: 2,
        color: AppColors.success,
      ),
    ];
  }

  Widget _buildSubButton({
    required String label,
    required IconData icon,
    required double angle,
    required int index,
    required Color color,
  }) {
    final radius = 80.0;

    return AnimatedBuilder(
      animation: _expandAnimation,
      builder: (context, child) {
        final double animValue = _expandAnimation.value;
        final double currentRadius = radius * animValue;

        return Positioned(
          bottom: 16 +
              28 +
              (currentRadius *
                  -1 *
                  -1 *
                  1.0 *
                  (angle == -3.14159 / 2
                      ? 1
                      : 0.7)), // Math for fan positioning
          right: 100 -
              28 +
              (currentRadius *
                  1.0 *
                  (angle < -2
                      ? 1
                      : angle > -1
                          ? -1
                          : 0)),
          child: Transform.scale(
            scale: animValue,
            child: Opacity(
              opacity: animValue.clamp(0.0, 1.0),
              child: child,
            ),
          ),
        );
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.surfaceElevated,
              shape: BoxShape.circle,
              boxShadow: AppShadows.card,
            ),
            child: IconButton(
              icon: Icon(icon, color: color),
              onPressed: () {
                _toggle();
                // TODO: Navigate to specific action
              },
            ),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              label,
              style: AppTextStyles.label.copyWith(fontSize: 10),
            ),
          ),
        ],
      ),
    );
  }
}
