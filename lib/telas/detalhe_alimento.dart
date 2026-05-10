import 'package:flutter/material.dart';
import 'package:tabela_nutricional_brasileira/util/cores.dart';

class TelaDetalheAlimento extends StatelessWidget {
  const TelaDetalheAlimento({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Cores.background,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 24),
            _buildMacroCard(),
            const SizedBox(height: 24),
            _buildSectionTitle('Quantidade'),
            const SizedBox(height: 12),
            _buildQuantityControls(),
            const SizedBox(height: 32),
            _buildSectionTitle('Informação Nutricional'),
            const SizedBox(height: 8),
            _buildNutrientList(),
          ],
        ),
      ),
    );
  }

  // --- Componentes da Tela ---

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Cores.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: const Icon(Icons.arrow_back, color: Cores.textSecondary),
      title: Row(
        children: [
          Image.asset('logo_512.png', height: 32),
          SizedBox(width: 8),
          Text(
            'Tabela Nutricional Brasileira',
            style: TextStyle(color: Cores.primary, fontWeight: FontWeight.w700),
          ),
        ],
      ),
      shape: const Border(bottom: BorderSide(color: Cores.divider)),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'FRUTAS E DERIVADOS',
              style: TextStyle(
                fontSize: 12,
                letterSpacing: 1.5,
                color: Cores.textSecondary,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Abacate',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w800,
                color: Cores.textPrimary,
                letterSpacing: -1,
              ),
            ),
          ],
        ),
        _buildCircleButton(Icons.favorite_border),
      ],
    );
  }

  Widget _buildMacroCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Cores.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Cores.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text.rich(
                TextSpan(
                  text: '160 ',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: Cores.textPrimary,
                  ),
                  children: [
                    TextSpan(
                      text: 'kcal',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Cores.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                'por 100g',
                style: TextStyle(
                  color: Cores.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildProgressBar(),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildMacroInfo('Carb.', '8.5g', Cores.primary),
              _buildMacroInfo('Prot.', '2.0g', Cores.secondary),
              _buildMacroInfo('Gord.', '14.7g', Cores.textPrimary),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(
        height: 10,
        child: Row(
          children: [
            Expanded(flex: 8, child: Container(color: Cores.primary)),
            Expanded(flex: 4, child: Container(color: Cores.secondary)),
            Expanded(flex: 88, child: Container(color: Cores.divider)),
          ],
        ),
      ),
    );
  }

  Widget _buildQuantityControls() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          height: 56,
          decoration: BoxDecoration(
            color: Cores.white,
            border: Border.all(color: Cores.border),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.remove_circle_outline,
                  color: Cores.primary,
                ),
              ),
              const Text(
                '100 g',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Cores.textPrimary,
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.add_circle_outline,
                  color: Cores.primary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _buildDropdown(),
      ],
    );
  }

  Widget _buildNutrientList() {
    return Column(
      children: [
        _buildNutrientRow('Fibras Alimentares', '6.7g'),
        _buildNutrientRow('Sódio', '7.0mg'),
        _buildNutrientRow('Potássio', '485mg'),
        _buildNutrientRow('Açúcares Totais', '0.7g'),
      ],
    );
  }

  // --- Widgets Auxiliares (Reutilizáveis) ---

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 16,
        color: Cores.textPrimary,
      ),
    );
  }

  Widget _buildCircleButton(IconData icon) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Cores.border),
      ),
      child: IconButton(
        icon: Icon(icon, color: Cores.textSecondary),
        onPressed: () {},
      ),
    );
  }

  Widget _buildMacroInfo(String label, String value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                color: Cores.textSecondary,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 17,
            color: Cores.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildNutrientRow(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Cores.divider)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Cores.textSecondary,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 16,
              color: Cores.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Cores.white,
        border: Border.all(color: Cores.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: '100',
          icon: const Icon(
            Icons.keyboard_arrow_down,
            color: Cores.textSecondary,
          ),
          items: const [
            DropdownMenuItem(value: '100', child: Text('100g Padrão')),
            DropdownMenuItem(value: '150', child: Text('Meio abacate (150g)')),
          ],
          onChanged: (v) {},
        ),
      ),
    );
  }
}
