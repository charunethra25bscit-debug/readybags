import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class EmergencyContactsScreen extends StatefulWidget {
  const EmergencyContactsScreen({super.key});

  @override
  State<EmergencyContactsScreen> createState() => _EmergencyContactsScreenState();
}

class _EmergencyContactsScreenState extends State<EmergencyContactsScreen> {
  static const List<String> _categories = [
    'All',
    'Emergency Services',
    'Hospitals',
    'Family Members',
  ];

  String _selectedCategory = 'All';

  final List<_EmergencyContact> _contacts = [
    const _EmergencyContact(
      name: 'National Emergency',
      phone: '112',
      category: 'Emergency Services',
      notes: '24/7 police, fire & medical dispatch',
      icon: Icons.phone_in_talk,
      accent: AppTheme.alertRed,
    ),
    const _EmergencyContact(
      name: 'Disaster Management Helpline',
      phone: '1078',
      category: 'Emergency Services',
      notes: 'Relief, rescue & evacuation assistance',
      icon: Icons.support_agent,
      accent: AppTheme.seed,
    ),
    const _EmergencyContact(
      name: 'Fire & Rescue',
      phone: '101',
      category: 'Emergency Services',
      notes: 'Fire incidents & trapped persons',
      icon: Icons.local_fire_department,
      accent: AppTheme.warningAmber,
    ),
    const _EmergencyContact(
      name: 'Ambulance & Medical',
      phone: '108',
      category: 'Emergency Services',
      notes: 'Emergency ambulance dispatch',
      icon: Icons.medical_services,
      accent: AppTheme.safeGreen,
    ),
    const _EmergencyContact(
      name: 'City General Hospital',
      phone: '+91 422 255 0100',
      category: 'Hospitals',
      notes: '24/7 Emergency & Trauma Ward',
      icon: Icons.local_hospital_outlined,
      accent: Color(0xFF0277BD),
    ),
    const _EmergencyContact(
      name: 'District Emergency Care Center',
      phone: '+91 422 255 0199',
      category: 'Hospitals',
      notes: 'Nearest disaster medical triage hub',
      icon: Icons.local_hospital_outlined,
      accent: Color(0xFF0277BD),
    ),
    const _EmergencyContact(
      name: 'Primary Family Contact',
      phone: '+91 98765 43210',
      category: 'Family Members',
      notes: 'Out-of-area check-in contact',
      icon: Icons.family_restroom_outlined,
      accent: Color(0xFF5E35B1),
      canDelete: true,
    ),
  ];

  List<_EmergencyContact> get _filteredContacts {
    if (_selectedCategory == 'All') return _contacts;
    return _contacts.where((c) => c.category == _selectedCategory).toList();
  }

  IconData _iconForCategory(String category) {
    if (category == 'Hospitals') return Icons.local_hospital_outlined;
    if (category == 'Family Members') return Icons.family_restroom_outlined;
    return Icons.phone_in_talk;
  }

  Color _accentForCategory(String category) {
    if (category == 'Hospitals') return const Color(0xFF0277BD);
    if (category == 'Family Members') return const Color(0xFF5E35B1);
    return AppTheme.alertRed;
  }

  Future<void> _showContactFormDialog({_EmergencyContact? existing, int? editIndex}) async {
    final nameController = TextEditingController(text: existing?.name ?? '');
    final phoneController = TextEditingController(text: existing?.phone ?? '');
    final notesController = TextEditingController(text: existing?.notes ?? '');
    String category = existing?.category ?? 'Family Members';
    final isEditing = existing != null && editIndex != null;

    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(isEditing ? 'Edit Emergency Contact' : 'Add Emergency Contact'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      textCapitalization: TextCapitalization.words,
                      decoration: const InputDecoration(
                        labelText: 'Contact Name',
                        hintText: 'e.g., Dr. Rao, Sister, Local Clinic',
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: 'Phone Number',
                        hintText: '+91 98765 43210',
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
                    const SizedBox(height: 12),
                    TextField(
                      controller: notesController,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: const InputDecoration(
                        labelText: 'Notes (optional)',
                        hintText: 'Relationship, address, or hours',
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(false),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () {
                    if (nameController.text.trim().isEmpty || phoneController.text.trim().isEmpty) {
                      return;
                    }
                    Navigator.of(dialogContext).pop(true);
                  },
                  child: Text(isEditing ? 'Update' : 'Save'),
                ),
              ],
            );
          },
        );
      },
    );

    if (saved == true && mounted) {
      final updated = _EmergencyContact(
        name: nameController.text.trim(),
        phone: phoneController.text.trim(),
        category: category,
        notes: notesController.text.trim().isEmpty
            ? 'Saved emergency contact'
            : notesController.text.trim(),
        icon: _iconForCategory(category),
        accent: _accentForCategory(category),
        canDelete: isEditing ? existing.canDelete : true,
      );

      setState(() {
        if (isEditing) {
          _contacts[editIndex] = updated;
        } else {
          _contacts.add(updated);
        }
      });
    }

    nameController.dispose();
    phoneController.dispose();
    notesController.dispose();
  }

  void _deleteContact(int index) {
    final removed = _contacts[index];
    setState(() => _contacts.removeAt(index));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Removed ${removed.name}'),
        behavior: SnackBarBehavior.floating,
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() => _contacts.insert(index.clamp(0, _contacts.length), removed));
          },
        ),
      ),
    );
  }

  void _showQuickAccessSheet(_EmergencyContact contact, int originalIndex) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: contact.accent.withValues(alpha: 0.12),
                      child: Icon(contact.icon, color: contact.accent),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            contact.name,
                            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                          ),
                          Text(
                            contact.category,
                            style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerHighest.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        contact.phone,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: contact.accent,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        contact.notes,
                        style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: contact.phone));
                          Navigator.of(sheetContext).pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Copied ${contact.phone}'),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        icon: const Icon(Icons.copy),
                        label: const Text('Copy Number'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    IconButton.filledTonal(
                      tooltip: 'Edit contact',
                      onPressed: () {
                        Navigator.of(sheetContext).pop();
                        _showContactFormDialog(existing: contact, editIndex: originalIndex);
                      },
                      icon: const Icon(Icons.edit_outlined),
                    ),
                    if (contact.canDelete) ...[
                      const SizedBox(width: 6),
                      IconButton.filledTonal(
                        tooltip: 'Delete contact',
                        onPressed: () {
                          Navigator.of(sheetContext).pop();
                          _deleteContact(originalIndex);
                        },
                        icon: const Icon(Icons.delete_outline),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final visibleContacts = _filteredContacts;

    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Contacts')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showContactFormDialog(),
        icon: const Icon(Icons.person_add_outlined),
        label: const Text('Add Contact'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 96),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: colors.primaryContainer.withValues(alpha: 0.65),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Icon(Icons.contact_phone_outlined, color: colors.onPrimaryContainer, size: 28),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      'Tap any contact for quick access, copy its number, or edit and delete saved details.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onPrimaryContainer,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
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
            ...visibleContacts.map((contact) {
              final originalIndex = _contacts.indexOf(contact);
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  color: colors.surface,
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    onTap: () => _showQuickAccessSheet(contact, originalIndex),
                    leading: CircleAvatar(
                      backgroundColor: contact.accent.withValues(alpha: 0.12),
                      child: Icon(contact.icon, color: contact.accent, size: 20),
                    ),
                    title: Text(
                      contact.name,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          contact.phone,
                          style: TextStyle(
                            color: contact.accent,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          '${contact.category} • ${contact.notes}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: 'Edit contact',
                          icon: const Icon(Icons.edit_outlined, size: 20),
                          onPressed: () => _showContactFormDialog(
                            existing: contact,
                            editIndex: originalIndex,
                          ),
                        ),
                        if (contact.canDelete)
                          IconButton(
                            tooltip: 'Delete contact',
                            icon: const Icon(Icons.delete_outline, size: 20),
                            onPressed: () => _deleteContact(originalIndex),
                          ),
                      ],
                    ),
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

class _EmergencyContact {
  const _EmergencyContact({
    required this.name,
    required this.phone,
    required this.category,
    required this.notes,
    required this.icon,
    required this.accent,
    this.canDelete = false,
  });

  final String name;
  final String phone;
  final String category;
  final String notes;
  final IconData icon;
  final Color accent;
  final bool canDelete;
}
