import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class FeaturesSection extends StatelessComponent {
  const FeaturesSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(classes: 'features-section', id: 'features', [
      div(classes: 'features-container', [
        h2(classes: 'features-title', [text('Everything You Need')]),
        p(classes: 'features-subtitle', [text('Powerful features packed into a simple interface.')]),

        div(classes: 'features-grid', [
          _FeatureTile(
            icon: 'receipt',
            title: 'Smart Invoicing',
            desc: 'Generate GST-compliant bills in seconds.',
          ),
          _FeatureTile(
            icon: 'inventory_2',
            title: 'Inventory Mgmt',
            desc: 'Track stock levels with real-time updates.',
          ),
          _FeatureTile(
            icon: 'analytics',
            title: 'Sales Analytics',
            desc: 'Visual reports to track business growth.',
          ),
          _FeatureTile(
            icon: 'cloud_done',
            title: 'Cloud Sync',
            desc: 'Access your data from any device, anywhere.',
          ),
          _FeatureTile(
            icon: 'wifi_off',
            title: 'Offline First',
            desc: 'Continue billing even without internet.',
          ),
          _FeatureTile(
            icon: 'print',
            title: 'Hardware Support',
            desc: 'Compatible with thermal printers & scanners.',
          ),
        ]),
      ]),
    ]);
  }
}

class _FeatureTile extends StatelessComponent {
  final String icon;
  final String title;
  final String desc;

  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.desc,
  });

  @override
  Component build(BuildContext context) {
    return div(classes: 'feature-tile', [
      span(classes: 'material-icons feature-icon', [text(icon)]),
      div(classes: 'feature-content', [
        h3(classes: 'feature-title', [text(title)]),
        p(classes: 'feature-desc', [text(desc)]),
      ]),
    ]);
  }
}
