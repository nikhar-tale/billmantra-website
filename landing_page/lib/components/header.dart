import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class Header extends StatelessComponent {
  const Header({super.key});

  @override
  Component build(BuildContext context) {
    return header([
      div(classes: 'navbar-container', [
        // Logo Section
        div(classes: 'logo', [
          img(src: 'assets/icon/icon.png', height: 40),
          span(classes: 'brand-name', [text('BillMantra')]),
        ]),

        // Navigation Links
        nav([
          a(href: '#features', [text('Features')]),
          a(href: '#why-us', [text('Why Us')]),
          a(href: '#pricing', [text('Pricing')]),
          a(href: '#contact', [text('Contact')]),
        ]),

        // CTA Button
        a(classes: 'cta-button', href: '#contact', [text('Start Free Trial')]),
      ]),
    ]);
  }
}
