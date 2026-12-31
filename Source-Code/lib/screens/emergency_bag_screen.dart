import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/app_theme.dart';

class EmergencyBagScreen extends StatefulWidget {
  const EmergencyBagScreen({super.key});

  @override
  State<EmergencyBagScreen> createState() => _EmergencyBagScreenState();
}

class _EmergencyBagScreenState extends State<EmergencyBagScreen> {
  static const List<String> _categories = [
    'All',
    'Food & Water',
    'Clothing',
    'Medical',
    'Tools & Gear',
    'Documents',
  ];

  static const String _prefsKey = 'saved_emergency_bag_items';

  String _selectedCategory = 'All';

  @override
  void initState() {
    super.initState();
    _loadSavedChecklist();
  }

  Future<void> _loadSavedChecklist({bool showFeedback = false}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedNames = prefs.getStringList(_prefsKey);
      if (savedNames == null) {
        if (showFeedback && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('No saved checklist found yet.'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
        return;
      }
      if (!mounted) return;
      final savedSet = savedNames.toSet();
      setState(() {
        for (var i = 0; i < _items.length; i++) {
          _items[i] = _items[i].copyWith(packed: savedSet.contains(_items[i].name));
        }
      });
      if (showFeedback) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Retrieved saved checklist (${savedNames.length} selected).'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (_) {
      // Ignore storage errors in restricted environments/tests.
    }
  }

  Future<void> _saveChecklist() async {
    final packedNames = _items.where((item) => item.packed).map((item) => item.name).toList();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_prefsKey, packedNames);
    } catch (_) {
      // Ignore storage errors in restricted environments/tests.
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Saved checklist (${packedNames.length} of ${_items.length} items selected).'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  final List<_BagItem> _items = [
    _BagItem(
      name: 'Drinking Water',
      detail: '3-day supply (at least 4L per person per day)',
      category: 'Food & Water',
      icon: Icons.water_drop_outlined,
      packed: true,
    ),
    _BagItem(
      name: 'Non-Perishable Food',
      detail: 'Energy bars, canned food, dry rations & manual can opener',
      category: 'Food & Water',
      icon: Icons.restaurant_outlined,
      packed: true,
    ),
    _BagItem(
      name: 'Extra Clothes & Rain Gear',
      detail: 'Warm layers, sturdy shoes, socks & waterproof poncho',
      category: 'Clothing',
      icon: Icons.checkroom_outlined,
      packed: false,
    ),
    _BagItem(
      name: 'Medicines & First Aid Kit',
      detail: 'Personal prescriptions, bandages, antiseptic & pain relievers',
      category: 'Medical',
      icon: Icons.medical_services_outlined,
      packed: true,
    ),
    _BagItem(
      name: 'Flashlight & Spare Batteries',
      detail: 'Water-resistant LED torch with extra alkaline batteries',
      category: 'Tools & Gear',
      icon: Icons.flashlight_on_outlined,
      packed: false,
    ),
    _BagItem(
      name: 'Whistle & Multi-Tool',
      detail: 'Emergency whistle to signal for help and compact utility tool',
      category: 'Tools & Gear',
      icon: Icons.construction_outlined,
      packed: false,
    ),
    _BagItem(
      name: 'Portable Power Bank',
      detail: 'Fully charged power bank and charging cables',
      category: 'Tools & Gear',
      icon: Icons.battery_charging_full_outlined,
      packed: false,
    ),
    _BagItem(
      name: 'Documents & Emergency Cash',
      detail: 'IDs, insurance copies & small bills in a waterproof pouch',
      category: 'Documents',
      icon: Icons.description_outlined,
      packed: false,
    ),
  ];

  List<_BagItem> get _filteredItems {
    if (_selectedCategory == 'All') return _items;
    return _items.where((item) => item.category == _selectedCategory).toList();
  }

  Future<void> _showAddItemDialog() async {
    final nameController = TextEditingController();
    final detailController = TextEditingController();
    String category = 'Tools & Gear';

    final added = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Add Custom Item'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameController,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      labelText: 'Item Name',
                      hintText: 'e.g., Baby formula, Extra glasses',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: detailController,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      labelText: 'Notes (optional)',
                      hintText: 'Quantity or expiry reminder',
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: category,
                    decoration: const InputDecoration(labelText: 'Category'),
                    items: _categories
                        .where((c) => c != 'All')
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setDialogState(() => category = value);
                      }
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(false),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () {
                    if (nameController.text.trim().isEmpty) return;
                    Navigator.of(dialogContext).pop(true);
                  },
                  child: const Text('Add'),
                ),
              ],
            );
          },
        );
      },
    );

    if (added == true && mounted) {
      final name = nameController.text.trim();
      final detail = detailController.text.trim();
      setState(() {
        _items.add(
          _BagItem(
            name: name,
            detail: detail.isEmpty ? 'Custom emergency item' : detail,
            category: category,
            icon: Icons.inventory_2_outlined,
            packed: false,
          ),
        );
      });
    }

    nameController.dispose();
    detailController.dispose();
  }

  void _showPdfExportSheet() {
    final packed = _items.where((i) => i.packed).toList();
    final remaining = _items.where((i) => !i.packed).toList();
    final pct = _items.isEmpty ? 0 : ((packed.length / _items.length) * 100).round();

    final status = pct == 100
        ? 'Ready to Go'
        : pct >= 50
            ? 'Almost Ready'
            : 'Needs Packing';
    final now = DateTime.now();
    final dateStr = '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

    final buffer = StringBuffer()
      ..writeln('SAFEGUARD — EMERGENCY BAG CHECKLIST')
      ..writeln('========================================')
      ..writeln('PREPARATION DETAILS:')
      ..writeln('  Date Generated : $dateStr')
      ..writeln('  Readiness      : $status ($pct%)')
      ..writeln('  Completed      : ${packed.length} of ${_items.length}')
      ..writeln('  Missing        : ${remaining.length}')
      ..writeln('  Reminder       : Review supplies every 6 months & rotate water/medicines.')
      ..writeln('----------------------------------------')
      ..writeln('COMPLETED ITEMS:')
      ..writeln(packed.isEmpty
          ? '  None yet'
          : packed.map((i) => '  [x] ${i.name} (${i.category})\n      ${i.detail}').join('\n'))
      ..writeln('')
      ..writeln('MISSING SUPPLIES:')
      ..writeln(remaining.isEmpty
          ? '  All essential items packed!'
          : remaining.map((i) => '  [ ] ${i.name} (${i.category})\n      ${i.detail}').join('\n'));
    final exportText = buffer.toString();

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) {
        final theme = Theme.of(sheetContext);
        final colors = theme.colorScheme;
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const Icon(Icons.picture_as_pdf_outlined, color: AppTheme.alertRed),
                    const SizedBox(width: 10),
                    Text(
                      'Export Checklist (PDF)',
                      style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                  constraints: const BoxConstraints(maxHeight: 280),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerHighest.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: SingleChildScrollView(
                    child: Text(
                      exportText,
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontFamily: 'monospace',
                        height: 1.4,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                FilledButton.icon(
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: exportText));
                    Navigator.of(sheetContext).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Printable checklist copied. Paste or print to PDF.'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  icon: const Icon(Icons.download_outlined),
                  label: const Text('Copy / Save as PDF'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _resetAll() {
    setState(() {
      for (var i = 0; i < _items.length; i++) {
        _items[i] = _items[i].copyWith(packed: false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final packedCount = _items.where((item) => item.packed).length;
    final totalCount = _items.length;
    final progress = totalCount == 0 ? 0.0 : packedCount / totalCount;
    final percent = (progress * 100).round();

    final statusLabel = percent == 100
        ? 'Ready to Go'
        : percent >= 50
            ? 'Almost Ready'
            : 'Needs Packing';
    final statusColor = percent == 100
        ? AppTheme.safeGreen
        : percent >= 50
            ? AppTheme.warningAmber
            : AppTheme.alertRed;

    final visibleItems = _filteredItems;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Emergency Bag Checklist'),
        actions: [
          IconButton(
            tooltip: 'Download PDF checklist',
            onPressed: _showPdfExportSheet,
            icon: const Icon(Icons.picture_as_pdf_outlined),
          ),
          IconButton(
            tooltip: 'Save checklist',
            onPressed: _saveChecklist,
            icon: const Icon(Icons.save_outlined),
          ),
          PopupMenuButton<String>(
            tooltip: 'Manage saved checklist',
            onSelected: (value) {
              if (value == 'retrieve') {
                _loadSavedChecklist(showFeedback: true);
              } else if (value == 'save') {
                _saveChecklist();
              } else if (value == 'reset') {
                _resetAll();
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'retrieve',
                child: Row(
                  children: [
                    Icon(Icons.cloud_download_outlined, size: 18),
                    SizedBox(width: 8),
                    Text('Retrieve Saved'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'save',
                child: Row(
                  children: [
                    Icon(Icons.save_outlined, size: 18),
                    SizedBox(width: 8),
                    Text('Update Saved'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'reset',
                child: Row(
                  children: [
                    Icon(Icons.refresh, size: 18),
                    SizedBox(width: 8),
                    Text('Reset All'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddItemDialog,
        icon: const Icon(Icons.add),
        label: const Text('Add Item'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 96),
          children: [
            _buildProgressCard(theme, colors, progress, percent, packedCount, totalCount, statusLabel, statusColor),
            const SizedBox(height: 12),
            _buildCategoryProgressRow(theme, colors),
            const SizedBox(height: 16),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final cat = _categories[index];
                  final selected = cat == _selectedCategory;
                  return FilterChip(
                    label: Text(cat),
                    selected: selected,
                    onSelected: (_) => setState(() => _selectedCategory = cat),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            ...visibleItems.map((item) {
              final originalIndex = _items.indexOf(item);
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  color: colors.surface,
                  child: CheckboxListTile(
                    value: item.packed,
                    controlAffinity: ListTileControlAffinity.trailing,
                    secondary: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: (item.packed ? AppTheme.safeGreen : colors.primary).withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        item.icon,
                        color: item.packed ? AppTheme.safeGreen : colors.primary,
                      ),
                    ),
                    title: Text(
                      item.name,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        decoration: item.packed ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 2),
                        Text(
                          item.detail,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.category,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    onChanged: (value) {
                      setState(() {
                        _items[originalIndex] = item.copyWith(packed: value ?? false);
                      });
                    },
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryProgressRow(ThemeData theme, ColorScheme colors) {
    final cats = _categories.where((c) => c != 'All').toList();
    return SizedBox(
      height: 62,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: cats.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final cat = cats[index];
          final catItems = _items.where((item) => item.category == cat).toList();
          final done = catItems.where((item) => item.packed).length;
          final pct = catItems.isEmpty ? 0 : ((done / catItems.length) * 100).round();
          return Container(
            width: 118,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.6)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  cat,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelSmall?.copyWith(color: colors.onSurfaceVariant),
                ),
                const SizedBox(height: 2),
                Text(
                  '$pct% ($done/${catItems.length})',
                  style: theme.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: pct == 100 ? AppTheme.safeGreen : colors.primary,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildProgressCard(
    ThemeData theme,
    ColorScheme colors,
    double progress,
    int percent,
    int packedCount,
    int totalCount,
    String statusLabel,
    Color statusColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [colors.primary, const Color(0xFF16697A)],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  statusLabel,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                '$percent%',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            '72-Hour Go-Bag Essentials',
            style: TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '$packedCount of $totalCount essential items packed and ready.',
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: Colors.white.withValues(alpha: 0.24),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                  decoration: BoxDecoration(
                    color: AppTheme.safeGreen.withValues(alpha: 0.28),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.check_circle, color: Colors.white, size: 16),
                      const SizedBox(width: 6),
                      Text(
                        'Completed: $packedCount',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.pending_outlined, color: Colors.white, size: 16),
                      const SizedBox(width: 6),
                      Text(
                        'Remaining: ${totalCount - packedCount}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BagItem {
  const _BagItem({
    required this.name,
    required this.detail,
    required this.category,
    required this.icon,
    required this.packed,
  });

  final String name;
  final String detail;
  final String category;
  final IconData icon;
  final bool packed;

  _BagItem copyWith({bool? packed}) {
    return _BagItem(
      name: name,
      detail: detail,
      category: category,
      icon: icon,
      packed: packed ?? this.packed,
    );
  }
}
