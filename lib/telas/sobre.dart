import 'package:flutter/material.dart';
import 'package:tabela_nutricional_brasileira/util/cores.dart';
import 'package:url_launcher/url_launcher.dart';

class TelaSobre extends StatelessWidget {
  const TelaSobre({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Cores.background,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 600),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
            child: Column(
              children: [
                _buildIdentitySection(),
                const SizedBox(height: 28),
                _buildDescriptionCard(),
                const SizedBox(height: 28),
                _buildDeveloperSection(),
                const SizedBox(height: 28),
                _buildLinksSection(context),
                const SizedBox(height: 28),
                _buildFooter(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- AppBar com Seta de Retorno ---
  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      titleSpacing: 0,
      backgroundColor: Cores.white,
      iconTheme: IconThemeData(color: Cores.textSecondary),
      elevation: 0,
      scrolledUnderElevation: 1, // Sombra sutil ao rolar
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Cores.textSecondary),
        onPressed: () => Navigator.maybePop(context),
      ),
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Text(
          'Sobre o App',
          style: TextStyle(color: Cores.primary, fontWeight: FontWeight.w700),
        ),
      ),
      shape: const Border(bottom: BorderSide(color: Cores.divider)),
    );
  }

  // --- Identidade do App ---
  Widget _buildIdentitySection() {
    return Column(
      children: [
        Image.asset(
          'assets/logo_1024.png',
          fit: BoxFit.contain, // Mantém a proporção sem cortar
          width: 123,
          height: 123,
        ),
        const SizedBox(height: 16),
        const Text(
          'Tabela Nutricional Brasileira',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: Cores.textPrimary,
          ),
        ),
        const Text(
          'VERSÃO 1.0.2',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Cores.textSecondary,
            letterSpacing: 2.0,
          ),
        ),
      ],
    );
  }

  // --- Card de Descrição ---
  Widget _buildDescriptionCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Cores.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF3F4F6)),
      ),
      child: const Text(
        'Este app foi feito para descomplicar o acesso a informações nutricionais. Aqui você encontra dados confiáveis sobre alimentos consumidos no Brasil, organizados de forma prática e sempre atualizados. Seja para estudar, trabalhar ou cuidar da saúde, a informação certa está ao seu alcance.',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 14, color: Cores.textSecondary, height: 1.6),
      ),
    );
  }

  // --- Seção do Desenvolvedor ---
  Widget _buildDeveloperSection() {
    return Column(
      children: [
        const Text(
          'DESENVOLVIDO POR',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Cores.textSecondary,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 16),
        Image.asset(
          'assets/logo_antmob.png',
          fit: BoxFit.contain,
          width: 130,
          height: 130,
        ),
      ],
    );
  }

  // --- Links de Contato ---
  Widget _buildLinksSection(BuildContext context) {
    return Column(
      children: [
        _buildLinkItem(
          context: context,
          icon: Icons.language,
          title: 'Site',
          onTap: () => _abrirUrl(context, 'https://antmob.com.br/'),
        ),
        const SizedBox(height: 12),
        _buildLinkItem(
          context: context,
          icon: Icons.mail_outline,
          title: 'Contato',
          onTap: () => _abrirUrl(
            context,
            'mailto:antmobsoftware@gmail.com?subject=Suporte Tabela Nutricional Brasileira',
          ),
        ),
      ],
    );
  }

  Widget _buildLinkItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Cores.white,
          border: Border.all(color: const Color(0xFFF3F4F6)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: Cores.primary),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  color: Cores.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const Icon(Icons.chevron_right, color: Cores.textSecondary),
          ],
        ),
      ),
    );
  }

  // --- Footer ---
  Widget _buildFooter() {
    return Text(
      '© ${DateTime.now().year} AntMob Software. Todos os direitos reservados.',
      style: const TextStyle(fontSize: 14, color: Cores.textSecondary),
    );
  }

  Future<void> _abrirUrl(BuildContext context, String urlString) async {
    final Uri url = Uri.parse(urlString);

    try {
      final bool lancou = await launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );

      // VERIFICAÇÃO DE SEGURANÇA (Async Gap)
      if (!context.mounted) return;

      if (!lancou) {
        _mostrarErro(context, 'Não foi possível abrir o link.');
      }
    } catch (e) {
      // Novamente, verifica se o contexto ainda é válido antes de mostrar o erro
      if (!context.mounted) return;
      _mostrarErro(context, 'Erro ao tentar processar o link.');
    }
  }

  void _mostrarErro(BuildContext context, String mensagem) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensagem),
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior
            .floating, // Faz a snackbar "flutuar" sobre o conteúdo
        duration: const Duration(seconds: 3), // Tempo que ela fica visível
        action: SnackBarAction(
          label: 'OK',
          textColor: Colors.white,
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );
  }
}
