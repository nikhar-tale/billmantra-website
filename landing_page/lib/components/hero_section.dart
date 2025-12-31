import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class HeroSection extends StatelessComponent {
  const HeroSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(classes: 'hero-section', [
      div(classes: 'hero-container', [
        // Content Column
        div(classes: 'hero-content', [
          span(classes: 'hero-badge', [text('SIMPLE • FAST • SECURE')]),
          h1(classes: 'hero-title', [
            text('Smart Billing for'),
            br(),
            text('Growing Businesses'),
          ]),
          p(classes: 'hero-subtitle', [
            text(
              'Effortlessly manage invoicing, inventory, and customers with BillMantra. The all-in-one POS solution designed for modern retailers.',
            ),
          ]),
          div(classes: 'hero-actions', [
            a(classes: 'btn btn-primary', href: '#contact', [text('Start Free Trial')]),
            a(classes: 'btn btn-outline', href: '#features', [text('Explore Features')]),
          ]),
        ]),

        // Image Column
        div(classes: 'hero-image-container', [
          img(
            classes: 'hero-image',
            src: 'assets/images/hero_dashboard_desktop.png',
            alt: 'BillMantra Dashboard',
          ),
        ]),
      ]),
    ]);
  }
}
