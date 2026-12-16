import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_template.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/template/template_preview_widget.dart';

void main() {
  testWidgets('shows TEXT HEADER above the body', (WidgetTester tester) async {
    const ShareTemplate template = ShareTemplate(
      id: '1428251639152350',
      name: 'patient_appointment_confirmation_txt3',
      contentType: ShareTemplateContentType.text,
      isDefault: false,
      isConsentTemplate: false,
      headerText: 'Appointment Confirm',
      bodyText: 'Hi {{1}}, this is a reminder for your appointment.',
      footerText: 'Need to make a change? Let us know.',
      buttonLabels: <String>['Quick Reply'],
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TemplatePreviewWidget(
            template: template,
            mediaUrl: '',
            onBack: () {},
            onClose: () {},
            onSelect: () {},
          ),
        ),
      ),
    );

    expect(find.text('Appointment Confirm'), findsOneWidget);
    expect(
      find.text('Hi {{1}}, this is a reminder for your appointment.'),
      findsOneWidget,
    );
    expect(find.text('Need to make a change? Let us know.'), findsOneWidget);
  });

  testWidgets('hides TEXT HEADER when the API omits it', (
    WidgetTester tester,
  ) async {
    const ShareTemplate template = ShareTemplate(
      id: 'hello_world_en',
      name: 'hello_world',
      contentType: ShareTemplateContentType.text,
      isDefault: false,
      isConsentTemplate: false,
      bodyText: 'Hi Rohan, Ada from Sharpsell here.',
      footerText: '',
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TemplatePreviewWidget(
            template: template,
            mediaUrl: '',
            onBack: () {},
            onClose: () {},
            onSelect: () {},
          ),
        ),
      ),
    );

    expect(find.text('Hi Rohan, Ada from Sharpsell here.'), findsOneWidget);
    expect(find.text('Appointment Confirm'), findsNothing);
  });
}
