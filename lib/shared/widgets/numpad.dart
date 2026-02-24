import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';

class AppNumpad extends StatelessWidget {
  final Function(String) onInput;
  final VoidCallback onDelete;
  final VoidCallback onDecimal;
  final VoidCallback onDone;

  const AppNumpad({
    super.key,
    required this.onInput,
    required this.onDelete,
    required this.onDecimal,
    required this.onDone,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildButton('1', () => onInput('1')),
              _buildButton('2', () => onInput('2')),
              _buildButton('3', () => onInput('3')),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildButton('4', () => onInput('4')),
              _buildButton('5', () => onInput('5')),
              _buildButton('6', () => onInput('6')),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildButton('7', () => onInput('7')),
              _buildButton('8', () => onInput('8')),
              _buildButton('9', () => onInput('9')),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildButton('.', onDecimal, isAction: true),
              _buildButton('0', () => onInput('0')),
              _buildButton('⌫', onDelete, isAction: true, isBackspace: true),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: onDone,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Icon(Icons.check),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButton(String label, VoidCallback onTap,
      {bool isAction = false, bool isBackspace = false,}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(35),
        child: Container(
          width: 70,
          height: 70,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isAction ? AppColors.surfaceElevated : Colors.transparent,
          ),
          child: isBackspace
              ? const Icon(Icons.backspace_outlined,
                  color: AppColors.textPrimary,)
              : Text(
                  label,
                  style: isAction
                      ? AppTextStyles.h2.copyWith(fontWeight: FontWeight.w500)
                      : AppTextStyles.h1.copyWith(fontWeight: FontWeight.w500),
                ),
        ),
      ),
    );
  }
}
