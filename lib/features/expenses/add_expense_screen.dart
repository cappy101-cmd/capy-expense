import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../app/app_scaffold.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/formatters.dart';
import '../../data/models/category.dart';
import '../../data/models/expense.dart';
import '../../shared/widgets/primary_button.dart';
import 'providers/category_provider.dart';
import 'providers/expense_provider.dart';

/// Screen that lets the user create a new expense.
class AddExpenseScreen extends ConsumerStatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  ConsumerState<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends ConsumerState<AddExpenseScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  final Uuid _uuid = const Uuid();

  String? _selectedCategoryId;
  DateTime? _selectedDate;
  bool _saving = false;

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final categoriesState = ref.watch(categoryProvider);

    return AppScaffold(
      title: 'Capy Expense',
      selectedIndex: 1,
      body: SafeArea(
        child: categoriesState.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, stackTrace) => Center(
            child: Text(
              'Unable to load categories.',
              style: textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ),
          data: (categories) {
            _selectedCategoryId ??=
                categories.isNotEmpty ? categories.first.id : null;

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 860),
                child: ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    Text(
                      'Add Expense',
                      style: textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Record a new expense and keep your dashboard in sync.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Form(
                      key: _formKey,
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final isWide = constraints.maxWidth >= 720;

                          return Column(
                            children: [
                              _buildTitleAndAmountFields(isWide),
                              const SizedBox(height: 16),
                              _buildCategoryField(categories),
                              const SizedBox(height: 16),
                              _buildDateField(context),
                              const SizedBox(height: 16),
                              _buildNotesField(),
                              const SizedBox(height: 24),
                              Row(
                                children: [
                                  Expanded(
                                    child: OutlinedButton(
                                      onPressed:
                                          _saving ? null : () => context.pop(),
                                      style: OutlinedButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 18,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(16),
                                        ),
                                      ),
                                      child: const Text('Cancel'),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: PrimaryButton(
                                      label: _saving ? 'Saving...' : 'Save',
                                      onPressed: _saving
                                          ? () {}
                                          : () {
                                              _saveExpense(context);
                                            },
                                      icon: Icons.check_rounded,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTitleAndAmountFields(bool isWide) {
    final titleField = TextFormField(
      controller: _titleController,
      textInputAction: TextInputAction.next,
      decoration: const InputDecoration(
        labelText: 'Expense Title',
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Title is required.';
        }
        return null;
      },
    );

    final amountField = TextFormField(
      controller: _amountController,
      textInputAction: TextInputAction.next,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
      ],
      decoration: InputDecoration(
        labelText: 'Amount',
        prefixText: AppConstants.defaultCurrencySymbol,
      ),
      validator: (value) {
        final parsed = num.tryParse((value ?? '').trim());
        if (parsed == null || parsed <= 0) {
          return 'Amount must be greater than 0.';
        }
        return null;
      },
    );

    if (isWide) {
      return Row(
        children: [
          Expanded(child: titleField),
          const SizedBox(width: 16),
          Expanded(child: amountField),
        ],
      );
    }

    return Column(
      children: [
        titleField,
        const SizedBox(height: 16),
        amountField,
      ],
    );
  }

  Widget _buildCategoryField(List<Category> categories) {
    return DropdownButtonFormField<String>(
      initialValue: _selectedCategoryId,
      decoration: const InputDecoration(
        labelText: 'Category',
      ),
      items: categories
          .map(
            (category) => DropdownMenuItem<String>(
              value: category.id,
              child: Text(category.name),
            ),
          )
          .toList(),
      onChanged:
          _saving ? null : (value) => setState(() => _selectedCategoryId = value),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Category is required.';
        }
        return null;
      },
    );
  }

  Widget _buildDateField(BuildContext context) {
    final theme = Theme.of(context);
    final selectedDate = _selectedDate;

    return FormField<DateTime>(
      initialValue: selectedDate,
      validator: (_) {
        if (_selectedDate == null) {
          return 'Date is required.';
        }
        return null;
      },
      builder: (state) {
        return InputDecorator(
          decoration: InputDecoration(
            labelText: 'Date',
            errorText: state.errorText,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  selectedDate == null
                      ? 'Select a date'
                      : AppFormatters.formatDate(selectedDate),
                  style: theme.textTheme.bodyMedium,
                ),
              ),
              TextButton.icon(
                onPressed: _saving
                    ? null
                    : () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: _selectedDate ?? DateTime.now(),
                          firstDate: DateTime(2020),
                          lastDate: DateTime(2100),
                        );

                        if (picked != null) {
                          setState(() {
                            _selectedDate = picked;
                          });
                          state.didChange(picked);
                        }
                      },
                icon: const Icon(Icons.date_range_rounded),
                label: const Text('Pick date'),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildNotesField() {
    return TextFormField(
      controller: _notesController,
      maxLines: 4,
      decoration: const InputDecoration(
        labelText: 'Notes (optional)',
        alignLabelWithHint: true,
      ),
    );
  }

  Future<void> _saveExpense(BuildContext context) async {
    if (!_formKey.currentState!.validate()) {
      if (_selectedDate == null) {
        setState(() {});
      }
      return;
    }

    final selectedDate = _selectedDate;
    final selectedCategoryId = _selectedCategoryId;
    if (selectedDate == null || selectedCategoryId == null) {
      setState(() {});
      return;
    }

    final expense = Expense(
      id: _uuid.v4(),
      title: _titleController.text.trim(),
      amount: num.parse(_amountController.text.trim()),
      categoryId: selectedCategoryId,
      note: _notesController.text.trim(),
      dateCreated: selectedDate,
      dateModified: DateTime.now(),
    );

    setState(() => _saving = true);
    try {
      await ref.read(expenseProvider.notifier).addExpense(expense);
      if (!context.mounted) {
        return;
      }

      context.pop(true);
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$error')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }
}
