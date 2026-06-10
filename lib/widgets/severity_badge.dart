import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

// Badge colorido para severidade de alerta (1 a 5).
class SeverityBadge extends StatelessWidget {
  final int severidade;

  const SeverityBadge({super.key, required this.severidade});

  Color get _cor {
    switch (severidade) {
      case 5:
        return AppColors.critRed;
      case 4:
        return const Color(0xFFE96D3F);
      case 3:
        return AppColors.sunOrange;
      case 2:
        return const Color(0xFF6FA8DC);
      default:
        return const Color(0xFF9CA3AF);
    }
  }

  String get _label {
    switch (severidade) {
      case 5:
        return 'Critica';
      case 4:
        return 'Alta';
      case 3:
        return 'Media';
      case 2:
        return 'Baixa';
      default:
        return 'Info';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _cor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        'Severidade $severidade  -  $_label',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
