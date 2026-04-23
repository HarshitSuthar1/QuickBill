import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/bill_provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late TextEditingController _shopNameController;
  late TextEditingController _taxController;
  double _taxSliderValue = 18.0;
  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    final provider = context.read<BillProvider>();
    _shopNameController = TextEditingController(text: provider.shopName);
    _taxController =
        TextEditingController(text: provider.taxPercent.toStringAsFixed(1));
    _taxSliderValue = provider.taxPercent;
  }

  @override
  void dispose() {
    _shopNameController.dispose();
    _taxController.dispose();
    super.dispose();
  }

  void _onChanged() {
    if (!_hasChanges) {
      setState(() => _hasChanges = true);
    }
  }

  Future<void> _saveSettings() async {
    final shopName = _shopNameController.text.trim();
    if (shopName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Shop name cannot be empty'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    await context.read<BillProvider>().saveSettings(shopName, _taxSliderValue);

    if (mounted) {
      setState(() => _hasChanges = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Settings saved successfully!'),
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Shop info section
          _SectionHeader(
            icon: Icons.store_rounded,
            title: 'Shop Information',
            theme: theme,
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainer,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
              ),
            ),
            padding: const EdgeInsets.all(16),
            child: TextFormField(
              controller: _shopNameController,
              onChanged: (_) => _onChanged(),
              decoration: InputDecoration(
                labelText: 'Shop Name',
                hintText: 'Enter your shop name',
                prefixIcon: const Icon(Icons.storefront_rounded),
                filled: true,
                fillColor: theme.colorScheme.surfaceContainerHighest
                    .withValues(alpha: 0.5),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(
                    color: theme.colorScheme.primary,
                    width: 1.5,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 28),

          // Tax section
          _SectionHeader(
            icon: Icons.percent_rounded,
            title: 'Tax Configuration',
            theme: theme,
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainer,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
              ),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'GST Percentage',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '${_taxSliderValue.toStringAsFixed(1)}%',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Slider(
                  value: _taxSliderValue,
                  min: 0,
                  max: 28,
                  divisions: 56,
                  label: '${_taxSliderValue.toStringAsFixed(1)}%',
                  onChanged: (value) {
                    setState(() {
                      _taxSliderValue = value;
                      _taxController.text = value.toStringAsFixed(1);
                    });
                    _onChanged();
                  },
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '0%',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    Row(
                      children: [
                        _TaxPresetChip(
                          label: '5%',
                          isActive: _taxSliderValue == 5.0,
                          onTap: () {
                            setState(() {
                              _taxSliderValue = 5.0;
                              _taxController.text = '5.0';
                            });
                            _onChanged();
                          },
                          theme: theme,
                        ),
                        const SizedBox(width: 6),
                        _TaxPresetChip(
                          label: '12%',
                          isActive: _taxSliderValue == 12.0,
                          onTap: () {
                            setState(() {
                              _taxSliderValue = 12.0;
                              _taxController.text = '12.0';
                            });
                            _onChanged();
                          },
                          theme: theme,
                        ),
                        const SizedBox(width: 6),
                        _TaxPresetChip(
                          label: '18%',
                          isActive: _taxSliderValue == 18.0,
                          onTap: () {
                            setState(() {
                              _taxSliderValue = 18.0;
                              _taxController.text = '18.0';
                            });
                            _onChanged();
                          },
                          theme: theme,
                        ),
                      ],
                    ),
                    Text(
                      '28%',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // About section
          _SectionHeader(
            icon: Icons.info_outline_rounded,
            title: 'About',
            theme: theme,
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainer,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
              ),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _AboutRow(
                  icon: Icons.app_shortcut_rounded,
                  label: 'App Name',
                  value: 'QuickBill',
                  theme: theme,
                ),
                Divider(
                  height: 20,
                  color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
                ),
                _AboutRow(
                  icon: Icons.tag_rounded,
                  label: 'Version',
                  value: '1.0.0',
                  theme: theme,
                ),
                Divider(
                  height: 20,
                  color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
                ),
                _AboutRow(
                  icon: Icons.api_rounded,
                  label: 'Product API',
                  value: 'Open Food Facts',
                  theme: theme,
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),
        ],
      ),
      bottomNavigationBar: _hasChanges
          ? Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                border: Border(
                  top: BorderSide(
                    color:
                        theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
                  ),
                ),
              ),
              child: FilledButton.icon(
                onPressed: _saveSettings,
                icon: const Icon(Icons.save_rounded),
                label: const Text('Save Settings'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            )
          : null,
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  final ThemeData theme;

  const _SectionHeader({
    required this.icon,
    required this.title,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: theme.colorScheme.primary),
        const SizedBox(width: 8),
        Text(
          title,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.primary,
          ),
        ),
      ],
    );
  }
}

class _TaxPresetChip extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;
  final ThemeData theme;

  const _TaxPresetChip({
    required this.label,
    required this.isActive,
    required this.onTap,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: isActive
              ? theme.colorScheme.primary
              : theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: isActive
                ? theme.colorScheme.onPrimary
                : theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _AboutRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final ThemeData theme;

  const _AboutRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: theme.colorScheme.onSurfaceVariant),
        const SizedBox(width: 10),
        Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
