import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const BillMantraWebsite());
}

// Global Keys for Navigation
final GlobalKey featuresKey = GlobalKey();
final GlobalKey pricingKey = GlobalKey(); // Maps to SaaS info
final GlobalKey contactKey = GlobalKey();

void scrollToSection(GlobalKey key) {
  final context = key.currentContext;
  if (context != null) {
    Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }
}

class AppScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.stylus,
    PointerDeviceKind.trackpad,
  };
}

class BillMantraWebsite extends StatelessWidget {
  const BillMantraWebsite({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BillMantra',
      scrollBehavior: AppScrollBehavior(), // Apply the custom behavior
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF17A2B8),
        scaffoldBackgroundColor: Colors.white,
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.bold,
            color: Color(0xFF212529),
            height: 1.2,
          ),
          displayMedium: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Color(0xFF212529),
          ),
          headlineSmall: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF212529),
          ),
          bodyLarge: TextStyle(
            fontSize: 18,
            color: Color(0xFF6C757D),
            height: 1.6,
          ),
          bodyMedium: TextStyle(
            fontSize: 16,
            color: Color(0xFF6C757D),
            height: 1.6,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF17A2B8),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF8F9FA),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.all(16),
        ),
      ),
      home: const LandingPage(),
    );
  }
}

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const _MobileDrawer(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const _TopContactBar(),
            const NavBar(),
            const HeroSection(),
            const StatsSection(),
            const ProductOverviewSection(),
            FeaturesSection(key: featuresKey),
            const AppVisualsSection(),
            const HowItWorksSection(),
            const WhyChooseSection(),
            SaaSInfoSection(key: pricingKey),
            ContactSection(key: contactKey),
            const Footer(),
          ],
        ),
      ),
    );
  }
}

class _TopContactBar extends StatelessWidget {
  const _TopContactBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF17A2B8), // Brand Color
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Wrap(
            alignment: WrapAlignment.center,
            spacing: 24,
            runSpacing: 4,
            children: [
              InkWell(
                onTap: () =>
                    launchUrl(Uri.parse('mailto:nt.labs.official@gmail.com')),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.email, color: Colors.white, size: 16),
                    SizedBox(width: 8),
                    Text(
                      'nt.labs.official@gmail.com',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              InkWell(
                onTap: () => launchUrl(Uri.parse('tel:+917509365006')),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.phone, color: Colors.white, size: 16),
                    SizedBox(width: 8),
                    Text(
                      '+91 75093 65006',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MobileDrawer extends StatelessWidget {
  const _MobileDrawer();

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFF17A2B8)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: const [
                BrandLogo(size: 60, padding: EdgeInsets.all(4)),
                SizedBox(height: 16),
                Text(
                  'BillMantra',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.star),
            title: const Text('Features'),
            onTap: () {
              Navigator.pop(context);
              scrollToSection(featuresKey);
            },
          ),
          ListTile(
            leading: const Icon(Icons.attach_money),
            title: const Text('Pricing'),
            onTap: () {
              Navigator.pop(context);
              scrollToSection(pricingKey);
            },
          ),
          ListTile(
            leading: const Icon(Icons.mail),
            title: const Text('Contact'),
            onTap: () {
              Navigator.pop(context);
              scrollToSection(contactKey);
            },
          ),
        ],
      ),
    );
  }
}

class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget desktop;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    required this.desktop,
  });

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width > 900;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 900) {
          return desktop;
        } else {
          return mobile;
        }
      },
    );
  }
}

class HoverCard extends StatefulWidget {
  final Widget child;
  const HoverCard({super.key, required this.child});

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? 1.05 : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        child: widget.child,
      ),
    );
  }
}

class BrandLogo extends StatelessWidget {
  final double size;
  final EdgeInsets padding;

  const BrandLogo({
    super.key,
    required this.size,
    this.padding = const EdgeInsets.all(8.0),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: padding,
      decoration: const BoxDecoration(
        color: Color(0xFF17A2B8),
        shape: BoxShape.circle,
      ),
      child: Image.asset('assets/icon/app_icon.png', fit: BoxFit.contain),
    );
  }
}

class NavBar extends StatelessWidget {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFF8F9FA))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const BrandLogo(size: 60, padding: EdgeInsets.all(4)),
              const SizedBox(width: 12),
              const Text(
                'BillMantra',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF212529),
                ),
              ),
            ],
          ),
          if (MediaQuery.of(context).size.width > 768)
            Row(
              children: [
                _NavLink(
                  title: 'Features',
                  onTap: () => scrollToSection(featuresKey),
                ),
                _NavLink(
                  title: 'Pricing',
                  onTap: () => scrollToSection(pricingKey),
                ),
                _NavLink(
                  title: 'Contact',
                  onTap: () => scrollToSection(contactKey),
                ),
                const SizedBox(width: 24),
                ElevatedButton(
                  onPressed: () => scrollToSection(contactKey),
                  child: const Text('Get Started'),
                ),
              ],
            )
          else
            IconButton(
              icon: const Icon(Icons.menu, color: Color(0xFF212529)),
              onPressed: () {
                Scaffold.of(context).openEndDrawer();
              },
            ),
        ],
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const _NavLink({required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextButton(
        onPressed: onTap,
        child: Text(
          title,
          style: const TextStyle(
            color: Color(0xFF212529),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFF8F9FA), // Off-white
            Color(0xFFE3F2FD), // Very light blue
          ],
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 120 : 24,
        vertical: 80,
      ),
      child: isDesktop
          ? Row(
              children: [
                Expanded(child: const _HeroContent()),
                Expanded(child: const _HeroImage()),
              ],
            )
          : Column(
              children: const [
                _HeroContent(),
                SizedBox(height: 60),
                _HeroImage(),
              ],
            ),
    );
  }
}

class _HeroContent extends StatelessWidget {
  const _HeroContent();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFF17A2B8).withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            'SIMPLE • FAST • SECURE',
            style: TextStyle(
              color: Color(0xFF17A2B8),
              fontWeight: FontWeight.bold,
              fontSize: 12,
              letterSpacing: 1.2,
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Smart Billing for\nGrowing Businesses',
          style: MediaQuery.of(context).size.width > 900
              ? Theme.of(context).textTheme.displayLarge
              : Theme.of(
                  context,
                ).textTheme.displayMedium, // Smaller font for mobile
        ),
        const SizedBox(height: 24),
        Text(
          'Effortlessly manage invoicing, inventory, and customers with BillMantra. The all-in-one POS solution designed for modern retailers.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 40),
        Row(
          children: [
            ElevatedButton(
              onPressed: () => scrollToSection(contactKey),
              child: const Text('Start Free Trial'),
            ),
            const SizedBox(width: 16),
            OutlinedButton(
              onPressed: () => scrollToSection(featuresKey),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 20,
                ),
                side: const BorderSide(color: Color(0xFF17A2B8)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Explore Features',
                style: TextStyle(
                  color: Color(0xFF17A2B8),
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _HeroImage extends StatelessWidget {
  const _HeroImage();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 40,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Image.asset(
          'assets/images/hero_dashboard_desktop.png',
          height: 400,
          fit: BoxFit.contain, // Maintain aspect ratio
        ),
      ),
    );
  }
}

class StatsSection extends StatelessWidget {
  const StatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 60),
      color: Colors.white,
      child: Wrap(
        alignment: WrapAlignment.spaceEvenly,
        spacing: 40,
        runSpacing: 20,
        children: const [
          _StatItem(value: '100%', label: 'Secure Cloud Info'),
          _StatItem(value: '24/7', label: 'Customer Support'),
          _StatItem(value: 'Zero', label: 'Setup Fees'),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;

  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
            color: Color(0xFF17A2B8),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            color: Color(0xFF6C757D),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class ProductOverviewSection extends StatelessWidget {
  const ProductOverviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(80),
      child: Column(
        children: [
          Text('Why BillMantra?', style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 16),
          Text(
            'The Operating System for Your Business',
            style: Theme.of(context).textTheme.displayMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 60),
          Wrap(
            spacing: 40,
            runSpacing: 40,
            alignment: WrapAlignment.center,
            children: const [
              _OverviewCard(
                icon: Icons.storefront,
                title: 'Retailers',
                description:
                    'Perfect for supermarkets, clothing stores, and general stores.',
              ),
              _OverviewCard(
                icon: Icons.restaurant,
                title: 'Restaurants',
                description:
                    'Built-in KOT support, table management, and faster checkout.',
              ),
              _OverviewCard(
                icon: Icons.handyman,
                title: 'Service Providers',
                description:
                    'Generate professional invoices for services and consultations.',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _OverviewCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _OverviewCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      child: Container(
        width: 300,
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: const Color(0xFFF8F9FA),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF17A2B8),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            const SizedBox(height: 24),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF212529),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              description,
              style: const TextStyle(
                fontSize: 16,
                color: Color(0xFF6C757D),
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FeaturesSection extends StatelessWidget {
  const FeaturesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF212529),
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      child: Column(
        children: [
          const Text(
            'Everything You Need',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Powerful features packed into a simple interface.',
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
          const SizedBox(height: 60),
          Wrap(
            spacing: 30,
            runSpacing: 30,
            alignment: WrapAlignment.center,
            children: const [
              _FeatureTile(
                icon: Icons.receipt,
                title: 'Smart Invoicing',
                desc: 'Generate GST-compliant bills in seconds.',
              ),
              _FeatureTile(
                icon: Icons.inventory_2,
                title: 'Inventory Mgmt',
                desc: 'Track stock levels with real-time updates.',
              ),
              _FeatureTile(
                icon: Icons.analytics,
                title: 'Sales Analytics',
                desc: 'Visual reports to track business growth.',
              ),
              _FeatureTile(
                icon: Icons.cloud_done,
                title: 'Cloud Sync',
                desc: 'Access your data from any device, anywhere.',
              ),
              _FeatureTile(
                icon: Icons.wifi_off,
                title: 'Offline First',
                desc: 'Continue billing even without internet.',
              ),
              _FeatureTile(
                icon: Icons.print,
                title: 'Hardware Support',
                desc: 'Compatible with thermal printers & scanners.',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;

  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      child: Container(
        width: 350,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: const Color(0xFF17A2B8), size: 32),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    desc,
                    style: const TextStyle(color: Colors.grey, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AppVisualsSection extends StatelessWidget {
  const AppVisualsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        // Determine layout based on width
        // Laptop/Desktop (> 1100px): 4 in a row
        // Tablet/Small Laptop (600px - 1100px): 2 in a row (Wrap)
        // Mobile (< 600px): Horizontal Scroll

        final isMobile = width < 600;
        final isCompactDesktop = width >= 1100 && width < 1300;

        // Adjust card size to fit 4 on standard laptop (1280px)
        // 1280 - 160(padding) = 1120 available. 4 items needs ~260px each + spacing
        final double cardWidth = isCompactDesktop ? 240 : 280;
        final double cardHeight = isCompactDesktop ? 430 : 500;
        final double spacing = isCompactDesktop ? 20 : 40;
        final double paddingH = width > 900 ? 80.0 : 24.0;

        return Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            vertical: 80,
            horizontal: isMobile ? 0 : paddingH,
          ), // Remove horizontal padding on mobile
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: isMobile ? 24.0 : 0),
                child: Text(
                  'Beautiful Interface',
                  style: Theme.of(context).textTheme.displayMedium,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 60),
              if (isMobile)
                SizedBox(
                  height:
                      490, // Increased to prevent overflow (426 img + 24 spacing + text)
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(), // Better touch feel
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    children: [
                      _AppScreenPlaceholder(
                        label: 'Home Dashboard',
                        width: 240, // Smaller width
                        height: 426, // Maintain ~9:16 aspect ratio
                        imagePath: 'assets/images/dashboard_mobile.jpg',
                      ),
                      const SizedBox(width: 24),
                      _AppScreenPlaceholder(
                        label: 'POS Billing',
                        width: 240,
                        height: 426,
                        imagePath: 'assets/images/pos_mobile.jpg',
                      ),
                      const SizedBox(width: 24),
                      _AppScreenPlaceholder(
                        label: 'Inventory List',
                        width: 240,
                        height: 426,
                        imagePath: 'assets/images/inventory_mobile.jpg',
                      ),
                      const SizedBox(width: 24),
                      _AppScreenPlaceholder(
                        label: 'Sales Report',
                        width: 240,
                        height: 426,
                        imagePath: 'assets/images/reports_mobile.jpg',
                      ),
                    ],
                  ),
                )
              else
                Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  alignment: WrapAlignment.center,
                  children: [
                    _AppScreenPlaceholder(
                      label: 'Home Dashboard',
                      width: cardWidth,
                      height: cardHeight,
                      imagePath: 'assets/images/dashboard_mobile.jpg',
                    ),
                    _AppScreenPlaceholder(
                      label: 'POS Billing',
                      width: cardWidth,
                      height: cardHeight,
                      imagePath: 'assets/images/pos_mobile.jpg',
                    ),
                    _AppScreenPlaceholder(
                      label: 'Inventory List',
                      width: cardWidth,
                      height: cardHeight,
                      imagePath: 'assets/images/inventory_mobile.jpg',
                    ),
                    _AppScreenPlaceholder(
                      label: 'Sales Report',
                      width: cardWidth,
                      height: cardHeight,
                      imagePath: 'assets/images/reports_mobile.jpg',
                    ),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }
}

class _AppScreenPlaceholder extends StatelessWidget {
  final String label;
  final double width;
  final double height;
  final String? imagePath;

  const _AppScreenPlaceholder({
    required this.label,
    required this.width,
    required this.height,
    this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      child: Column(
        children: [
          Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: const Color(0xFFE9ECEF), width: 8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 30,
                  offset: const Offset(0, 15),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22), // 30 - 8 (border width)
              child: imagePath != null
                  ? Image.asset(
                      imagePath!,
                      fit: BoxFit.fill,
                      width: double.infinity,
                      height: double.infinity,
                    )
                  : Center(
                      child: Icon(
                        Icons.touch_app_rounded,
                        size: 64,
                        color: Colors.grey[300],
                      ),
                    ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF495057),
            ),
          ),
        ],
      ),
    );
  }
}

class HowItWorksSection extends StatelessWidget {
  const HowItWorksSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF8F9FA),
      padding: const EdgeInsets.all(80),
      child: Column(
        children: [
          Text(
            'Get Started in Minutes',
            style: Theme.of(context).textTheme.displayMedium,
          ),
          const SizedBox(height: 60),
          Wrap(
            spacing: 40,
            runSpacing: 40,
            alignment: WrapAlignment.center,
            children: const [
              _StepCard(
                number: '1',
                title: 'Sign Up',
                desc: 'Create your account securely.',
              ),
              _StepCard(
                number: '2',
                title: 'Setup',
                desc: 'Add items and business details.',
              ),
              _StepCard(
                number: '3',
                title: 'Bill',
                desc: 'Start billing your customers.',
              ),
              _StepCard(
                number: '4',
                title: 'Grow',
                desc: 'Analyze reports and scale up.',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  final String number;
  final String title;
  final String desc;

  const _StepCard({
    required this.number,
    required this.title,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                ),
              ],
            ),
            child: Center(
              child: Text(
                number,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF17A2B8),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Color(0xFF6C757D)),
          ),
        ],
      ),
    );
  }
}

class WhyChooseSection extends StatelessWidget {
  const WhyChooseSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveLayout.isDesktop(context);
    final padding = isDesktop ? 80.0 : 24.0;

    return Container(
      padding: EdgeInsets.all(padding),
      child: ResponsiveLayout(
        desktop: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _WhyChooseContent()),
            const SizedBox(width: 80),
            Expanded(child: _WhyChooseImage()),
          ],
        ),
        mobile: Column(
          children: const [
            _WhyChooseImage(),
            SizedBox(height: 40),
            _WhyChooseContent(),
          ],
        ),
      ),
    );
  }
}

class _WhyChooseContent extends StatelessWidget {
  const _WhyChooseContent();

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;
    final alignment = isMobile
        ? CrossAxisAlignment.center
        : CrossAxisAlignment.start;
    final textAlign = isMobile ? TextAlign.center : TextAlign.start;

    return Column(
      crossAxisAlignment: alignment,
      children: [
        const Text(
          'WHY CHOOSE US',
          style: TextStyle(
            color: Color(0xFF17A2B8),
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Built for speed,\ndesigned for you.',
          textAlign: textAlign,
          style: isMobile
              ? Theme.of(
                  context,
                ).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.bold)
              : Theme.of(context).textTheme.displayMedium,
        ),
        const SizedBox(height: 32),
        Text(
          'We understand small businesses need software that just works. No steep learning curve, no complicated setups. Just pure efficiency.',
          textAlign: textAlign,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 40),
        const ListTile(
          leading: Icon(Icons.check_circle, color: Color(0xFF28A745)),
          title: Text('Zero training required'),
        ),
        const ListTile(
          leading: Icon(Icons.check_circle, color: Color(0xFF28A745)),
          title: Text('Works on low-end devices'),
        ),
        const ListTile(
          leading: Icon(Icons.check_circle, color: Color(0xFF28A745)),
          title: Text('Enterprise-grade security'),
        ),
      ],
    );
  }
}

class _WhyChooseImage extends StatelessWidget {
  const _WhyChooseImage();

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 40,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Image.asset(
          'assets/images/why_choose_graphic.png',
          height: isMobile ? 300 : 400, // Smaller image on mobile
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

class SaaSInfoSection extends StatelessWidget {
  const SaaSInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFF17A2B8),
      padding: const EdgeInsets.all(80),
      child: Column(
        children: [
          const Text(
            'Ready to Scale?',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 24),
          const SizedBox(
            width: 700,
            child: Text(
              'Join thousands of businesses scaling their operations with our cloud-native SaaS platform. Reliable, secure, and always up-to-date.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, color: Colors.white70),
            ),
          ),
          const SizedBox(height: 40),
          ElevatedButton(
            onPressed: () => scrollToSection(contactKey),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF17A2B8),
            ),
            child: const Text('View Pricing Plans'),
          ),
        ],
      ),
    );
  }
}

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _messageController = TextEditingController();

  Future<void> _launchEmail() async {
    final name = _nameController.text;
    final email = _emailController.text;
    final phone = _phoneController.text;
    final message = _messageController.text;

    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: 'nt.labs.official@gmail.com',
      query: encodeQueryParameters(<String, String>{
        'subject': 'Inquiry from Website: $name',
        'body':
            'Name: $name\nEmail: $email\nPhone: $phone\n\nMessage:\n$message',
      }),
    );

    if (await canLaunchUrl(emailLaunchUri)) {
      await launchUrl(emailLaunchUri);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open email client.')),
        );
      }
    }
  }

  String? encodeQueryParameters(Map<String, String> params) {
    return params.entries
        .map(
          (e) =>
              '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}',
        )
        .join('&');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveLayout.isDesktop(context);
    final paddingH = isDesktop ? 80.0 : 24.0;

    return Container(
      padding: EdgeInsets.symmetric(vertical: 80, horizontal: paddingH),
      child: Column(
        children: [
          Text(
            'Get in Touch',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
              fontSize: isDesktop ? null : 32,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          const Text(
            'Have questions? Our team is here to help.',
            style: TextStyle(fontSize: 18, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          Wrap(
            spacing: 24,
            runSpacing: 16,
            alignment: WrapAlignment.center,
            children: [
              InkWell(
                onTap: () =>
                    launchUrl(Uri.parse('mailto:nt.labs.official@gmail.com')),
                child: const _ContactChip(
                  icon: Icons.email,
                  label: 'nt.labs.official@gmail.com',
                ),
              ),
              InkWell(
                onTap: () => launchUrl(Uri.parse('tel:+917509365006')),
                child: const _ContactChip(
                  icon: Icons.phone,
                  label: '+91 75093 65006',
                ),
              ),
            ],
          ),
          const SizedBox(height: 60),
          Container(
            width: isDesktop ? 600 : double.infinity,
            padding: EdgeInsets.all(isDesktop ? 40 : 24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 40,
                  offset: const Offset(0, 20),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Full Name'),
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(labelText: 'Email Address'),
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _phoneController,
                  decoration: const InputDecoration(
                    labelText: 'Phone Number (Optional)',
                  ),
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _messageController,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'How can we help?',
                  ),
                ),
                const SizedBox(height: 40),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _launchEmail,
                    child: const Text('Send Message'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ContactChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: const Color(0xFF17A2B8), size: 20),
          const SizedBox(width: 12),
          SelectableText(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF495057),
            ),
          ),
        ],
      ),
    );
  }
}

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveLayout.isDesktop(context);
    final paddingH = isDesktop ? 80.0 : 24.0;
    final paddingV = isDesktop ? 60.0 : 40.0;

    return Container(
      color: const Color(0xFF212529),
      padding: EdgeInsets.symmetric(horizontal: paddingH, vertical: paddingV),
      child: Column(
        children: [
          ResponsiveLayout(
            desktop: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _FooterBrand()),
                const SizedBox(width: 40),
                _FooterCompanyLinks(),
                const SizedBox(width: 40),
                _FooterLegalLinks(),
              ],
            ),
            mobile: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                _FooterBrand(),
                SizedBox(height: 40),
                _FooterCompanyLinks(),
                SizedBox(height: 40),
                _FooterLegalLinks(),
              ],
            ),
          ),
          const SizedBox(height: 60),
          const Divider(color: Colors.white24),
          const SizedBox(height: 32),
          const Text(
            '© 2025 BillMantra Inc. All rights reserved.',
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
        ],
      ),
    );
  }
}

class _FooterBrand extends StatelessWidget {
  const _FooterBrand();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const BrandLogo(size: 48, padding: EdgeInsets.all(4)),
            const SizedBox(width: 10),
            const Text(
              'BillMantra',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Text(
          'The #1 Billing Software for Small Businesses.\nSimple, Fast, Secure.',
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}

class _FooterCompanyLinks extends StatelessWidget {
  const _FooterCompanyLinks();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          'Company',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 16),
        Text('About Us', style: TextStyle(color: Colors.grey)),
        SizedBox(height: 8),
        Text('Careers', style: TextStyle(color: Colors.grey)),
        SizedBox(height: 8),
        Text('Contact', style: TextStyle(color: Colors.grey)),
      ],
    );
  }
}

class _FooterLegalLinks extends StatelessWidget {
  const _FooterLegalLinks();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          'Legal',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 16),
        Text('Privacy Policy', style: TextStyle(color: Colors.grey)),
        SizedBox(height: 8),
        Text('Terms of Service', style: TextStyle(color: Colors.grey)),
      ],
    );
  }
}
