import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:tabela_nutricional_brasileira/util/cores.dart';

class TelaConfiguracoes extends StatelessWidget {
  const TelaConfiguracoes({super.key});

  static const List<String> todosNutrientes = [
    'Energia (kcal)',
    'Energia (kJ)',
    'Carboidrato total (g)',
    'Carboidrato disponível (g)',
    'Proteína (g)',
    'Proteína animal (g)',
    'Proteína vegetal (g)',
    'Lipídios (g)',
    'Açúcar de adição (g)',
    'Fibras (g)',
    'Cinzas (g)',
    'Cálcio (mg)',
    'Ferro (mg)',
    'Sódio (mg)',
    'Magnésio (mg)',
    'Fósforo (mg)',
    'Potássio (mg)',
    'Zinco (mg)',
    'Cobre (mg)',
    'Manganês (mg)',
    'Selênio (mcg)',
    'Vitamina A - RAE (mcg)',
    'Vitamina A - RE (mcg)',
    'Vitamina E (mg)',
    'Vitamina D (mcg)',
    'Vitamina C (mg)',
    'Tiamina (mg)',
    'Riboflavina (mg)',
    'Niacina (mg)',
    'Vitamina B6 (mg)',
    'Vitamina B12 (mcg)',
    'Equivalente de folato (mcg)',
    'Colesterol (mg)',
    'Ácidos graxos saturados (g)',
    'Ácidos graxos monoinsaturados (g)',
    'Ácidos graxos poliinsaturados (g)',
    'Ácidos graxos trans (g)',
    'Gordura de adição (g)',
    'Sal de adição (g)',
    'Umidade (g)',
    'Álcool (g)',
  ];

  @override
  Widget build(BuildContext context) {
    final box = Hive.box('configuracoes');

    return Scaffold(
      backgroundColor: Cores.background,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 800),
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildPageHeader(),
                const SizedBox(height: 32),
                // O ValueListenableBuilder escuta mudanças no Hive
                ValueListenableBuilder(
                  valueListenable: box.listenable(),
                  builder: (context, Box box, _) {
                    return _buildNutrientSection(box);
                  },
                ),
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
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Cores.textSecondary),
        onPressed: () => Navigator.maybePop(context),
      ),
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Text(
          'Configurações',
          style: TextStyle(color: Cores.primary, fontWeight: FontWeight.w700),
        ),
      ),
      shape: const Border(bottom: BorderSide(color: Cores.divider)),
    );
  }

  // --- Cabeçalho da Página ---
  Widget _buildPageHeader() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Personalize a exibição de dados e preferências do aplicativo.',
          style: TextStyle(fontSize: 16, color: Cores.textSecondary),
        ),
      ],
    );
  }

  // --- Seção de Nutrientes (Card Principal) ---
  Widget _buildNutrientSection(Box box) {
    return Container(
      decoration: BoxDecoration(
        color: Cores.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Cores.border),
      ),
      child: Column(
        children: [
          _buildSectionHeader(box),
          const Divider(height: 1, color: Cores.border),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: todosNutrientes.map((nutriente) {
                // Se não houver valor salvo, definimos como 'true' por padrão
                final bool isVisible = box.get(nutriente, defaultValue: true);
                final bool isLast = nutriente == todosNutrientes.last;

                return _buildToggleRow(
                  nutriente,
                  isVisible,
                  (newValue) => box.put(nutriente, newValue),
                  isLast: isLast,
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  // --- Cabeçalho Interno do Card ---
  Widget _buildSectionHeader(Box box) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Nutrientes Visíveis',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Cores.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Selecione quais nutrientes serão exibidos.',
            style: TextStyle(fontSize: 14, color: Cores.textSecondary),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _buildActionButton(
                'SELECIONAR TODOS',
                isPrimary: true,
                onTap: () {
                  for (var n in todosNutrientes) {
                    box.put(n, true);
                  }
                },
              ),
              _buildActionButton(
                'LIMPAR SELEÇÃO',
                isPrimary: false,
                onTap: () {
                  for (var n in todosNutrientes) {
                    box.put(n, false);
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- Botões de Ação ---
  Widget _buildActionButton(
    String label, {
    required bool isPrimary,
    required VoidCallback onTap,
  }) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        side: BorderSide(color: isPrimary ? Cores.primary : Cores.border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isPrimary ? Cores.primary : Cores.textSecondary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  // --- Linha com Switch (Toggle) ---
  Widget _buildToggleRow(
    String label,
    bool value,
    Function(bool) onChanged, {
    bool isLast = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : const Border(bottom: BorderSide(color: Cores.divider)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            // Adicionado para evitar quebra de texto em telas pequenas
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Cores.textPrimary,
              ),
            ),
          ),
          Switch.adaptive(
            value: value,
            activeThumbColor: Cores.primary,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
