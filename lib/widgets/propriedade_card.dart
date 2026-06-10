import 'package:flutter/material.dart';
import '../data/models.dart';
import '../data/mock_repository.dart';
import '../theme/app_colors.dart';

// Card clicavel que mostra dados resumidos de uma propriedade.
class PropriedadeCard extends StatelessWidget {
  final Propriedade propriedade;
  final VoidCallback onTap;

  const PropriedadeCard({
    super.key,
    required this.propriedade,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final qtdAlertas =
        MockRepository.alertasPorPropriedade(propriedade.id).length;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: AppColors.agroGreen,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.agriculture,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          propriedade.nome,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textDark,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${propriedade.municipio} / ${propriedade.uf}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right,
                    color: AppColors.textMuted,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  _InfoChip(
                    icone: Icons.straighten,
                    texto: '${propriedade.areaHectares.toStringAsFixed(1)} ha',
                  ),
                  const SizedBox(width: 8),
                  _InfoChip(
                    icone: Icons.grid_view,
                    texto: '${propriedade.modulosFiscais} mod.',
                  ),
                  const SizedBox(width: 8),
                  _InfoChip(
                    icone: Icons.notifications_active,
                    texto: '$qtdAlertas alertas',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icone;
  final String texto;

  const _InfoChip({required this.icone, required this.texto});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surfaceSoft,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icone, size: 13, color: AppColors.textMuted),
          const SizedBox(width: 4),
          Text(
            texto,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textDark,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
