import 'package:flutter/material.dart';
import 'package:tabela_nutricional_brasileira/telas/configuracoes.dart';
import 'package:tabela_nutricional_brasileira/telas/sobre.dart';
import 'package:tabela_nutricional_brasileira/util/cores.dart';

class TelaInicial extends StatelessWidget {
  const TelaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Cores.background,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 800),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSearchBar(),
                const SizedBox(height: 32),
                _buildRecentSearches(),
                const SizedBox(height: 32),
                _buildFavoritesSection(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- AppBar ---
  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      titleSpacing: 0,
      backgroundColor: Cores.white,
      iconTheme: IconThemeData(color: Cores.textSecondary),
      elevation: 0,
      scrolledUnderElevation: 1, // Sombra sutil ao rolar
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            Image.asset('assets/logo_512.png', height: 32),
            SizedBox(width: 8),
            Text(
              'Tabela Nutricional Brasileira',
              style: TextStyle(
                color: Cores.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
      actions: [
        PopupMenuButton<String>(
          // Ícone padrão de três pontinhos para o menu
          icon: const Icon(Icons.more_vert),
          tooltip: 'Mais opções',
          onSelected: (value) {
            if (value == 'configuracoes') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TelaConfiguracoes(),
                ),
              );
            } else if (value == 'sobre') {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TelaSobre()),
              );
            }
          },
          itemBuilder: (context) => [
            // Opção: Configurações
            const PopupMenuItem<String>(
              value: 'configuracoes',
              child: Row(
                children: [
                  Icon(
                    Icons.settings_outlined,
                    size: 20,
                    color: Cores.textPrimary,
                  ),
                  SizedBox(width: 12),
                  Text("Configurações"),
                ],
              ),
            ),
            // Opção: Sobre
            const PopupMenuItem<String>(
              value: 'sobre',
              child: Row(
                children: [
                  Icon(Icons.info_outline, size: 20, color: Cores.textPrimary),
                  SizedBox(width: 12),
                  Text("Sobre"),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(width: 8), // Pequeno respiro na borda direita
      ],
      shape: const Border(bottom: BorderSide(color: Cores.divider)),
    );
  }

  // --- Campo de Busca ---
  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Cores.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Buscar alimento',
          hintStyle: const TextStyle(color: Cores.textSecondary),
          prefixIcon: const Icon(Icons.search, color: Cores.textSecondary),
          contentPadding: const EdgeInsets.symmetric(vertical: 18),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Cores.border),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Cores.border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Cores.primary, width: 2),
          ),
        ),
      ),
    );
  }

  // --- Buscas Recentes ---
  Widget _buildRecentSearches() {
    final searches = [
      'Banana Prata',
      'Arroz Integral cozido',
      'Ovo mexido',
      'Aveia em flocos',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('BUSCAS RECENTES'),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: searches.map((text) => _buildRecentChip(text)).toList(),
        ),
      ],
    );
  }

  Widget _buildRecentChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F3FF), // surface-container-low
        border: Border.all(color: Cores.border),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.history, size: 16, color: Cores.textSecondary),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              color: Cores.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // --- Seção de Favoritos (Grid) ---
  Widget _buildFavoritesSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('FAVORITOS'),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, constraints) {
            // Se a tela for larga, usa 2 colunas. Se for estreita, usa 1.
            int crossAxisCount = constraints.maxWidth > 600 ? 2 : 1;

            return GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 3.5, // Ajusta a altura dos cards
              children: const [
                FoodCard(name: 'Aveia em flocos', category: 'Cereais'),
                FoodCard(name: 'Peito de Frango', category: 'Proteínas'),
                FoodCard(name: 'Iogurte Grego', category: 'Laticínios'),
                FoodCard(name: 'Brócolis Cozido', category: 'Vegetais'),
              ],
            );
          },
        ),
      ],
    );
  }

  // --- Widgets Auxiliares ---
  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: Cores.textSecondary,
        letterSpacing: 1.2,
      ),
    );
  }
}

// Widget customizado para o Card de Alimento
class FoodCard extends StatelessWidget {
  final String name;
  final String category;

  const FoodCard({super.key, required this.name, required this.category});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 0, // 👈 menor
      ),
      decoration: BoxDecoration(
        color: Cores.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Cores.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.01),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Cores.textPrimary,
                ),
              ),
              Text(
                category,
                style: const TextStyle(
                  fontSize: 14,
                  color: Cores.textSecondary,
                ),
              ),
            ],
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.favorite, color: Cores.primary),
          ),
        ],
      ),
    );
  }
}
