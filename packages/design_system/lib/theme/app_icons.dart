import 'package:flutter/material.dart';

class AppIcons {
  // Ícones de navegação
  static const IconData home = Icons.home;
  static const IconData transactions = Icons.account_balance_wallet;
  static const IconData reports = Icons.bar_chart;
  static const IconData goals = Icons.flag;
  static const IconData settings = Icons.settings;

  // Ícones de transações
  static const IconData income = Icons.arrow_downward;
  static const IconData expense = Icons.arrow_upward;
  static const IconData transfer = Icons.swap_horiz;
  static const IconData category = Icons.category;
  static const IconData account = Icons.account_balance;
  static const IconData date = Icons.calendar_today;
  static const IconData time = Icons.access_time;
  static const IconData description = Icons.description;
  static const IconData attachment = Icons.attach_file;
  static const IconData location = Icons.location_on;

  // Ícones de relatórios
  static const IconData chartLine = Icons.show_chart;
  static const IconData chartBar = Icons.bar_chart;
  static const IconData chartPie = Icons.pie_chart;
  static const IconData chartDonut = Icons.donut_large;
  static const IconData chartArea = Icons.area_chart;
  static const IconData chartScatter = Icons.scatter_plot;
  static const IconData chartBubble = Icons.bubble_chart;
  static const IconData chartCandlestick = Icons.candlestick_chart;
  static const IconData chartRadar = Icons.radar;
  static const IconData chartHeatmap = Icons.grid_on;

  // Ícones de metas
  static const IconData goal = Icons.flag;
  static const IconData target = Icons.gps_fixed;
  static const IconData progress = Icons.trending_up;
  static const IconData achievement = Icons.emoji_events;
  static const IconData milestone = Icons.star;
  static const IconData deadline = Icons.timer;
  static const IconData reminder = Icons.notifications;
  static const IconData priority = Icons.priority_high;
  static const IconData status = Icons.info;
  static const IconData history = Icons.history;

  // Ícones de configurações
  static const IconData profile = Icons.person;
  static const IconData notification = Icons.notifications;
  static const IconData theme = Icons.palette;
  static const IconData language = Icons.language;
  static const IconData security = Icons.security;
  static const IconData help = Icons.help;
  static const IconData about = Icons.info;
  static const IconData logout = Icons.logout;
  static const IconData backup = Icons.backup;
  static const IconData restore = Icons.restore;

  // Ícones de ações
  static const IconData add = Icons.add;
  static const IconData edit = Icons.edit;
  static const IconData delete = Icons.delete;
  static const IconData save = Icons.save;
  static const IconData cancel = Icons.cancel;
  static const IconData confirm = Icons.check;
  static const IconData search = Icons.search;
  static const IconData filter = Icons.filter_list;
  static const IconData sort = Icons.sort;
  static const IconData refresh = Icons.refresh;

  // Ícones de feedback
  static const IconData success = Icons.check_circle;
  static const IconData error = Icons.error;
  static const IconData warning = Icons.warning;
  static const IconData info = Icons.info;
  static const IconData loading = Icons.hourglass_empty;
  static const IconData empty = Icons.inbox;
  static const IconData offline = Icons.cloud_off;
  static const IconData retry = Icons.replay;
  static const IconData close = Icons.close;
  static const IconData more = Icons.more_vert;

  // Ícones de autenticação
  static const IconData email = Icons.email;
  static const IconData lock = Icons.lock;
  static const IconData visibility = Icons.visibility;
  static const IconData visibilityOff = Icons.visibility_off;
  static const IconData person = Icons.person;
  static const IconData personAdd = Icons.person_add;
  static const IconData personRemove = Icons.person_remove;
  static const IconData password = Icons.password;
  static const IconData key = Icons.key;
  static const IconData fingerprint = Icons.fingerprint;
  static const IconData face = Icons.face;
  static const IconData verifiedUser = Icons.verified_user;
  static const IconData adminPanelSettings = Icons.admin_panel_settings;
  static const IconData vpnKey = Icons.vpn_key;
  static const IconData vpnLock = Icons.vpn_lock;

  static final Map<IconData, String> iconNames = {
    AppIcons.home: 'home',
    AppIcons.transactions: 'transactions',
    AppIcons.reports: 'reports',
    AppIcons.goals: 'goals',
    AppIcons.settings: 'settings',
    AppIcons.income: 'income',
    AppIcons.expense: 'expense',
    AppIcons.transfer: 'transfer',
    AppIcons.category: 'category',
    AppIcons.account: 'account',
    AppIcons.date: 'date',
    AppIcons.time: 'time',
    AppIcons.description: 'description',
    AppIcons.attachment: 'attachment',
    AppIcons.location: 'location',
    AppIcons.chartLine: 'chartLine',
    AppIcons.chartBar: 'chartBar',
    AppIcons.chartPie: 'chartPie',
    AppIcons.chartDonut: 'chartDonut',
    AppIcons.chartArea: 'chartArea',
    AppIcons.chartScatter: 'chartScatter',
    AppIcons.chartBubble: 'chartBubble',
    AppIcons.chartCandlestick: 'chartCandlestick',
    AppIcons.chartRadar: 'chartRadar',
    AppIcons.chartHeatmap: 'chartHeatmap',
    AppIcons.goal: 'goal',
    AppIcons.target: 'target',
    AppIcons.progress: 'progress',
    AppIcons.achievement: 'achievement',
    AppIcons.milestone: 'milestone',
    AppIcons.deadline: 'deadline',
    AppIcons.reminder: 'reminder',
    AppIcons.priority: 'priority',
    AppIcons.status: 'status',
    AppIcons.history: 'history',
    AppIcons.profile: 'profile',
    AppIcons.notification: 'notification',
    AppIcons.theme: 'theme',
    AppIcons.language: 'language',
    AppIcons.security: 'security',
    AppIcons.help: 'help',
    AppIcons.about: 'about',
    AppIcons.logout: 'logout',
    AppIcons.backup: 'backup',
    AppIcons.restore: 'restore',
    AppIcons.add: 'add',
    AppIcons.edit: 'edit',
    AppIcons.delete: 'delete',
    AppIcons.save: 'save',
    AppIcons.cancel: 'cancel',
    AppIcons.confirm: 'confirm',
    AppIcons.search: 'search',
    AppIcons.filter: 'filter',
    AppIcons.sort: 'sort',
    AppIcons.refresh: 'refresh',
    AppIcons.success: 'success',
    AppIcons.error: 'error',
    AppIcons.warning: 'warning',
    AppIcons.info: 'info',
    AppIcons.loading: 'loading',
    AppIcons.empty: 'empty',
    AppIcons.offline: 'offline',
    AppIcons.retry: 'retry',
    AppIcons.close: 'close',
    AppIcons.more: 'more',
    AppIcons.email: 'email',
    AppIcons.lock: 'lock',
    AppIcons.visibility: 'visibility',
    AppIcons.visibilityOff: 'visibilityOff',
    AppIcons.person: 'person',
    AppIcons.personAdd: 'personAdd',
    AppIcons.personRemove: 'personRemove',
    AppIcons.password: 'password',
    AppIcons.key: 'key',
    AppIcons.fingerprint: 'fingerprint',
    AppIcons.face: 'face',
    AppIcons.verifiedUser: 'verifiedUser',
    AppIcons.adminPanelSettings: 'adminPanelSettings',
    AppIcons.vpnKey: 'vpnKey',
    AppIcons.vpnLock: 'vpnLock',
  };
}
