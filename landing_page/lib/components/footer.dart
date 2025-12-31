import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class Footer extends StatelessComponent {
  const Footer({super.key});

  @override
  Component build(BuildContext context) {
    return footer(classes: 'footer', [
      div(classes: 'footer-container', [
        // Brand Column
        div(classes: 'footer-brand', [
          div(classes: 'footer-brand-header', [
            img(classes: 'footer-logo', src: 'assets/icon/icon.png', alt: 'Logo'),
            span(classes: 'footer-brand-name', [text('BillMantra')]),
          ]),
          p(classes: 'footer-tagline', [
            text('The #1 Billing Software for Small Businesses.'),
            br(),
            text('Simple, Fast, Secure.'),
          ]),
        ]),

        // Company Links
        div(classes: 'footer-links', [
          span(classes: 'footer-heading', [text('Company')]),
          a(href: '#', classes: 'footer-link', [text('About Us')]),
          a(href: '#', classes: 'footer-link', [text('Careers')]),
          a(href: '#contact', classes: 'footer-link', [text('Contact')]),
        ]),

        // Legal Links
        div(classes: 'footer-links', [
          span(classes: 'footer-heading', [text('Legal')]),
          a(href: '#', classes: 'footer-link', [text('Privacy Policy')]),
          a(href: '#', classes: 'footer-link', [text('Terms of Service')]),
        ]),
      ]),

      div(classes: 'footer-bottom', [text('© 2025 BillMantra Inc. All rights reserved.')]),
    ]);
  }
}
