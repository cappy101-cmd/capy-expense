import 'package:flutter/material.dart';

import '../../../shared/widgets/app_search_bar.dart';

class ExpenseFilters extends StatelessWidget {
  const ExpenseFilters({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 900;
        final children = <Widget>[
          const Expanded(
            child: AppSearchBar(
              hintText: 'Search expenses',
            ),
          ),
          const SizedBox(width: 12),
          _FilterField(
            label: 'Category',
            value: 'All categories',
            width: isWide ? 220 : double.infinity,
          ),
          const SizedBox(width: 12),
          _FilterField(
            label: 'Month',
            value: 'All months',
            width: isWide ? 180 : double.infinity,
          ),
        ];

        if (isWide) {
          return Row(children: children);
        }

        return Column(
          children: [
            const AppSearchBar(hintText: 'Search expenses'),
            const SizedBox(height: 12),
            _FilterField(
              label: 'Category',
              value: 'All categories',
              width: double.infinity,
            ),
            const SizedBox(height: 12),
            _FilterField(
              label: 'Month',
              value: 'All months',
              width: double.infinity,
            ),
          ],
        );
      },
    );
  }
}

class _FilterField extends StatelessWidget {
  const _FilterField({
    required this.label,
    required this.value,
    required this.width,
  });

  final String label;
  final String value;
  final double width;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      width: width,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: colorScheme.surfaceContainerHighest,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
        ),
        child: Text(value),
      ),
    );
  }
}
