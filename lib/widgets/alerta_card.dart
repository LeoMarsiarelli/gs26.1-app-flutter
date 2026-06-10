import 'package:flutter/material.dart';
import '../data/models.dart';
import '../theme/app_colors.dart';
import 'severity_badge.dart';

// Card que mostra os dados completos de um alerta.
class AlertaCard extends StatelessWidget {
  final Alerta alerta;
  final bool mostrarPropriedade;

  const AlertaCard({
    super.key,
    required this.alerta,
    this.mostrarPropriedade = true,
  });

  IconData _iconePorTipo(TipoAlerta tipo) {
    switch (tipo) {
      case TipoAlerta.estresseHidrico:
        return Icons.water_drop_outlined;
      case TipoAlerta.riscoGeada:
        return Icons.ac_unit;
      case TipoAlerta.focoCalor:
        return Icons.local_fire_department_outlined;
      case TipoAlerta.anomaliaNdvi:
        return Icons.eco_outlined;
      case TipoAlerta.indicativoDesmatamento:
        return Icons.forest_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  _iconePorTipo(alerta.tipo),
                  color: AppColors.orbitalBlue,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    alerta.tipo.descricao,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                SeverityBadge(severidade: alerta.severidade),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              alerta.descricao,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textDark,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                if (mostrarPropriedade) ...[
                  const Icon(
                    Icons.agriculture,
                    size: 13,
                    color: AppColors.textMuted,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      alerta.propriedadeNome,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ),
                ],
                const Icon(
                  Icons.satellite_alt,
                  size: 13,
                  color: AppColors.textMuted,
                ),
                const SizedBox(width: 4),
                Text(
                  alerta.sateliteNome,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textMuted,
                  ),
                ),
                const SizedBox(width: 10),
                const Icon(
                  Icons.schedule,
                  size: 13,
                  color: AppColors.textMuted,
                ),
                const SizedBox(width: 4),
                Text(
                  alerta.dataDeteccao,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
            if (!alerta.enviado) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: AppColors.sunOrange.withOpacity(0.18),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  'Pendente de envio',
                  style: TextStyle(
                    fontSize: 10,
                    color: AppColors.sunOrange,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
