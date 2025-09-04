import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';

class TokensScreen extends StatefulWidget {
  const TokensScreen({super.key});

  @override
  State<TokensScreen> createState() => _TokensScreenState();
}

class _TokensScreenState extends State<TokensScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tokens do Design System'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
              'Cores',
              [
                _buildColorToken('Primary', AppColors.primary),
                _buildColorToken('Secondary', AppColors.secondary),
                _buildColorToken('Accent', AppColors.accent),
                _buildColorToken('Background', AppColors.background),
                _buildColorToken('Surface', AppColors.surface),
                _buildColorToken('Card', AppColors.card),
                _buildColorToken('Text Primary', AppColors.textPrimary),
                _buildColorToken('Text Secondary', AppColors.textSecondary),
                _buildColorToken('Text Hint', AppColors.textHint),
                _buildColorToken('Success', AppColors.success),
                _buildColorToken('Error', AppColors.error),
                _buildColorToken('Warning', AppColors.warning),
                _buildColorToken('Info', AppColors.info),
                _buildColorToken('Income', AppColors.income),
                _buildColorToken('Expense', AppColors.expense),
                _buildColorToken('Transfer', AppColors.transfer),
              ],
            ),
            const SizedBox(height: AppDimensions.xl),
            _buildSection(
              'Tipografia',
              [
                _buildTextToken('Headline Large', Ds.of(context).theme.textTheme.headlineLarge),
                _buildTextToken(
                    'Headline Medium', Ds.of(context).theme.textTheme.headlineMedium),
                _buildTextToken('Headline Small', Ds.of(context).theme.textTheme.headlineSmall),
                _buildTextToken('Title Large', Ds.of(context).theme.textTheme.titleLarge),
                _buildTextToken('Title Medium', Ds.of(context).theme.textTheme.titleMedium),
                _buildTextToken('Title Small', Ds.of(context).theme.textTheme.titleSmall),
                _buildTextToken('Body Large', Ds.of(context).theme.textTheme.bodyLarge),
                _buildTextToken('Body Medium', Ds.of(context).theme.textTheme.bodyMedium),
                _buildTextToken('Body Small', Ds.of(context).theme.textTheme.bodySmall),
              ],
            ),
            const SizedBox(height: AppDimensions.xl),
            _buildSection(
              'Dimensões',
              [
                _buildDimensionToken('xs', AppDimensions.xs),
                _buildDimensionToken('sm', AppDimensions.sm),
                _buildDimensionToken('md', AppDimensions.md),
                _buildDimensionToken('lg', AppDimensions.lg),
                _buildDimensionToken('xl', AppDimensions.xl),
                _buildDimensionToken('xxl', AppDimensions.xxl),
                _buildDimensionToken('xxxl', AppDimensions.xxxl),
                _buildDimensionToken('Icon MD', AppDimensions.iconMd),
                _buildDimensionToken('Icon MD LG', AppDimensions.iconMdLg),
                _buildDimensionToken('Icon LG', AppDimensions.iconLg),
                _buildDimensionToken('Icon XL', AppDimensions.iconXl),
                _buildDimensionToken('Icon XL XXL', AppDimensions.iconXlXxl),
                _buildDimensionToken('Icon XXL', AppDimensions.iconXxl),
                _buildDimensionToken(
                    'Icon XXL XXXL', AppDimensions.iconXxlXxxl),
                _buildDimensionToken('Icon XXXL', AppDimensions.iconXxxl),
                _buildDimensionToken(
                    'Button Height', AppDimensions.buttonHeight),
                _buildDimensionToken(
                    'Button Min Width', AppDimensions.buttonMinWidth),
                _buildDimensionToken(
                    'Button Radius', AppDimensions.buttonRadius),
                _buildDimensionToken(
                    'Button Padding', AppDimensions.buttonPadding),
                _buildDimensionToken('Card Radius', AppDimensions.cardRadius),
                _buildDimensionToken(
                    'Card Elevation', AppDimensions.cardElevation),
                _buildDimensionToken('Card Padding', AppDimensions.cardPadding),
                _buildDimensionToken('Input Height', AppDimensions.inputHeight),
                _buildDimensionToken('Input Radius', AppDimensions.inputRadius),
                _buildDimensionToken(
                    'Input Padding', AppDimensions.inputPadding),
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
        Wrap(
          spacing: AppDimensions.md,
          runSpacing: AppDimensions.md,
          children: children,
        ),
      ],
    );
  }

  Widget _buildColorToken(String name, Color color) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(AppDimensions.sm),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.sm),
        border: Border.all(color: AppColors.textHint.withOpacity(0.3)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            height: 60,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(AppDimensions.xs),
            ),
          ),
          const SizedBox(height: AppDimensions.xs),
          Text(
            name,
            style: Ds.of(context).theme.textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
          Text(
            '#${color.value.toRadixString(16).toUpperCase().substring(2)}',
            style: Ds.of(context).theme.textTheme.bodySmall.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildTextToken(String name, TextStyle style) {
    return Container(
      width: 200,
      padding: const EdgeInsets.all(AppDimensions.sm),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.sm),
        border: Border.all(color: AppColors.textHint.withOpacity(0.3)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: Ds.of(context).theme.textTheme.bodySmall,
          ),
          const SizedBox(height: AppDimensions.xs),
          Text(
            'Aa',
            style: style,
          ),
          Text(
            'Font Size: ${style.fontSize}',
            style: Ds.of(context).theme.textTheme.bodySmall.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          Text(
            'Font Weight: ${style.fontWeight}',
            style: Ds.of(context).theme.textTheme.bodySmall.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDimensionToken(String name, double value) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(AppDimensions.sm),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.sm),
        border: Border.all(color: AppColors.textHint.withOpacity(0.3)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            name,
            style: Ds.of(context).theme.textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppDimensions.xs),
          Container(
            width: value,
            height: 20,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(AppDimensions.xs),
            ),
          ),
          const SizedBox(height: AppDimensions.xs),
          Text(
            '$value',
            style: Ds.of(context).theme.textTheme.bodySmall.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
