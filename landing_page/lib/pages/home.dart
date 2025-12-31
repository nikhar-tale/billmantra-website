import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/hero_section.dart';
import '../components/features_section.dart';
import '../components/why_choose_section.dart';
import '../components/app_visuals_section.dart';
import '../components/stats_section.dart';
import '../components/cta_section.dart';
import '../components/contact_section.dart';
import '../components/footer.dart';

@client
class Home extends StatefulComponent {
  const Home({super.key});

  @override
  State<Home> createState() => HomeState();
}

class HomeState extends State<Home> {
  @override
  Component build(BuildContext context) {
    return div(classes: 'landing-page', [
      const HeroSection(),
      const FeaturesSection(),
      const AppVisualsSection(),
      const WhyChooseSection(),
      const StatsSection(),
      const CTASection(),
      const ContactSection(),
      const Footer(),
    ]);
  }
}
