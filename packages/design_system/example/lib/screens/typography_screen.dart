import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

class TypographyScreen extends StatefulWidget {
  const TypographyScreen({super.key});

  @override
  State<TypographyScreen> createState() => _TypographyScreenState();
}

class _TypographyScreenState extends State<TypographyScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tipografia do Design System'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
              'Headlines',
              [
                _buildTypographyItem(
                  'Headline Large',
                  Ds.of(context).theme.textTheme.headlineLarge,
                  'O rato roeu a roupa do rei de Roma',
                  'AppTextStyles.headlineLarge',
                ),
                _buildTypographyItem(
                  'Headline Medium',
                  Ds.of(context).theme.textTheme.headlineMedium,
                  'O rato roeu a roupa do rei de Roma',
                  'AppTextStyles.headlineMedium',
                ),
                _buildTypographyItem(
                  'Headline Small',
                  Ds.of(context).theme.textTheme.headlineSmall,
                  'O rato roeu a roupa do rei de Roma',
                  'AppTextStyles.headlineSmall',
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.xl),
            _buildSection(
              'Títulos',
              [
                _buildTypographyItem(
                  'Title Large',
                  Ds.of(context).theme.textTheme.titleLarge,
                  'O rato roeu a roupa do rei de Roma',
                  'AppTextStyles.titleLarge',
                ),
                _buildTypographyItem(
                  'Title Medium',
                  Ds.of(context).theme.textTheme.titleMedium,
                  'O rato roeu a roupa do rei de Roma',
                  'AppTextStyles.titleMedium',
                ),
                _buildTypographyItem(
                  'Title Small',
                  Ds.of(context).theme.textTheme.titleSmall,
                  'O rato roeu a roupa do rei de Roma',
                  'AppTextStyles.titleSmall',
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.xl),
            _buildSection(
              'Corpo do Texto',
              [
                _buildTypographyItem(
                  'Body Large',
                  Ds.of(context).theme.textTheme.bodyLarge,
                  'O rato roeu a roupa do rei de Roma. O rato roeu a roupa do rei de Roma. O rato roeu a roupa do rei de Roma.',
                  'AppTextStyles.bodyLarge',
                ),
                _buildTypographyItem(
                  'Body Medium',
                  Ds.of(context).theme.textTheme.bodyMedium,
                  'O rato roeu a roupa do rei de Roma. O rato roeu a roupa do rei de Roma. O rato roeu a roupa do rei de Roma.',
                  'AppTextStyles.bodyMedium',
                ),
                _buildTypographyItem(
                  'Body Small',
                  Ds.of(context).theme.textTheme.bodySmall,
                  'O rato roeu a roupa do rei de Roma. O rato roeu a roupa do rei de Roma. O rato roeu a roupa do rei de Roma.',
                  'AppTextStyles.bodySmall',
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.xl),
            _buildSection(
              'Exemplos de Uso',
              [
                _buildUsageExample(
                  'Título de Seção',
                  Ds.of(context).theme.textTheme.headlineLarge,
                  'Esta é uma seção importante',
                  'AppTextStyles.headlineLarge',
                ),
                _buildUsageExample(
                  'Subtítulo',
                  Ds.of(context).theme.textTheme.titleMedium,
                  'Informações complementares',
                  'AppTextStyles.titleMedium',
                ),
                _buildUsageExample(
                  'Parágrafo',
                  Ds.of(context).theme.textTheme.bodyMedium,
                  'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.',
                  'AppTextStyles.bodyMedium',
                ),
                _buildUsageExample(
                  'Nota de Rodapé',
                  Ds.of(context).theme.textTheme.bodySmall,
                  'Informações adicionais ou notas de rodapé',
                  'AppTextStyles.bodySmall',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Ds.of(context).theme.textTheme.headlineLarge,
        ),
        const SizedBox(height: AppDimensions.lg),
        ...children,
      ],
    );
  }

  Widget _buildTypographyItem(
    String name,
    TextStyle style,
    String example,
    String codeExample,
  ) {
    return _ExpandableTypographyItem(
      name: name,
      style: style,
      example: example,
      codeExample: codeExample,
    );
  }

  Widget _buildUsageExample(
    String title,
    TextStyle style,
    String text,
    String codeExample,
  ) {
    return _ExpandableUsageExample(
      title: title,
      style: style,
      text: text,
      codeExample: codeExample,
    );
  }
}

class _ExpandableTypographyItem extends StatefulWidget {
  final String name;
  final TextStyle style;
  final String example;
  final String codeExample;

  const _ExpandableTypographyItem({
    required this.name,
    required this.style,
    required this.example,
    required this.codeExample,
  });

  @override
  State<_ExpandableTypographyItem> createState() =>
      _ExpandableTypographyItemState();
}

class _ExpandableTypographyItemState extends State<_ExpandableTypographyItem> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: AppDimensions.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.sm),
        border: Border.all(color: AppColors.textHint.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(AppDimensions.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.name,
                  style: Ds.of(context).theme.textTheme.titleMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
                const SizedBox(height: AppDimensions.sm),
                Text(
                  widget.example,
                  style: widget.style,
                ),
                const SizedBox(height: AppDimensions.sm),
                _buildTypographyDetails(widget.style),
              ],
            ),
          ),
          InkWell(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppDimensions.md),
              decoration: const BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(AppDimensions.sm),
                  bottomRight: Radius.circular(AppDimensions.sm),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Ver exemplo de código',
                    style: Ds.of(context).theme.textTheme.bodyMedium.copyWith(
                          color: AppColors.primary,
                        ),
                  ),
                  Icon(
                    _isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: AppColors.primary,
                  ),
                ],
              ),
            ),
          ),
          if (_isExpanded)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppDimensions.md),
              decoration: BoxDecoration(
                color: AppColors.background,
                border: Border(
                  top: BorderSide(
                    color: AppColors.textHint.withOpacity(0.3),
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Exemplo de uso:',
                    style: Ds.of(context).theme.textTheme.titleSmall,
                  ),
                  const SizedBox(height: AppDimensions.sm),
                  Container(
                    padding: const EdgeInsets.all(AppDimensions.md),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppDimensions.sm),
                    ),
                    child: SelectableText(
                      '''
Text(
  '${widget.example}',
  style: ${widget.codeExample},
)''',
                      style: Ds.of(context).theme.textTheme.bodyMedium.copyWith(
                            fontFamily: 'monospace',
                          ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTypographyDetails(TextStyle style) {
    return Wrap(
      spacing: AppDimensions.md,
      runSpacing: AppDimensions.sm,
      children: [
        _buildDetailItem('Tamanho', '${style.fontSize}'),
        _buildDetailItem('Peso', '${style.fontWeight}'),
        if (style.letterSpacing != null)
          _buildDetailItem('Espaçamento', '${style.letterSpacing}'),
        if (style.height != null)
          _buildDetailItem('Altura da Linha', '${style.height}'),
      ],
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.sm,
        vertical: AppDimensions.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppDimensions.xs),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$label: ',
            style: Ds.of(context).theme.textTheme.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
          Text(
            value,
            style: Ds.of(context).theme.textTheme.bodySmall.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
        ],
      ),
    );
  }
}

class _ExpandableUsageExample extends StatefulWidget {
  final String title;
  final TextStyle style;
  final String text;
  final String codeExample;

  const _ExpandableUsageExample({
    required this.title,
    required this.style,
    required this.text,
    required this.codeExample,
  });

  @override
  State<_ExpandableUsageExample> createState() =>
      _ExpandableUsageExampleState();
}

class _ExpandableUsageExampleState extends State<_ExpandableUsageExample> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: AppDimensions.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.sm),
        border: Border.all(color: AppColors.textHint.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(AppDimensions.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: Ds.of(context).theme.textTheme.titleSmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
                const SizedBox(height: AppDimensions.sm),
                Text(
                  widget.text,
                  style: widget.style,
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppDimensions.md),
              decoration: const BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(AppDimensions.sm),
                  bottomRight: Radius.circular(AppDimensions.sm),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Ver exemplo de código',
                    style: Ds.of(context).theme.textTheme.bodyMedium.copyWith(
                          color: AppColors.primary,
                        ),
                  ),
                  Icon(
                    _isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: AppColors.primary,
                  ),
                ],
              ),
            ),
          ),
          if (_isExpanded)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppDimensions.md),
              decoration: BoxDecoration(
                color: AppColors.background,
                border: Border(
                  top: BorderSide(
                    color: AppColors.textHint.withOpacity(0.3),
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Exemplo de uso:',
                    style: Ds.of(context).theme.textTheme.titleSmall,
                  ),
                  const SizedBox(height: AppDimensions.sm),
                  Container(
                    padding: const EdgeInsets.all(AppDimensions.md),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppDimensions.sm),
                    ),
                    child: SelectableText(
                      '''
Text(
  '${widget.text}',
  style: ${widget.codeExample},
)''',
                      style: Ds.of(context).theme.textTheme.bodyMedium.copyWith(
                            fontFamily: 'monospace',
                          ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
