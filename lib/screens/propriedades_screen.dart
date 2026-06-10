import 'package:flutter/material.dart';
import '../data/mock_repository.dart';
import '../navigation/routes.dart';
import '../theme/app_colors.dart';
import '../widgets/propriedade_card.dart';

class PropriedadesScreen extends StatefulWidget {
  const PropriedadesScreen({super.key});

  @override
  State<PropriedadesScreen> createState() => _PropriedadesScreenState();
}

class _PropriedadesScreenState extends State<PropriedadesScreen> {
  String _ufSelecionada = 'Todas';

  @override
  Widget build(BuildContext context) {
    final ufs = MockRepository.ufsDisponiveis();
    final propriedades = MockRepository.propriedadesPorUf(_ufSelecionada);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Propriedades'),
      ),
      body: Column(
        children: [
          // Filtros (FilterChip por UF)
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Filtrar por estado:',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 36,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: ufs.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, i) {
                      final uf = ufs[i];
                      final selecionado = uf == _ufSelecionada;
                      return FilterChip(
                        label: Text(uf),
                        selected: selecionado,
                        onSelected: (_) {
                          setState(() => _ufSelecionada = uf);
                        },
                        labelStyle: TextStyle(
                          color: selecionado
                              ? Colors.white
                              : AppColors.textDark,
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          // Contador
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${propriedades.length} '
                '${propriedades.length == 1 ? "propriedade" : "propriedades"}',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textMuted,
                ),
              ),
            ),
          ),

          // Lista (ListView.separated)
          Expanded(
            child: propriedades.isEmpty
                ? const Center(
                    child: Text(
                      'Nenhuma propriedade encontrada.',
                      style: TextStyle(color: AppColors.textMuted),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    itemCount: propriedades.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, i) {
                      final p = propriedades[i];
                      return PropriedadeCard(
                        propriedade: p,
                        onTap: () => Navigator.of(context).pushNamed(
                          AppRoutes.detalhePropriedade,
                          arguments: p.id,
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
