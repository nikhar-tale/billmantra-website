import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class CTASection extends StatelessComponent {
  const CTASection({super.key});

  @override
  Component build(BuildContext context) {
    return section(classes: 'cta-section', id: 'pricing', [
      h2(classes: 'cta-title', [text('Ready to Scale?')]),
      p(classes: 'cta-desc', [
        text(
          'Join thousands of businesses scaling their operations with our cloud-native SaaS platform. Reliable, secure, and always up-to-date.',
        ),
      ]),
      a(href: '#contact', classes: 'btn-white', [text('View Pricing Plans')]),
    ]);
  }
}
