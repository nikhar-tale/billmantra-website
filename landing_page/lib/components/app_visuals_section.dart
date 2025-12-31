import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class AppVisualsSection extends StatelessComponent {
  const AppVisualsSection({super.key});

  @override
  Component build(BuildContext context) {
    // List of images to display
    final List<String> images = [
      'assets/images/dashboard_desktop.png',
      'assets/images/dashboard_mobile.jpg', // Assuming this exists or using generic names
      // Add more placeholders if needed, reusing for demo
      'assets/images/dashboard_desktop.png',
      'assets/images/dashboard_mobile.jpg',
    ];

    return section(classes: 'app-visuals-section', [
      h2(classes: 'app-visuals-title', [text('Experience the Future of Billing')]),
      p(classes: 'app-visuals-subtitle', [
        text(
          'Designed for touch, optimized for speed. BillMantra works flawlessly on your desktop, tablet, and mobile devices.',
        ),
      ]),

      div(classes: 'app-visuals-scroll-container', [
        for (var imgPath in images)
          div(classes: 'app-visual-card', [img(classes: 'app-visual-image', src: imgPath, alt: 'App Screenshot')]),
      ]),
    ]);
  }
}
