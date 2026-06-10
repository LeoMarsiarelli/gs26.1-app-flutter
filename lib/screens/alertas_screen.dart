import 'package:flutter/material.dart';
import '../data/mock_repository.dart';
import '../theme/app_colors.dart';
import '../widgets/alerta_card.dart';

class AlertasScreen extends StatefulWidget {
  const AlertasScreen({super.key});

  @override
  State<AlertasScreen> createState() => _AlertasScreenState();
}

class _AlertasScreenState extends State<AlertasScreen> {
  int _severidadeMinima = 1;

  @override
  Widget build(BuildContext context) {
    final alertas =
        MockRepository.alertasPorSeveridadeMinima(_severidadeMinima);

    return Scaffold(
      appBar: AppBar(title: const Text('Alertas')),
      body: Column(
        children: [
          // Filtros
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Severidade minima:',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: List.generate(5, (i) {
                    final sev = i + 1;
                    final selecionado = sev == _severidadeMinima;
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(right: i < 4 ? 6 : 0),
                        child: FilterChip(
                          label: Text('>= $sev'),
                          selected: selecionado,
                          onSelected: (_) {
                            setState(() => _severidadeMinima = sev);
                          },
                          labelStyle: TextStyle(
                            color: selecionado
                                ? Colors.white
                                : AppColors.textDark,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 2,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${alertas.length} '
                '${alertas.length == 1 ? "alerta" : "alertas"}',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textMuted,
                ),
              ),
            ),
          ),

          Expanded(
            child: alertas.isEmpty
                ? const Center(
                    child: Text(
                      'Nenhum alerta com essa severidade.',
                      style: TextStyle(color: AppColors.textMuted),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    itemCount: alertas.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, i) {
                      return AlertaCard(alerta: alertas[i]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
