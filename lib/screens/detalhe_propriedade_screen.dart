import 'package:flutter/material.dart';
import '../data/mock_repository.dart';
import '../theme/app_colors.dart';
import '../widgets/alerta_card.dart';

class DetalhePropriedadeScreen extends StatelessWidget {
  final int propriedadeId;

  const DetalhePropriedadeScreen({super.key, required this.propriedadeId});

  @override
  Widget build(BuildContext context) {
    final propriedade = MockRepository.propriedadePorId(propriedadeId);

    if (propriedade == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Propriedade')),
        body: const Center(child: Text('Propriedade nao encontrada')),
      );
    }

    final alertas = MockRepository.alertasPorPropriedade(propriedade.id);

    return Scaffold(
      appBar: AppBar(title: Text(propriedade.nome)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Card de dados da propriedade
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: AppColors.agroGreen,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.agriculture,
                          color: Colors.white,
                          size: 28,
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
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textDark,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(
                                  Icons.place,
                                  size: 14,
                                  color: AppColors.textMuted,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${propriedade.municipio} / ${propriedade.uf}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textMuted,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  _LinhaInfo(
                    icone: Icons.person,
                    label: 'Proprietario',
                    valor: propriedade.produtorNome,
                  ),
                  const SizedBox(height: 8),
                  _LinhaInfo(
                    icone: Icons.straighten,
                    label: 'Area total',
                    valor: '${propriedade.areaHectares.toStringAsFixed(1)} ha',
                  ),
                  const SizedBox(height: 8),
                  _LinhaInfo(
                    icone: Icons.grid_view,
                    label: 'Modulos fiscais',
                    valor: '${propriedade.modulosFiscais}',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Secao de alertas
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Alertas da propriedade',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.orbitalBlue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${alertas.length}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          if (alertas.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: const [
                    Icon(Icons.check_circle, color: AppColors.agroGreen),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Nenhum alerta para esta propriedade.',
                        style: TextStyle(color: AppColors.textMuted),
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            ...alertas.map(
              (a) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: AlertaCard(alerta: a, mostrarPropriedade: false),
              ),
            ),
        ],
      ),
    );
  }
}

class _LinhaInfo extends StatelessWidget {
  final IconData icone;
  final String label;
  final String valor;

  const _LinhaInfo({
    required this.icone,
    required this.label,
    required this.valor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icone, size: 16, color: AppColors.orbitalBlue),
        const SizedBox(width: 8),
        Text(
          '$label:',
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.textMuted,
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            valor,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textDark,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
