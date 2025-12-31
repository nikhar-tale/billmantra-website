/// The entrypoint for the **server** environment.
///
/// The [main] method will only be executed on the server during pre-rendering.
/// To run code on the client, check the `main.client.dart` file.
library;

import 'package:jaspr/dom.dart';
// Server-specific Jaspr import.
import 'package:jaspr/server.dart';

// Imports the [App] component.
import 'app.dart';

// This file is generated automatically by Jaspr, do not remove or edit.
import 'main.server.options.dart';

void main() {
  // Initializes the server environment with the generated default options.
  Jaspr.initializeApp(
    options: defaultServerOptions,
  );

  // Starts the app.
  //
  // [Document] renders the root document structure (<html>, <head> and <body>)
  // with the provided parameters and components.
  runApp(
    Document(
      title: 'BillMantra - Smart Billing for Growing Businesses',
      meta: {
        'description':
            'The all-in-one POS solution designed for modern retailers. Effortlessly manage invoicing, inventory, and customers.',
        'viewport': 'width=device-width, initial-scale=1.0',
      },
      styles: [
        // Import Inter font
        css.import('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap'),
        // Import Material Icons
        css.import('https://fonts.googleapis.com/icon?family=Material+Icons'),
        // Import Global Styles
        css.import('styles.css'),
        css('html, body').styles(
          width: 100.percent,
          minHeight: 100.vh,
          padding: .zero,
          margin: .zero,
          fontFamily: const .list([FontFamily('Inter'), FontFamilies.sansSerif]),
        ),
        css('h1, h2, h3, h4, h5, h6').styles(
          margin: .unset,
        ),
      ],
      body: App(),
    ),
  );
}
