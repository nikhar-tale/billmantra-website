import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class ContactSection extends StatelessComponent {
  const ContactSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(classes: 'contact-section', id: 'contact', [
      div(classes: 'contact-container', [
        h2(classes: 'contact-title', [text('Get in Touch')]),
        p(classes: 'contact-subtitle', [text('Have questions? Our team is here to help.')]),

        // Contact Chips
        div(classes: 'contact-chips', [
          a(href: 'mailto:nt.labs.official@gmail.com', classes: 'contact-chip', [
            i(classes: 'material-icons', [text('email')]),
            text('nt.labs.official@gmail.com'),
          ]),
          a(href: 'tel:+917509365006', classes: 'contact-chip', [
            i(classes: 'material-icons', [text('phone')]),
            text('+91 75093 65006'),
          ]),
        ]),

        // Contact Form
        div(classes: 'contact-form', [
          form(action: '#', method: FormMethod.post, [
            div(classes: 'form-group', [
              label(classes: 'form-label', htmlFor: 'name', [text('Name')]),
              input(
                id: 'name',
                type: InputType.text,
                classes: 'form-input',
                name: 'name',
                attributes: {'placeholder': 'Your Name'},
              ),
            ]),
            div(classes: 'form-group', [
              label(classes: 'form-label', htmlFor: 'email', [text('Email')]),
              input(
                id: 'email',
                type: InputType.email,
                classes: 'form-input',
                name: 'email',
                attributes: {'placeholder': 'your@email.com'},
              ),
            ]),
            div(classes: 'form-group', [
              label(classes: 'form-label', htmlFor: 'phone', [text('Phone')]),
              input(
                id: 'phone',
                type: InputType.tel,
                classes: 'form-input',
                name: 'phone',
                attributes: {'placeholder': '+91 ...'},
              ),
            ]),
            div(classes: 'form-group', [
              label(classes: 'form-label', htmlFor: 'message', [text('Message')]),
              textarea(
                [], // Children
                id: 'message',
                classes: 'form-input form-textarea',
                name: 'message',
                attributes: {'placeholder': 'How can we help you?', 'rows': '5'},
              ),
            ]),
            button(type: ButtonType.submit, classes: 'btn-submit', [text('SendMessage')]),
          ]),
        ]),
      ]),
    ]);
  }
}
