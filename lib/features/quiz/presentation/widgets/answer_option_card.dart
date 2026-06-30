import 'package:flutter/material.dart';

class AnswerOptionCard extends StatelessWidget {
  final String text;
  final int index;
  final bool isSelected;
  final bool? isCorrect;
  final bool showResult;
  final VoidCallback onTap;

  const AnswerOptionCard({
    super.key,
    required this.text,
    required this.index,
    required this.isSelected,
    this.isCorrect,
    this.showResult = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final labels = ['A', 'B', 'C', 'D'];

    Color bgColor = Colors.white;
    Color borderColor = Colors.grey.shade300;
    Color labelColor = theme.colorScheme.primary;

    if (showResult) {
      if (isCorrect == true) {
        bgColor = Colors.green.shade50;
        borderColor = Colors.green;
        labelColor = Colors.green;
      } else if (isSelected && isCorrect == false) {
        bgColor = Colors.red.shade50;
        borderColor = Colors.red;
        labelColor = Colors.red;
      } else {
        bgColor = Colors.grey.shade50;
        borderColor = Colors.grey.shade200;
        labelColor = Colors.grey;
      }
    } else if (isSelected) {
      bgColor = theme.colorScheme.primaryContainer;
      borderColor = theme.colorScheme.primary;
    }

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: borderColor, width: 1.5),
      ),
      color: bgColor,
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: showResult ? null : onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: isSelected || showResult
                      ? labelColor.withValues(alpha: 0.15)
                      : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Text(
                  labels[index],
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: labelColor,
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 14,
                    color: showResult ? labelColor : Colors.black87,
                    fontWeight: isSelected || (showResult && isCorrect == true)
                        ? FontWeight.w500
                        : FontWeight.normal,
                  ),
                ),
              ),
              if (showResult && isCorrect == true)
                Icon(
                  Icons.check_circle,
                  color: Colors.green.shade600,
                  size: 22,
                ),
              if (showResult && isSelected && isCorrect == false)
                Icon(Icons.cancel, color: Colors.red.shade600, size: 22),
            ],
          ),
        ),
      ),
    );
  }
}
