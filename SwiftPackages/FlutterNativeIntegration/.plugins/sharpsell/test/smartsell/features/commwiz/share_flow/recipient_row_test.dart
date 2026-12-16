import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/select_recipient/recipient_row.dart';
import 'package:sharpsell_design_library/app/app.dart';

void main() {
  const ShareRecipient active = ShareRecipient(
    name: 'Eleanor Pena',
    phoneNumber: '+91 9039081135',
    source: ShareRecipientSource.phonebook,
    consentLevel: 1,
  );

  const ShareRecipient optedOut = ShareRecipient(
    name: 'Wade K',
    phoneNumber: '+91 9039081135',
    source: ShareRecipientSource.phonebook,
    consentLevel: -1,
  );

  Future<void> pumpRow(
    WidgetTester tester, {
    required ShareRecipient recipient,
    required VoidCallback onTap,
  }) {
    return tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: RecipientRow(recipient: recipient, onTap: onTap),
        ),
      ),
    );
  }

  testWidgets('active row is tappable and has no Opted Out tag', (tester) async {
    var tapped = false;
    await pumpRow(tester, recipient: active, onTap: () => tapped = true);

    expect(find.text('Opted Out'), findsNothing);
    await tester.tap(find.text('Eleanor Pena'));
    expect(tapped, isTrue);
  });

  testWidgets('opted-out row shows tag and ignores taps', (tester) async {
    var tapped = false;
    await pumpRow(tester, recipient: optedOut, onTap: () => tapped = true);

    expect(find.text('Opted Out'), findsOneWidget);
    expect(find.byType(SimpleTag), findsOneWidget);
    expect(find.byType(InkWell), findsNothing);

    await tester.tap(find.text('Wade K'));
    expect(tapped, isFalse);
  });
}
