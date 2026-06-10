import 'package:flutter/material.dart';
import '../data/mock_repository.dart';
import '../navigation/routes.dart';
import '../theme/app_colors.dart';
import '../widgets/kpi_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AgroOrbital'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () =>
                Navigator.of(context).pushNamed(AppRoutes.alertas),
            tooltip: 'Alertas',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Saudacao
          const Text(
            'Bem-vindo!',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Visao geral do monitoramento',
            style: TextStyle(fontSize: 13, color: AppColors.textMuted),
          ),
          const SizedBox(height: 18),

          // Linha 1 de KPIs
          Row(
            children: [
              Expanded(
                child: KpiCard(
                  titulo: 'Propriedades',
                  valor: '${MockRepository.totalPropriedades}',
                  icone: Icons.agriculture,
                  corFundoIcone: AppColors.agroGreen,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: KpiCard(
                  titulo: 'Satelites',
                  valor: '${MockRepository.totalSatelites}',
                  icone: Icons.satellite_alt,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Linha 2 de KPIs
          Row(
            children: [
              Expanded(
                child: KpiCard(
                  titulo: 'Alertas',
                  valor: '${MockRepository.totalAlertas}',
                  icone: Icons.notifications_active,
                  corFundoIcone: AppColors.sunOrange,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: KpiCard(
                  titulo: 'Criticos',
                  valor: '${MockRepository.alertasCriticos}',
                  icone: Icons.warning_amber,
                  corFundoIcone: AppColors.critRed,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),

          // Card "Sobre o projeto"
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.public, color: AppColors.orbitalBlue),
                      SizedBox(width: 8),
                      Text(
                        'Sobre o AgroOrbital',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textDark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Plataforma de monitoramento agricola por satelite para '
                    'preparar o pequeno produtor brasileiro para a Resolucao '
                    'CMN 5.268/2025, que torna obrigatoria a comprovacao '
                    'ambiental por satelite no credito rural a partir de '
                    'janeiro de 2027.',
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.5,
                      color: AppColors.textDark,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),

          // Botoes de navegacao
          const Text(
            'Acessar',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 10),
          ElevatedButton.icon(
            onPressed: () =>
                Navigator.of(context).pushNamed(AppRoutes.propriedades),
            icon: const Icon(Icons.agriculture),
            label: const Text('Ver propriedades'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () =>
                Navigator.of(context).pushNamed(AppRoutes.alertas),
            icon: const Icon(Icons.notifications_active),
            label: const Text('Ver todos os alertas'),
          ),
        ],
      ),
    );
  }
}
