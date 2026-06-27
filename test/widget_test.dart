import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:code_alpha_random_quote_generator_app/main.dart';
import 'package:code_alpha_random_quote_generator_app/screens/quote_generator_screen.dart';
import 'package:code_alpha_random_quote_generator_app/data/quotes_data.dart';

void main() {
  testWidgets('Random Quote Generator initial state test (FR-1.2)', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify application titles
    expect(find.text('C O D E  A L P H A'), findsOneWidget);

    // Verify Quote Card and elements are drawn
    expect(find.byIcon(Icons.format_quote_rounded), findsOneWidget);
    expect(find.text('New Quote'), findsOneWidget);

    // Find the text within the Quote Card. Since quotes are selected randomly,
    // we search for a Text widget whose text matches one of the quotes in our database.
    bool foundQuoteText = false;
    String? currentQuoteText;
    String? currentAuthor;

    for (final quote in quotes) {
      final finder = find.text(quote.text);
      if (finder.evaluate().isNotEmpty) {
        foundQuoteText = true;
        currentQuoteText = quote.text;
        currentAuthor = quote.author;
        break;
      }
    }

    expect(foundQuoteText, isTrue);
    expect(currentQuoteText, isNotNull);
    expect(currentAuthor, isNotNull);

    // Verify that the author name is preceded by an em-dash
    expect(find.text('— $currentAuthor'), findsOneWidget);
  });

  testWidgets('Random Quote Generator click to refresh test (FR-2.1 & FR-2.2)', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Find initial quote text displayed
    String? initialQuoteText;
    for (final quote in quotes) {
      if (find.text(quote.text).evaluate().isNotEmpty) {
        initialQuoteText = quote.text;
        break;
      }
    }
    expect(initialQuoteText, isNotNull);

    // Tap the 'New Quote' button
    await tester.tap(find.text('New Quote'));
    // Trigger frame updates
    await tester.pump();
    // Wait for the AnimatedSwitcher animation to complete (duration 300ms)
    await tester.pumpAndSettle();

    // Verify that a different quote is now displayed
    String? newQuoteText;
    for (final quote in quotes) {
      if (find.text(quote.text).evaluate().isNotEmpty) {
        newQuoteText = quote.text;
        break;
      }
    }
    expect(newQuoteText, isNotNull);
    expect(newQuoteText, isNot(initialQuoteText));
  });
}
