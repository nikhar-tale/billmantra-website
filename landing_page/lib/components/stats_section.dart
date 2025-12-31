import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class StatsSection extends StatelessComponent {
  const StatsSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(classes: 'stats-section', [
      div(classes: 'stats-container', [
        _StatItem(value: '100%', label: 'Secure Cloud Info'),
        _StatItem(value: '24/7', label: 'Customer Support'),
        _StatItem(value: 'Zero', label: 'Setup Fees'),
      ]),
    ]);
  }
}

class _StatItem extends StatelessComponent {
  final String value;
  final String label;

  const _StatItem({required this.value, required this.label});

  @override
  Component build(BuildContext context) {
    return div(classes: 'stat-item', [
      span(classes: 'stat-value', [text(value)]),
      span(classes: 'stat-label', [text(label)]),
    ]);
  }
}
