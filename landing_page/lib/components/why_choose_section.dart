import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class WhyChooseSection extends StatelessComponent {
  const WhyChooseSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(classes: 'why-choose-section', id: 'why-choose', [
      div(classes: 'why-choose-container', [
        // Image
        div(classes: 'why-choose-image-wrapper', [
          img(classes: 'why-choose-image', src: 'assets/images/why_choose_graphic.png', alt: 'Why Choose BillMantra'),
        ]),

        // Content
        div(classes: 'why-choose-content', [
          span(classes: 'why-choose-label', [text('WHY CHOOSE US')]),
          h2(classes: 'why-choose-title', [text('Built for speed,'), br(), text('designed for you.')]),
          p(classes: 'why-choose-desc', [
            text(
              'We understand small businesses need software that just works. No steep learning curve, no complicated setups. Just pure efficiency.',
            ),
          ]),
          div(classes: 'why-choose-list', [
            div(classes: 'why-choose-item', [
              i(classes: 'material-icons', [text('check_circle')]),
              text('Zero training required'),
            ]),
            div(classes: 'why-choose-item', [
              i(classes: 'material-icons', [text('check_circle')]),
              text('Works on low-end devices'),
            ]),
            div(classes: 'why-choose-item', [
              i(classes: 'material-icons', [text('check_circle')]),
              text('Enterprise-grade security'),
            ]),
          ]),
        ]),
      ]),
    ]);
  }
}
