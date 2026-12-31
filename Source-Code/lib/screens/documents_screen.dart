import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class ImportantDocumentsScreen extends StatefulWidget {
  const ImportantDocumentsScreen({super.key});

  @override
  State<ImportantDocumentsScreen> createState() => _ImportantDocumentsScreenState();
}

class _ImportantDocumentsScreenState extends State<ImportantDocumentsScreen> {
  static const List<String> _categories = [
    'All',
    'Identity Cards',
    'Insurance Papers',
    'Medical Records',
    'Financial & Legal',
  ];

  String _selectedCategory = 'All';

  final List<_DocumentItem> _items = [
    _DocumentItem(
      title: 'Government Photo ID',
      detail: 'Passport, National ID, or Aadhaar card copies',
      category: 'Identity Cards',
      icon: Icons.badge_outlined,
      ready: true,
    ),
    _DocumentItem(
      title: "Driver's License & Birth Certificates",
      detail: 'Keep family copies in a waterproof pouch',
      category: 'Identity Cards',
      icon: Icons.credit_card_outlined,
      ready: false,
    ),
    _DocumentItem(
      title: 'Health Insurance Policy',
      detail: 'Policy number, insurer helpline & digital e-card',
      category: 'Insurance Papers',
      icon: Icons.health_and_safety_outlined,
      ready: true,
    ),
    _DocumentItem(
      title: 'Home & Property Insurance',
      detail: 'Coverage summary and claim contact details',
      category: 'Insurance Papers',
      icon: Icons.home_work_outlined,
      ready: false,
    ),
    _DocumentItem(
      title: 'Prescriptions & Allergy List',
      detail: 'Current medications, dosages & known allergies',
      category: 'Medical Records',
      icon: Icons.medication_outlined,
      ready: false,
    ),
    _DocumentItem(
      title: 'Immunization & Medical History',
      detail: 'Vaccination cards, blood group & chronic condition notes',
      category: 'Medical Records',
      icon: Icons.medical_information_outlined,
      ready: false,
    ),
    _DocumentItem(
      title: 'Bank Details & Property Deeds',
      detail: 'Account numbers, rental agreement or ownership papers',
      category: 'Financial & Legal',
      icon: Icons.account_balance_outlined,
      ready: false,
    ),
  ];

  List<_DocumentItem> get _filteredItems {
    if (_selectedCategory == 'All') return _items;
    return _items.where((item) => item.category == _selectedCategory).toList();
  }

  Future<void> _showAddDocumentDialog() async {
    final titleController = TextEditingController();
    final detailController = TextEditingController();
    String category = 'Identity Cards';

    final added = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Add Document'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: titleController,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      labelText: 'Document Name',
                      hintText: 'e.g., Vehicle Insurance, Will',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: detailController,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      labelText: 'Notes (optional)',
                      hintText: 'Physical pouch or cloud backup location',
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
                    if (titleController.text.trim().isEmpty) return;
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
      final title = titleController.text.trim();
      final detail = detailController.text.trim();
      setState(() {
        _items.add(
          _DocumentItem(
            title: title,
            detail: detail.isEmpty ? 'Keep physical and digital backup copies' : detail,
            category: category,
            icon: Icons.description_outlined,
            ready: false,
          ),
        );
      });
    }

    titleController.dispose();
    detailController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final readyCount = _items.where((item) => item.ready).length;
    final totalCount = _items.length;
    final progress = totalCount == 0 ? 0.0 : readyCount / totalCount;
    final percent = (progress * 100).round();

    final visibleItems = _filteredItems;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Important Documents'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddDocumentDialog,
        icon: const Icon(Icons.add),
        label: const Text('Add Document'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 96),
          children: [
            Container(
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
                      const Text(
                        'Document Readiness',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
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
                  const SizedBox(height: 6),
                  Text(
                    '$readyCount of $totalCount essential documents backed up in waterproof & digital copies.',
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
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final cat = _categories[index];
                  return FilterChip(
                    label: Text(cat),
                    selected: cat == _selectedCategory,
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
                    value: item.ready,
                    controlAffinity: ListTileControlAffinity.trailing,
                    secondary: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: (item.ready ? AppTheme.safeGreen : colors.primary).withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        item.icon,
                        color: item.ready ? AppTheme.safeGreen : colors.primary,
                      ),
                    ),
                    title: Text(
                      item.title,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        decoration: item.ready ? TextDecoration.lineThrough : null,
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
                        _items[originalIndex] = item.copyWith(ready: value ?? false);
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
}

class _DocumentItem {
  const _DocumentItem({
    required this.title,
    required this.detail,
    required this.category,
    required this.icon,
    required this.ready,
  });

  final String title;
  final String detail;
  final String category;
  final IconData icon;
  final bool ready;

  _DocumentItem copyWith({bool? ready}) {
    return _DocumentItem(
      title: title,
      detail: detail,
      category: category,
      icon: icon,
      ready: ready ?? this.ready,
    );
  }
}
