import 'package:flutter/material.dart';
import '../navigation/routes.dart';
import '../theme/app_colors.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  final PageController _controller = PageController();
  int _paginaAtual = 0;

  static const List<_IntroPagina> _paginas = <_IntroPagina>[
    _IntroPagina(
      icone: Icons.satellite_alt,
      titulo: 'Dados orbitais para todo produtor',
      descricao:
          'O AgroOrbital usa satelites publicos como CBERS-4A, Sentinel-2 '
          'e Landsat 9 para monitorar sua propriedade rural em tempo proximo do real.',
    ),
    _IntroPagina(
      icone: Icons.notifications_active,
      titulo: 'Alertas climaticos no seu celular',
      descricao:
          'Receba alertas de estresse hidrico, focos de calor, risco de geada '
          'e indicios de desmatamento direto no app, em linguagem simples.',
    ),
    _IntroPagina(
      icone: Icons.assignment_turned_in,
      titulo: 'Prontos para a CMN 5.268/2025',
      descricao:
          'A partir de janeiro de 2027 sera obrigatorio comprovar conformidade '
          'ambiental por satelite no credito rural. O AgroOrbital ja prepara seu '
          'laudo PRODES e CAR automaticamente.',
    ),
  ];

  void _proxima() {
    if (_paginaAtual < _paginas.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.of(context).pushReplacementNamed(AppRoutes.home);
    }
  }

  void _anterior() {
    if (_paginaAtual > 0) {
      _controller.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _pular() {
    Navigator.of(context).pushReplacementNamed(AppRoutes.home);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceSoft,
      body: SafeArea(
        child: Column(
          children: [
            // Barra superior com "Pular"
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'AgroOrbital',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.orbitalBlue,
                    ),
                  ),
                  TextButton(
                    onPressed: _pular,
                    child: const Text(
                      'Pular',
                      style: TextStyle(
                        color: AppColors.textMuted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // PageView com as paginas de introducao
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _paginas.length,
                onPageChanged: (i) => setState(() => _paginaAtual = i),
                itemBuilder: (context, index) {
                  final p = _paginas[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 160,
                          height: 160,
                          decoration: BoxDecoration(
                            color: AppColors.orbitalBlue,
                            borderRadius: BorderRadius.circular(40),
                          ),
                          child: Icon(p.icone, size: 80, color: Colors.white),
                        ),
                        const SizedBox(height: 40),
                        Text(
                          p.titulo,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textDark,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          p.descricao,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 14,
                            height: 1.5,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Indicadores de pagina
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_paginas.length, (i) {
                final selecionado = i == _paginaAtual;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: selecionado ? 22 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: selecionado
                        ? AppColors.orbitalBlue
                        : AppColors.textMuted.withOpacity(0.35),
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            ),

            // Botoes avancar e voltar
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _paginaAtual == 0 ? null : _anterior,
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Voltar'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _proxima,
                      icon: Icon(
                        _paginaAtual == _paginas.length - 1
                            ? Icons.check
                            : Icons.arrow_forward,
                      ),
                      label: Text(
                        _paginaAtual == _paginas.length - 1
                            ? 'Comecar'
                            : 'Avancar',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IntroPagina {
  final IconData icone;
  final String titulo;
  final String descricao;

  const _IntroPagina({
    required this.icone,
    required this.titulo,
    required this.descricao,
  });
}
