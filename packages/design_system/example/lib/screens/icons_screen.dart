import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';

class IconsScreen extends StatelessWidget {
  const IconsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ícones do Design System'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ícones de Navegação',
              style: Ds.of(context).theme.textTheme.headlineLarge,
            ),
            const SizedBox(height: AppDimensions.lg),
            Wrap(
              spacing: AppDimensions.md,
              runSpacing: AppDimensions.md,
              children: [
                _buildIconItem(context, AppIcons.home, 'home'),
                _buildIconItem(context, AppIcons.transactions, 'transactions'),
                _buildIconItem(context, AppIcons.reports, 'reports'),
                _buildIconItem(context, AppIcons.goals, 'goals'),
                _buildIconItem(context, AppIcons.settings, 'settings'),
              ],
            ),
            const SizedBox(height: AppDimensions.xl),
            Text(
              'Ícones de Transações',
              style: Ds.of(context).theme.textTheme.headlineLarge,
            ),
            const SizedBox(height: AppDimensions.lg),
            Wrap(
              spacing: AppDimensions.md,
              runSpacing: AppDimensions.md,
              children: [
                _buildIconItem(context, AppIcons.income, 'income'),
                _buildIconItem(context, AppIcons.expense, 'expense'),
                _buildIconItem(context, AppIcons.transfer, 'transfer'),
                _buildIconItem(context, AppIcons.category, 'category'),
                _buildIconItem(context, AppIcons.account, 'account'),
                _buildIconItem(context, AppIcons.date, 'date'),
                _buildIconItem(context, AppIcons.time, 'time'),
                _buildIconItem(context, AppIcons.description, 'description'),
                _buildIconItem(context, AppIcons.attachment, 'attachment'),
                _buildIconItem(context, AppIcons.location, 'location'),
              ],
            ),
            const SizedBox(height: AppDimensions.xl),
            Text(
              'Ícones de Relatórios',
              style: Ds.of(context).theme.textTheme.headlineLarge,
            ),
            const SizedBox(height: AppDimensions.lg),
            Wrap(
              spacing: AppDimensions.md,
              runSpacing: AppDimensions.md,
              children: [
                _buildIconItem(context, AppIcons.chartLine, 'chartLine'),
                _buildIconItem(context, AppIcons.chartBar, 'chartBar'),
                _buildIconItem(context, AppIcons.chartPie, 'chartPie'),
                _buildIconItem(context, AppIcons.chartDonut, 'chartDonut'),
                _buildIconItem(context, AppIcons.chartArea, 'chartArea'),
                _buildIconItem(context, AppIcons.chartScatter, 'chartScatter'),
                _buildIconItem(context, AppIcons.chartBubble, 'chartBubble'),
                _buildIconItem(
                    context, AppIcons.chartCandlestick, 'chartCandlestick'),
                _buildIconItem(context, AppIcons.chartRadar, 'chartRadar'),
                _buildIconItem(context, AppIcons.chartHeatmap, 'chartHeatmap'),
              ],
            ),
            const SizedBox(height: AppDimensions.xl),
            Text(
              'Ícones de Metas',
              style: Ds.of(context).theme.textTheme.headlineLarge,
            ),
            const SizedBox(height: AppDimensions.lg),
            Wrap(
              spacing: AppDimensions.md,
              runSpacing: AppDimensions.md,
              children: [
                _buildIconItem(context, AppIcons.goal, 'goal'),
                _buildIconItem(context, AppIcons.target, 'target'),
                _buildIconItem(context, AppIcons.progress, 'progress'),
                _buildIconItem(context, AppIcons.achievement, 'achievement'),
                _buildIconItem(context, AppIcons.milestone, 'milestone'),
                _buildIconItem(context, AppIcons.deadline, 'deadline'),
                _buildIconItem(context, AppIcons.reminder, 'reminder'),
                _buildIconItem(context, AppIcons.priority, 'priority'),
                _buildIconItem(context, AppIcons.status, 'status'),
                _buildIconItem(context, AppIcons.history, 'history'),
              ],
            ),
            const SizedBox(height: AppDimensions.xl),
            Text(
              'Ícones de Configurações',
              style: Ds.of(context).theme.textTheme.headlineLarge,
            ),
            const SizedBox(height: AppDimensions.lg),
            Wrap(
              spacing: AppDimensions.md,
              runSpacing: AppDimensions.md,
              children: [
                _buildIconItem(context, AppIcons.profile, 'profile'),
                _buildIconItem(context, AppIcons.notification, 'notification'),
                _buildIconItem(context, AppIcons.theme, 'theme'),
                _buildIconItem(context, AppIcons.language, 'language'),
                _buildIconItem(context, AppIcons.security, 'security'),
                _buildIconItem(context, AppIcons.help, 'help'),
                _buildIconItem(context, AppIcons.about, 'about'),
                _buildIconItem(context, AppIcons.logout, 'logout'),
                _buildIconItem(context, AppIcons.backup, 'backup'),
                _buildIconItem(context, AppIcons.restore, 'restore'),
              ],
            ),
            const SizedBox(height: AppDimensions.xl),
            Text(
              'Ícones de Ações',
              style: Ds.of(context).theme.textTheme.headlineLarge,
            ),
            const SizedBox(height: AppDimensions.lg),
            Wrap(
              spacing: AppDimensions.md,
              runSpacing: AppDimensions.md,
              children: [
                _buildIconItem(context, AppIcons.add, 'add'),
                _buildIconItem(context, AppIcons.edit, 'edit'),
                _buildIconItem(context, AppIcons.delete, 'delete'),
                _buildIconItem(context, AppIcons.save, 'save'),
                _buildIconItem(context, AppIcons.cancel, 'cancel'),
                _buildIconItem(context, AppIcons.confirm, 'confirm'),
                _buildIconItem(context, AppIcons.search, 'search'),
                _buildIconItem(context, AppIcons.filter, 'filter'),
                _buildIconItem(context, AppIcons.sort, 'sort'),
                _buildIconItem(context, AppIcons.refresh, 'refresh'),
              ],
            ),
            const SizedBox(height: AppDimensions.xl),
            Text(
              'Ícones de Feedback',
              style: Ds.of(context).theme.textTheme.headlineLarge,
            ),
            const SizedBox(height: AppDimensions.lg),
            Wrap(
              spacing: AppDimensions.md,
              runSpacing: AppDimensions.md,
              children: [
                _buildIconItem(context, AppIcons.success, 'success'),
                _buildIconItem(context, AppIcons.error, 'error'),
                _buildIconItem(context, AppIcons.warning, 'warning'),
                _buildIconItem(context, AppIcons.info, 'info'),
                _buildIconItem(context, AppIcons.loading, 'loading'),
                _buildIconItem(context, AppIcons.empty, 'empty'),
                _buildIconItem(context, AppIcons.offline, 'offline'),
                _buildIconItem(context, AppIcons.retry, 'retry'),
                _buildIconItem(context, AppIcons.close, 'close'),
                _buildIconItem(context, AppIcons.more, 'more'),
              ],
            ),
            const SizedBox(height: AppDimensions.xl),
            Text(
              'Ícones de Autenticação',
              style: Ds.of(context).theme.textTheme.headlineLarge,
            ),
            const SizedBox(height: AppDimensions.lg),
            Wrap(
              spacing: AppDimensions.md,
              runSpacing: AppDimensions.md,
              children: [
                _buildIconItem(context, AppIcons.email, 'email'),
                _buildIconItem(context, AppIcons.lock, 'lock'),
                _buildIconItem(context, AppIcons.visibility, 'visibility'),
                _buildIconItem(
                    context, AppIcons.visibilityOff, 'visibilityOff'),
                _buildIconItem(context, AppIcons.person, 'person'),
                _buildIconItem(context, AppIcons.personAdd, 'personAdd'),
                _buildIconItem(context, AppIcons.personRemove, 'personRemove'),
                _buildIconItem(context, AppIcons.password, 'password'),
                _buildIconItem(context, AppIcons.key, 'key'),
                _buildIconItem(context, AppIcons.fingerprint, 'fingerprint'),
                _buildIconItem(context, AppIcons.face, 'face'),
                _buildIconItem(context, AppIcons.verifiedUser, 'verifiedUser'),
                _buildIconItem(
                    context, AppIcons.adminPanelSettings, 'adminPanelSettings'),
                _buildIconItem(context, AppIcons.vpnKey, 'vpnKey'),
                _buildIconItem(context, AppIcons.vpnLock, 'vpnLock'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconItem(BuildContext context, IconData icon, String name) {
    return Container(
      width: 120,
      padding: const EdgeInsets.all(AppDimensions.sm),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.sm),
        border: Border.all(color: AppColors.textHint.withOpacity(0.3)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 32,
            color: AppColors.primary,
          ),
          const SizedBox(height: AppDimensions.xs),
          Text(
            name,
            style: Ds.of(context).theme.textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
